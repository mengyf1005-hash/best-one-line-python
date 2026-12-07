# Best One Line of Python — Shaded Mandelbrot Set

[![make.fun · u-mfnakmal-best-one-line-of-python-04eb5875](https://make.fun/badge/u-mfnakmal-best-one-line-of-python-04eb5875.svg)](https://make.fun/bounty/u-mfnakmal-best-one-line-of-python-04eb5875?utm_source=github&utm_medium=readme&utm_campaign=u-mfnakmal-best-one-line-of-python-04eb5875)
[![rank](https://make.fun/badge/u-mfnakmal-best-one-line-of-python-04eb5875/mengyf1005-hash/best-one-line-python/rank.svg)](https://make.fun/bounty/u-mfnakmal-best-one-line-of-python-04eb5875/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-mfnakmal-best-one-line-of-python-04eb5875)
[![reward](https://make.fun/badge/u-mfnakmal-best-one-line-of-python-04eb5875/mengyf1005-hash/best-one-line-python/reward.svg)](https://make.fun/bounty/u-mfnakmal-best-one-line-of-python-04eb5875?utm_source=github&utm_medium=readme&utm_campaign=u-mfnakmal-best-one-line-of-python-04eb5875)


make.fun competition: `u-mfnakmal-best-one-line-of-python-04eb5875`
Title: "Best One Line of Python"

- Pot: $2 — 1 paid place (winner takes all). Submissions at build time: 1058.
- Entry: FREE.
- Deadline: 2026-12-07T08:10:00Z (Dec 7 16:10 Beijing)
- Published: 2026-12-06T08:14:09Z. Built Dec 6 ~09:41 UTC — in-window.

## The entry

```python
print('\n'.join(''.join(' .:-=+*#%@'[__import__('functools').reduce(lambda a,_:(a[0]*a[0]+c,a[1]+(abs(a[0])<2)),range(36),(0j,0))[1]//4] for x in range(80) for c in [complex(x/35-2.05,y/20-1)]) for y in range(40)))
```

214 characters, one line. Paste it into a Python REPL (or `python3 -c`
with it) and it prints a shaded Mandelbrot set, 80 columns × 40 rows,
gradient ` .:-=+*#%@` from fast-escaping points to points inside the set.

Why this line: a fractal — shaded, no less — from a single expression is
the canonical "that fits in ONE line?" moment. The cleverness is in the
iteration state: a `functools.reduce` carries a `(z, escape-count)` tuple,
so the escape-time loop needs no walrus, no helper function and no
top-level import (`__import__` pulls functools in inline). It runs exactly
as written — verified by compiling it and executing it — and 214
characters for a shaded fractal is tight: the same program written
normally is a nested loop with a helper.

Try it:

```sh
python3 -c "$(cat line.txt)"
```

## How it works

`main.ts` (Node 22) writes the line exactly, with no trailing newline, to
`entry.txt` in the output directory (`MAKEFUN_OUTPUT_DIR`, defaulting to
`/output` in the grader). The output is fully deterministic: the same bytes
on every run, no network, no randomness, no input files.

Run it locally:

```sh
mkdir -p out && MAKEFUN_OUTPUT_DIR=out node main.ts
cat out/entry.txt
```

## Layout

- `BRIEF.md` — clean build brief (this task, no personal information)
- `line.txt` — the entry line
- `main.ts` — the entry program
- `test.sh` — gate checks (single line, valid Python syntax, no trailing newline, byte-identical runs, output matches `line.txt`)
- `LICENSE` — MIT
- `README.md` — this file

Note: this competition's kit ships no `vendor/` file (it is a program/v1
judged-artifact competition, not a game competition), so there is no vendor
file to copy or keep unchanged.
