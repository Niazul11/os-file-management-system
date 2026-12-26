#!/bin/bash
# Runs the real menu in a throwaway folder and checks the result of each option.
script="$(cd "$(dirname "$0")/.." && pwd)/file_manager.sh"; export TERM=xterm; t=$(mktemp -d); cd "$t" || exit 1; mkdir sub; fail=0
ok(){ if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; fail=1; fi; }
printf '3\n3\nnote\n\n\n5\nnote.txt\nnew.txt\n\n5\nnew.txt\nsub/moved.txt\n\n0\n' | bash "$script" >/dev/null 2>&1
ok "create, rename, move to a folder" '[ -f sub/moved.txt ] && [ ! -e new.txt ] && [ ! -e note.txt ]'
echo hello > a.txt
printf "5\nsub/moved.txt\n$t/abs.txt\n\n0\n" | bash "$script" >/dev/null 2>&1; ok "move with a full path" "[ -f abs.txt ] && [ ! -e sub/moved.txt ]"; [ -f abs.txt ] && mv abs.txt sub/moved.txt
o2=$(printf "5\nsub/moved.txt\n$t/none/x.txt\n\n0\n" | bash "$script" 2>&1); ok "a failed move says so" "grep -q \"Rename failed\" <<<\"\$o2\""
out=$(printf '9\na.txt\nsub\n\n7\n1\nmoved.txt\n\n8\na.txt\n\n1\nsub\n\n0\n' | bash "$script" 2>&1)
ok "copy" '[ "$(cat sub/a.txt)" = hello ]'; ok "search" 'grep -q "1) .*sub/moved.txt" <<<"$out"'; ok "view" 'grep -qx hello <<<"$out"'; ok "navigate" 'grep -q "Entered: .*sub" <<<"$out"'
printf '4\na.txt\nn\n\n0\n' | bash "$script" >/dev/null 2>&1; ok "delete can be cancelled" '[ -f a.txt ]'
printf '4\na.txt\ny\n\n4\nsub\ny\n\n0\n' | bash "$script" >/dev/null 2>&1; ok "delete file and folder" '[ ! -e a.txt ] && [ ! -e sub ]'
rm -rf "$t"; exit $fail
