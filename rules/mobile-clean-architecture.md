---
description: Global rule for Clean Architecture in mobile projects (Flutter first; also React Native, native Android/iOS, KMP). Defines layers, dependency direction, feature structure, state management, UI thinness, DI, error handling, and testing. Applies when scaffolding, writing, refactoring, or reviewing mobile code.
alwaysApply: true
---

# Mobile Clean Architecture Rule (Global)

> Runs **after** the Context Gate of `mobile-project-awareness.md` and **together with** `clean-code.md`.
> `MUST`, `MUST NOT`, `Prefer` follow the meaning defined in `clean-code.md`.

---

## 0. Precedence: existing project first

1. If the project already has an architecture (documented, or visible in its structure), **follow it**. This rule fills gaps; it does not justify a rewrite.
2. If the project's own docs/rules (`ARCHITECTURE.md`, `AGENTS.md`, `.specify/memory/constitution.md`) conflict with this file, the project's docs win. Tell the user about the conflict.
3. Do not restructure existing code to match this rule unless the user asks. New and touched code follows it; untouched code stays.
4. If no architecture exists, use the defaults below and say so in the CONTEXT CHECK.

---

## 1. Layers and the dependency rule

```
┌──────────────────────────────┐
│ Presentation  UI, state mgmt │  depends on → Domain
├──────────────────────────────┤
│ Domain        entities,      │  depends on → NOTHING
│               use cases,     │  (no framework, no UI, no network, no storage)
│               repo interfaces│
├──────────────────────────────┤
│ Data          models/DTOs,   │  depends on → Domain
│               repo impls,    │  (implements domain interfaces)
│               data sources   │
└──────────────────────────────┘
```

- Dependencies point **inward** only: Presentation → Domain ← Data.
- **Domain MUST NOT** import: UI toolkit, state-management library, HTTP/DB/storage packages, JSON serialization, platform APIs.
- **Presentation MUST NOT** import `data/` (it talks to use cases/interfaces, wired by DI).
- **Data MUST NOT** import `presentation/`.
- Entities (domain) and models/DTOs (data) are **separate types**. Map DTO → entity inside the repository implementation. Never pass a DTO to the UI.

---

## 2. Feature-based structure

Each feature is a self-contained module. Build the layers in this order: **Domain → Data → Presentation**.

```
<features>/<feature_name>/
├── <feature_name>.md          # context file for AI/humans (purpose, flows, decisions, status)
├── data/
│   ├── models/                # DTOs + (de)serialization        → [model]_model.dart
│   └── repositories/          # implementations                  → [feature]_repository_impl.dart
├── domain/
│   ├── entities/              # pure business objects            → [entity]_entity.dart
│   ├── repositories/          # abstract interfaces              → [feature]_repository.dart
│   └── usecases/              # one class per business action    → get_[name].dart, create_[name].dart
└── presentation/
    ├── bloc/                  # Bloc/Cubit (+ events, states)    → [feature]_bloc.dart / _event.dart / _state.dart
    ├── pages/                 # screens (thin)                   → [feature]_page.dart
    └── widgets/               # extracted UI components          → [feature]_[widget|view|component].dart
```

(File names above are the Flutter convention. Other stacks use their own naming with the same folders: Android `feature/<name>/{data,domain,presentation}`, iOS `Features/<Name>/{Data,Domain,Presentation}`, React Native `features/<name>/{data,domain,presentation}`. Add `datasources/` under `data/` when remote/local sources are non-trivial.)

- Every feature MUST have its `.md` context file at its root, so an agent or developer can resume later. Update it when behavior, flows, or contracts change.
- **Cross-feature rule:** a feature MUST NOT import another feature's files. Share through app-level state, DI-injected interfaces, or shared folders. If two features need the same entity, move it to a shared location; do not cross-import.
- Shared code lives outside features and MUST NOT depend on any feature.

### Flutter project root (default when none exists)

```
lib/
├── app/             # app-level: bloc/ (global state: theme, auth), models/, widgets/ (global reusable)
├── configurations/  # app configs, constants, environments
├── core/            # utilities, extensions, validations
├── features/        # feature modules (above)
├── handlers/        # utility handlers (security, preferences, ...)
├── navigation/      # routes and navigation
├── network/         # network layer and API services
├── utils/           # design system: style/ (colors, typography, theme), asset/ (icon/image keys)
└── main.dart
```

