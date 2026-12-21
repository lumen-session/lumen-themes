#!/bin/sh
# every theme of themes/ is installed with its themerc
set -u
fail=0
for d in "$(dirname "$0")"/../themes/*/; do
    n=$(basename "$d")
    [ -d "$d/openbox-3" ] || continue
    [ -s "${1:?usage: tests/themes.sh PREFIX}/share/themes/$n/openbox-3/themerc" ] || { echo "not ok - $n"; fail=1; }
done
exit $fail
