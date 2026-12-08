#!/usr/bin/env bash
# Usage: collect_feature_impact.sh <project-root> <feature-path>...
# Prints search leads for impact analysis. Read-only. Feature paths are relative to the project root.
set -uo pipefail
[ $# -ge 2 ] || { echo "usage: $0 <project-root> <feature-path>..." >&2; exit 2; }
cd "$1" || exit 2
shift
for p in "$@"; do [ -e "$p" ] || { echo "not found: $p" >&2; exit 2; }; done

CODE='\.(dart|kt|java|swift|ts|tsx|js|jsx)$'
all=$( { git ls-files -co --exclude-standard 2>/dev/null || find . -type f | sed 's|^\./||'; } |
  grep -E "$CODE" | grep -Ev '(^|/)(node_modules|build|dist|\.dart_tool|Pods)/|\.(g|freezed|gr)\.dart$')
inside=$(for p in "$@"; do p=${p%/}; printf '%s\n' "$all" | awk -v p="$p" '$0==p || index($0,p"/")==1'; done | sort -u)
[ -n "$inside" ] || { echo "no source files under: $*" >&2; exit 1; }
outside=$(printf '%s\n' "$all" | grep -Fxv -f <(printf '%s\n' "$inside"))

search() { # <regex> <file list>
  [ -n "$2" ] || return 0
  printf '%s\n' "$2" | tr '\n' '\0' | xargs -0 grep -HnE -- "$1" 2>/dev/null | head -n 60
}

echo "## Feature files"
printf '%s\n' "$inside" | while read -r f; do echo "$f ($(wc -l < "$f" | tr -d ' ') lines)"; done

echo; echo "## Outside files that import or name a feature file (leads)"
names=$(printf '%s\n' "$inside" | sed -E 's|.*/||; s|\.[^.]+$||' | grep -Evx 'index|main' | sort -u | paste -sd '|' -)
[ -n "$names" ] && search "(import|export|require|from).*[/.'\"]($names)([.'\"; ]|$)" "$outside"

echo; echo "## Outside uses of types declared in the feature (leads)"
types=$(printf '%s\n' "$inside" | tr '\n' '\0' | xargs -0 grep -hoE '\b(class|enum|interface|mixin|object|struct|typedef) +[A-Z][A-Za-z0-9_]+' 2>/dev/null |
  awk '{print $2}' | sort -u | paste -sd '|' -)
[ -n "$types" ] && search "(^|[^A-Za-z0-9_])($types)([^A-Za-z0-9_]|$)" "$outside"

echo; echo "## API paths and HTTP calls in the feature"
search "['\"\`]/[a-zA-Z0-9_{}\$:-]+/[^'\"\` ]*|https?://|\.(get|post|put|patch|delete)(<[^>]*>)?\(|@(GET|POST|PUT|PATCH|DELETE)" "$inside"

echo; echo "## Routes, storage and events in the feature"
search "SharedPreferences|SecureStorage|localStorage|Hive\.|DataStore|pushNamed|context\.(go|push)|navigate\(|(Route|route)[A-Za-z]*[ =:(]|\.emit\(|logEvent" "$inside"

echo; echo "## Tests that mention the feature"
tests=$(printf '%s\n' "$all" | grep -E '(^|/)(test|tests|__tests__|androidTest|integration_test)/|[._](test|spec)\.')
[ -n "$tests" ] && [ -n "$names$types" ] && search "($names${types:+|$types})" "$tests" | cut -d: -f1 | sort -u

echo; echo "(each search is capped at 60 lines)"