---

## 3. Domain layer

- **Use cases:** one business action each, named by intent (`GetProducts`, `CreateOrder`), typed input and typed result. No UI types in or out.
- **Repository interfaces** live here and return domain types plus a failure channel (`Either<Failure, T>`, a sealed `Result`, or typed exceptions: use what the project already uses; never mix styles).
- Business rules and validation that is not UI-specific belong here, not in the state holder or widget.
- A use case may be skipped only if the project already lets state holders call repositories directly. Do not mix both styles inside one feature.

## 4. Data layer

- Repository implementation: picks the source (remote/local/cache), maps DTO ↔ entity, converts raw errors into domain failures. Retry and caching policy live here or in the network layer, never in UI.
- DTOs hold serialization only. No business logic.
- All network calls go through the project's single network layer (base URL from configurations, interceptors for auth/logging/errors, retry). No ad-hoc HTTP clients inside features.
- Tokens and secrets: secure storage only; never in source, logs, or plain preferences (see `mobile-security/`). Validate all inputs; do not expose sensitive info in error messages.

## 5. Presentation layer

### 5.1 State management
- Use the project's existing library. If none exists, default per stack: Flutter → `flutter_bloc` (`hydrated_bloc` for persisted state); Android → ViewModel + StateFlow; iOS → observable ViewModel; React Native → the project's store.
- **State holders contain presentation logic only**: call use cases, map results to UI states. No HTTP, storage, or JSON inside.
- UI renders **state**; user actions go in as **events/intents/method calls** (one-way flow).
- **Every async feature MUST cover these states:** `Initial`, `Loading`, `Loaded`, `Empty`; plus `Error`; add `Refreshing` (reload while showing cached data), `Updating` (background/partial changes), `Pagination` (load more) when the feature does them. No blank screens, no endless spinners.
- **Error state fields (exact set):** `message` (user-friendly), `code` (optional), `exception` (optional, for logs), `stackTrace` (optional), `isRetryable` (default `true`). Never show raw exceptions to users.

```dart
class [Feature]ErrorState extends [Feature]State {
  final String message;
  final int? code;
  final Exception? exception;
  final StackTrace? stackTrace;
  final bool isRetryable;

  [Feature]ErrorState({
    required this.message,
    this.code,
    this.exception,
    this.stackTrace,
    this.isRetryable = true,
  });
}
```

- Naming: `[Feature]Bloc` / `[Feature]Cubit` / `[Feature]ViewModel`; events `[Feature][Action]Event` (e.g. `AuthLoginEvent`); states `[Feature][Status]State` (e.g. `ProductsLoadedState`).
- **Cubit vs Bloc (Flutter):** Cubit for system/data-driven flows and simple commands (`load()`, `refresh()`: Products list, Home, Dashboard, Theme, Language). Bloc for rich user interaction and multi-step flows (Chat, Forms, Auth, wizards) where explicit events help traceability. Hydrated variants for state that must persist.
- Dispose/close everything you create (controllers, streams, subscriptions). Do not keep `BuildContext`/Activity/view references in state holders.

### 5.2 Thin pages, extracted widgets
- A page contains only **wiring** (providers, builders/listeners) and **high-level layout** (`Scaffold`, etc.). No business logic, no data mapping, no reusable UI inline.
- Every distinct UI component shown on a page is its own widget/composable/view under `presentation/widgets/`, even when not reused (`HomeAdsBanner`, `ProductsListView`, `ProductsPanel`).
- Avoid private `_buildX()` helpers. Allowed only for tiny one-liners (spacing, a `Divider`).
- Keep widgets small and rebuild-friendly: narrow state selectors, `const`/stable parameters where supported, proper list builders for long lists.
- Page skeleton (Flutter):

```dart
class ExamplePage extends StatelessWidget {
  const ExamplePage({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ExampleBloc()..add(ExampleLoadEvent()),
      child: BlocBuilder<ExampleBloc, ExampleState>(
        builder: (context, state) { /* map state → extracted widgets */ },
      ),
    );
  }
}
```

---

## 6. Design system layer (no hardcoded styling)

