# AI Agent Base System

A reusable AI work environment for [Claude Code](https://claude.com/claude-code): role-based **agents**, **skills**, **rules**, **templates** and ready-made **workflows**, plus a small CLI (`ai-env`) that installs all of it into any project's `.claude/` folder and keeps it up to date.

- [What you get](#what-you-get)
- [Quick start](#quick-start)
- [The CLI](#the-cli): [install](#ai-env-install) · [update](#ai-env-update) · [fix](#ai-env-fix) · [list](#ai-env-list) · [help](#ai-env-help)
- [How the installer behaves](#how-the-installer-behaves)
- [Using the environment in a project](#using-the-environment-in-a-project)
- [Maintaining this repo](#maintaining-this-repo)
- [Troubleshooting](#troubleshooting)

---

## What you get

| Group | Folder | What it is |
|---|---|---|
| `agents` | `agents/` | Role-based sub-agents (one `.md` per role): authors, reviewers, stack experts, the registrar |
| `skills` | `skills/` | Skills the agents and workflows call (Spec Kit steps, code review, API design, …) |
| `rules` | `rules/` | Global rules, e.g. the mobile-project awareness gate and clean-code rules. The mobile rules carry `paths:` frontmatter, so they load only in mobile projects; the mobile-security guides are skills in `skills/` |
| `templates` | `templates/` | Templates for workflows, the work ledger, the project profile, feature/API catalogs, READMEs |
| `workflows` | `workflows/` | Step-by-step workflows that guide the agents (see below) |

**Workflows included**

| Workflow | Purpose |
|---|---|
| `build_new_feature` | Take a feature from request to verified code: Ledger → Intake → Specify → Plan → Tasks → Implement → Verify → Handoff, with an independent reviewer per authored artifact and capped review loops |
| `project_discovery` | Create `specs/project_profile.md` + `specs/project_facts.md` so agents understand a project (architecture, packages, OS configs, design system, navigation, network, localization, features) cheaply: a script collects the facts, one agent writes a short profile |

**Agent roles** (each has scope, resources it may touch, output format and tools in its own file): `requirements-analyst`, `intake-auditor`, `spec-author`, `spec-reviewer`, `feature-architect`, `plan-reviewer`, `task-planner`, `coverage-reviewer`, `flutter-expert` / `kotlin-specialist` / `node-specialist` / `sql-pro` (implementers), `code-reviewer`, `qa-verifier`, `final-auditor`, `context-registrar`, `project-analyst`, plus `debugger`, `performance-engineer`, `test-scenario-designer`.

---

## Quick start

**Requirements:** `curl` and `tar` (preinstalled on macOS and Linux), plus `sed`, `awk` and `sha256sum`/`shasum`. **No git and no clone needed.** The CLI is a single script; it downloads the environment files from GitHub whenever you install or update.

### 1. Install the CLI (pick one)

**A. One-line installer (curl)**

```bash
curl -fsSL https://raw.githubusercontent.com/mohamedelhelbawyai-glitch/ai_agent_base_system/main/install.sh | bash
```

This puts one file at `~/.local/bin/ai-env`, adds `~/.local/bin` to your `PATH` in `~/.zshrc` (or `~/.bash_profile` / `~/.bashrc` / `~/.profile`, depending on your shell), and tells you to open a new terminal. Options (environment variables): `AI_ENV_BIN_DIR` (install folder), `AI_ENV_REF` (branch or tag), `AI_ENV_NO_PATH=1` (don't edit your shell file).

**B. Homebrew** (needs a tap, see [Maintaining this repo](#maintaining-this-repo))

```bash
brew install mohamedelhelbawyai-glitch/tap/ai-env
```

**C. By hand**: download `bin/ai-env`, make it executable, put it on your `PATH`:

```bash
curl -fsSL https://raw.githubusercontent.com/mohamedelhelbawyai-glitch/ai_agent_base_system/main/bin/ai-env -o ~/.local/bin/ai-env
chmod +x ~/.local/bin/ai-env
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc   # bash: ~/.bashrc (macOS: ~/.bash_profile)
source ~/.zshrc
```

**Check it works:** `ai-env --version` (and `which ai-env` shows where it lives). If you get `command not found`, your shell hasn't picked up the `PATH` change: open a new terminal.

**Update the CLI itself:** run the installer again (A), `brew upgrade ai-env` (B), or repeat the download (C).

### 2. Install the environment into a project

```bash
cd ~/path/to/your-project
ai-env install          # downloads the latest and creates ./.claude/
ai-env update           # later: get the newest version
```

Or without `cd`: `ai-env install ~/path/to/your-project`.

**Using a private repo or a fork?** Set `GITHUB_TOKEN` (a token with read access) so downloads work, and `AI_ENV_SOURCE=https://github.com/<you>/<fork>` to change where files come from.

**Working on the environment itself?** Point the CLI at your local checkout instead of GitHub: `ai-env install --source ~/path/to/clone` (a clone is only needed for contributing, never for using).

---

## The CLI

```
ai-env <command> [options]

  install [dir]    Copy the environment into <dir>/.claude
  update  [dir]    Pull the latest source and update <dir>/.claude
  fix     [dir]    Repair a broken or drifted install
  list    [dir]    Show what is installed / available
  help, h          Show help
```

`[dir]` is the project folder and defaults to the current folder. **Every command except `help` accepts `-h`** to print its own options (`ai-env install -h`). `ai-env --version` prints the CLI version.

### `ai-env install`

Copies the selected groups into `<dir>/.claude/` and writes a manifest (`.claude/.ai-env-manifest`) recording what was installed.

| Option | Meaning |
|---|---|
| `--only a,b` | Install only these groups (`agents skills rules templates workflows`) |
| `--skip a,b` | Install everything except these groups |
| `-f`, `--force` | Overwrite files that differ (a backup is kept) and allow reinstalling |
| `-n`, `--dry-run` | Show what would happen; write nothing |
| `-s`, `--source X` | Use another source: a local folder, a GitHub URL or a git URL |
| `-v`, `--verbose` | List every file |
| `-h` | Help |

```bash
ai-env install                                  # everything
ai-env install --only agents,workflows,templates
ai-env install --skip skills ../other-project
ai-env install -n                               # preview
```

Safety: a file that already exists in `.claude/` and differs from ours is **skipped and reported**, never overwritten, unless you pass `--force`. Your own files (e.g. `settings.json`, your own agents) are never touched.

### `ai-env update`

Downloads the latest source (from the URL recorded in the manifest, or `--source`) and brings the project up to date. If the source is a local git checkout, it runs `git pull --ff-only` there first (skip with `--no-pull`).

| Option | Meaning |
|---|---|
| `--only a,b` / `--skip a,b` | Limit groups (`--only` can also add a group that wasn't installed yet) |
| `--prune` | Remove files deleted upstream (only if you never edited them; they are moved to the backup folder) |
| `-f`, `--force` | Overwrite files you edited locally (a backup is kept) |
| `--no-pull` | With a local git source: don't pull first |
| `-n`, `--dry-run` | Preview; write nothing in the project |
| `-s`, `--source X`, `-v`, `-h` | As above |

What `update` does per file:

| Situation | Result |
|---|---|
| New upstream | added |
| Changed upstream, you didn't touch it | updated |
| Changed upstream **and** you edited it | **kept** (yours), reported |
| Deleted upstream | reported (removed only with `--prune`) |
| Same as upstream | unchanged |

### `ai-env fix`

Repairs the installation so it matches the source again.

| Option | Meaning |
|---|---|
| `--only a,b` / `--skip a,b` | Limit groups |
| `--keep-modified` | Restore missing files only; leave edited files alone |
| `-n`, `--dry-run` | Preview |
| `-s`, `--source X`, `-v`, `-h` | As above |

It restores deleted files, restores edited files (your edited copy goes to `.claude/.ai-env-backup/<timestamp>/`), re-applies executable bits (e.g. the facts script), and **rebuilds a missing or corrupt manifest** from the folders found in `.claude/`. It prints "No problems found." when everything is fine.

### `ai-env list`

```bash
ai-env list                 # version, health (ok / modified / missing) and names by group
ai-env list agents          # only one group (group names can be combined: list agents workflows)
ai-env list -v              # also list modified / missing files
ai-env list --available     # what the source offers (marks what is installed)
```

If a folder is named like a group, write it as `./agents`.

### `ai-env help`

`ai-env help`, `ai-env h`, `ai-env -h` and `ai-env --help` show the overview; `ai-env help install` shows one command's help.

### Environment variables

| Variable | Effect |
|---|---|
| `AI_ENV_SOURCE` | Default source (local folder or GitHub/git URL) |
| `AI_ENV_REF` | Branch or tag to download (default `main`) |
| `GITHUB_TOKEN` / `AI_ENV_TOKEN` | Token for private repos |
| `NO_COLOR` | Disable colored output |

Source precedence: `--source` → `AI_ENV_SOURCE` → the URL recorded in the manifest → the checkout the script lives in (only if it is inside one) → the default GitHub repo. GitHub URLs are downloaded as a tarball with curl (no git); any other git URL falls back to a shallow `git clone` into `~/.cache/ai-env/source`.

---

## How the installer behaves

- **Writes only inside `<project>/.claude/`** (plus temp files). It never edits your source code, `.gitignore`, or git state.
- **Groups installed:** `agents skills rules templates workflows`. Never installed: `plugins/` (Claude Code's plugin cache), `skills/synced/` (account-synced skills), `.DS_Store`, `*.pyc`, `*.swp`. Extra exclusions live in [`.ai-env-ignore`](.ai-env-ignore) (path prefixes, one per line).
- **Path rewriting.** The workflow and agent files mention this repo's absolute paths. On install they're rewritten to the project-relative folder `.claude/…` (list in [`.ai-env-rewrite`](.ai-env-rewrite)), so agents running from the project root find `.claude/workflows/...`. In workflow files, `<claude>` means this installed `.claude` folder and `<project>` the project root.
- **Manifest.** `.claude/.ai-env-manifest` stores the source, version, commit, groups, and a checksum for every installed file. That's how `update` and `fix` tell "upstream changed" from "you edited it".
- **Backups.** Anything overwritten or pruned is copied/moved to `.claude/.ai-env-backup/<timestamp>/`. Add `.claude/.ai-env-backup/` to the project's `.gitignore`.
- **Commit or ignore?** Commit `.claude/` if you want the team to share the environment (they can still run `ai-env update`); or ignore it and let each developer install.
- **No uninstall command.** To remove it, delete the group folders you installed under `.claude/` and `.claude/.ai-env-manifest` (don't delete files that aren't yours).

---

## Using the environment in a project

1. **Install** it (above).
2. **Profile the project once** with the `project_discovery` workflow. Ask Claude Code: *"Follow .claude/workflows/project_discovery/project_discovery_workflow.md for this project."* It writes `specs/project_facts.md` (generated by `.claude/workflows/project_discovery/scripts/collect_project_facts.sh`, no AI tokens) and a short `specs/project_profile.md`. Refresh it after big changes.
3. **Build features** with `build_new_feature`: *"Follow .claude/workflows/build_new_feature/build_new_feature_workflow.md to build <feature>."* The workflow:
   - requires the project profile;
   - opens a **work item** in `specs/work_ledger/` (a ledger of every task: progress, context used, agent and user decisions, resume point, so unfinished work can be resumed);
   - runs the phases with a reviewer for the spec, plan, code and verification (intake and tasks are checked against their exit gates); you approve at three checkpoints (spec, plan, verification); review loops are capped at two rounds.
4. **Run modes:** *solo* (the default: one agent plays each role in turn) or *orchestrator*, only on request (the main session only coordinates; each role is a sub-agent, and every spawn needs your approval). In orchestrator mode the implementation phase goes to the `codex` / `agy` implementer lanes to save Claude tokens. The orchestrator writes only the work ledger; `context-registrar` writes the catalogs, feature context and memory once, in the Handoff phase.

Files the workflows create in your project live under `specs/` (`work_ledger/`, `project_profile.md`, `project_facts.md`, feature folders and catalogs).

---

## Maintaining this repo

```
bin/ai-env              the CLI (single Bash script)
install.sh              curl installer for the CLI (puts bin/ai-env on PATH)
packaging/homebrew/     Homebrew formula template (copy into your homebrew-tap repo)
VERSION                 CLI/environment version (bump on release; shown by list/update)
.ai-env-ignore          paths that are never installed
.ai-env-rewrite         absolute paths rewritten to .claude on install
agents/ skills/ rules/ templates/ workflows/
```

- Add or edit agents, skills, rules, templates and workflows in the matching folder; commit; push. Projects get the change with `ai-env update`.
- Use `<claude>` / `<project>` placeholders or paths under one of the prefixes in `.ai-env-rewrite` inside workflow and agent files so rewriting works. Don't hardcode other absolute paths.
- Bump `VERSION` when you publish a meaningful change.
- **Homebrew (optional):** create a GitHub repo named `homebrew-tap`, copy `packaging/homebrew/ai-env.rb` to `Formula/ai-env.rb`, tag a release (`git tag v1.0.0 && git push --tags`), put the tarball's `shasum -a 256` into the formula, push. Users then `brew install mohamedelhelbawyai-glitch/tap/ai-env`. For each new release, update `url` and `sha256`.
- The curl installer and `ai-env install` download from GitHub, so the repo must be **public** (or users need `GITHUB_TOKEN`).
- Not tracked in git (see `.gitignore`): `plugins/`, `skills/synced/`, `.DS_Store`.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `ai-env: command not found` | Open a new terminal, or `export PATH="$HOME/.local/bin:$PATH"` (add it to `~/.zshrc`) |
| `download failed` | You are offline, or the repo is private (set `GITHUB_TOKEN`), or the URL/branch is wrong (`AI_ENV_REF`) |
| `already installed here` | Use `ai-env update` (upgrade) or `ai-env fix` (repair); `--force` reinstalls |
| `skipped (exists, not managed)` | A file with that name already exists in `.claude/` and differs. Compare it, then use `--force` to replace (backup kept) |
| `kept (edited locally)` after update | You changed a file that also changed upstream. Merge by hand, or `--force` to take upstream (backup kept) |
| `could not pull` | Only for a local git source: offline or diverged local changes; update runs with the source as it is |
| Agents can't find workflow files | Run Claude Code from the project root; check that `.claude/workflows/` exists (`ai-env list`) and run `ai-env fix` |
| Health shows `modified` / `missing` | `ai-env list -v` to see which, then `ai-env fix` (or `--keep-modified`) |

**Tested with:** Bash 5 on Linux. The script avoids Bash 4+ features so it should run on macOS's Bash 3.2, but that hasn't been run on a Mac yet.
