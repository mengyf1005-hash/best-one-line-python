#!/bin/sh
# Gate checks for the Best One Line of Python entry.
# Exit non-zero on any failure.
set -eu
cd "$(dirname "$0")"

fail() { echo "FAIL: $1" >&2; exit 1; }

# 1. line.txt exists and is a single line (no newline at all, no embedded newline)
[ -f line.txt ] || fail "line.txt missing"
if [ "$(wc -l < line.txt)" -ne 0 ]; then fail "line.txt contains a newline"; fi
if [ "$(wc -c < line.txt)" -eq 0 ]; then fail "line.txt is empty"; fi

# 2. The line is valid Python syntax and runs as written (compile + execute)
python3 -c "compile(open('line.txt', encoding='utf-8').read(), '<line>', 'exec'); print('python compile: OK')" || fail "line.txt is not valid Python syntax"
python3 -c "exec(open('line.txt', encoding='utf-8').read())" > /tmp/best-python-render.txt || fail "line does not run as written"
# Render sanity: 40 rows, 80 cols each, contains the set's solid core
python3 -c "
rows = open('/tmp/best-python-render.txt').read().splitlines()
assert len(rows) == 40, f'expected 40 rows, got {len(rows)}'
assert all(len(r) == 80 for r in rows), 'not all rows are 80 cols'
assert any('@' * 10 in r for r in rows), 'no solid Mandelbrot core in render'
print('render: 40x80, solid core present: OK')
"

# 3. No trailing newline in line.txt (last byte is not 0x0a)
python3 -c "
data = open('line.txt', 'rb').read()
assert not data.endswith(b'\n'), 'line.txt has a trailing newline'
print('no trailing newline: OK')
"

# 4. main.ts runs and produces byte-identical output across two runs, matching line.txt
rm -rf /tmp/best-python-out1 /tmp/best-python-out2
MAKEFUN_OUTPUT_DIR=/tmp/best-python-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/best-python-out2 node main.ts
cmp /tmp/best-python-out1/entry.txt /tmp/best-python-out2/entry.txt || fail "two runs differ"
cmp /tmp/best-python-out1/entry.txt line.txt || fail "entry.txt does not match line.txt"
CHARS=$(python3 -c "print(len(open('line.txt', encoding='utf-8').read()))")
echo "chars: $CHARS"

# 5. No network / no randomness in main.ts (static check)
grep -qE "fetch|http|random|Date|Math\.random" main.ts && fail "main.ts references network/random/time"
grep -q "functools" main.ts || fail "main.ts does not contain the line"

# 6. No personal info in any deliverable (generic shapes only: email,
# phone-like digit runs, long base58 wallet-like tokens, home paths).
# No literal personal values are used here, so this script itself is clean.
grep -qiE "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts BRIEF.md README.md && fail "email-shaped string found in deliverables"
grep -qE "1[0-9]{10}" line.txt main.ts BRIEF.md README.md && fail "phone-like digit run found in deliverables"
grep -qE "[1-9A-HJ-NP-Za-km-z]{32,44}" line.txt main.ts BRIEF.md README.md && fail "wallet-like token found in deliverables"
grep -qF "/home/hatch" line.txt main.ts BRIEF.md README.md && fail "home path found in deliverables"

echo "ALL CHECKS PASSED: $CHARS chars, valid + runnable Python, byte-identical runs"