- Colors, typography, theme, and asset keys come **only** from the project's central design-system folder. Flutter default: `utils/style/app_colors.dart`, `app_typography.dart`, `app_theme.dart`; `utils/asset/app_icons_key.dart`, `app_images_keys.dart`. Use the folders that already exist.
- **MUST NOT** hardcode colors, font sizes/families, asset paths, or user-visible strings in widgets. Strings go through localization (e.g. `assets/langs/` JSON + localization delegate); check RTL/LTR (e.g. Arabic) when UI changes. Light/dark via the theme (e.g. `ThemeCubit`).
- The design-system folder is **framework-agnostic as far as possible, has no business logic, and never depends on features**.
- Missing token? Add it to the design system, then use it. Do not inline a one-off value.

---

## 7. Dependency injection and singletons

- Wire through the project's DI (Flutter default: `get_it`; Android: Hilt/Koin; iOS: the project's container). Constructors take interfaces, so everything is mockable.
- Build order: infrastructure → data sources → repositories → use cases → state holders. Register new feature dependencies in the existing DI setup, not in scattered places.
- **Singletons only for stateless services** (network helper, preferences wrapper, secure storage, logger, analytics, crash reporting), and still registered through DI.
- **MUST NOT** make mutable state a singleton (e.g. a global `UserBloc`). Use an **app-level state manager** (`app/bloc/` or equivalent) provided high in the widget/view tree; features read it from the tree (`context.watch<...>()`) or through an injected interface.
- Rule of thumb: if it holds state that changes with user actions, it is state management, not a singleton.

---

## 8. Navigation, platform, cross-cutting

- Navigation lives in one place (`navigation/` or the project's router). Features navigate by route; they do not import other features' widgets.
- Platform channels, permissions, and native APIs sit behind a domain interface with the implementation in the data/platform layer. Apply the **both platforms** rule of `mobile-project-awareness.md`.
- Logging, analytics, crash reporting, feature flags: injected services, not static calls scattered in UI.
- Offline/caching: decided per repository, policy in the data layer. Android: ProGuard/R8 rules; iOS: App Store requirements when relevant.

---

## 9. Testing (per layer)

| Layer | What to test | How |
|-------|--------------|-----|
| Domain | use cases, business rules | pure unit tests |
| Data | repository impl, mappers, error conversion | unit tests with mocked sources/network |
| Presentation | state holders: every transition incl. Empty, Error, Retry | tests with mocked use cases |
| UI | pages/widgets render each state | widget/UI tests |
| Flow | critical user journeys | integration tests |

- New use case, repository, or state holder = tests in the same change. Bug fix = regression test.
- Tests mirror the source: `test/unit/{features,core}/`, `test/widget/`, `test/integration/`.
- Use the project's existing mocking library (e.g. mockito).

---

## 10. New feature checklist (order of work)

1. Create the feature folder and its `.md` file.
2. Domain: entities, repository interface, use cases.
3. Data: models, repository implementation (error handling), network/storage calls via existing layers.
4. Register dependencies in DI.
5. Presentation: state holder with all required states, thin page, extracted widgets, design-system tokens only.
6. Add navigation route.
7. Tests for each layer.
8. Update the feature `.md` and any architecture doc that drifted.

## 11. Review checklist

| # | Check |
|---|-------|
| 1 | Dependency direction respected; Domain imports nothing from Data/Presentation/frameworks |
| 2 | No cross-feature imports |
| 3 | Entities and DTOs separate; mapping in the repository |
| 4 | No business logic in pages, widgets, or DTOs |
| 5 | States cover Loading/Empty/Error (+ Refreshing/Updating/Pagination where relevant); error state has the standard fields |
| 6 | Pages thin; components extracted; no `_buildX()` beyond one-liners |
| 7 | No hardcoded colors, fonts, asset paths, or strings |
| 8 | Dependencies registered in DI; no mutable singleton |
| 9 | Resources disposed/closed |
| 10 | Feature `.md` updated |
| 11 | Tests added for new use cases/repos/state holders |
| 12 | Both platforms checked if native config or permissions changed |

A failed row is a defect to fix, not a note to leave.

## 12. Forbidden shortcuts

- Calling network or storage directly from a page, widget, or state holder.
- Importing a DTO/model into the UI.
- Importing `data/` from `presentation/`, or any framework package into `domain/`.
- Putting shared code inside one feature and importing it from another.
- One "god" state holder/service handling several features.
- Silently swallowing errors (empty `catch`) or returning `null` instead of a typed failure or Empty state.
- Adding a second state-management or DI library when one already exists.
