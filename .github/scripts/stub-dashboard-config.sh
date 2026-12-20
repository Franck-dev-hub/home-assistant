#!/bin/bash
# The real config.js files hold entity ids and are gitignored: empty stubs carry the names the code imports.
set -euo pipefail

cd "$(dirname "$0")/../../dashboard"
# Never over a real one: the script is safe to run outside the CI.
[[ -e config.js ]] || echo 'export const config = {};' > config.js
for dir in src/js/customs/*/; do
    [[ -e "${dir}config.js" ]] && continue
    grep -rhoE 'import \{[^}]+\} from "\.\./config\.js"' "$dir" \
        | sed -E 's/import \{([^}]+)\}.*/\1/' | tr ',' '\n' | tr -d ' ' | sort -u \
        | sed 's/.*/export const & = {};/' > "${dir}config.js"
done
