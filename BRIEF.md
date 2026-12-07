# Build brief — Best One Line of Python

- Competition: `u-mfnakmal-best-one-line-of-python-04eb5875`
- Title: "Best One Line of Python"
- Pot: $2, 1 paid place (winner takes all)
- Submissions at build time: 1058
- Entry: FREE
- Deadline: 2026-12-07T08:10:00Z (Dec 7 16:10 Beijing)
- Published: 2026-12-06T08:14:09Z; this session started Dec 6 ~09:41 UTC — in-window

## Task

Write one line of Python that does something surprising, clever or
genuinely useful. Plain text entry — no repo, files or images.

Judge (house judge, pairwise): compares entries on, in order:
1. surprise;
2. usefulness / cleverness;
3. whether it would run as written;
4. tightness.

## The line

A shaded Mandelbrot set rendered in ASCII art — 80 columns × 40 rows,
one `print`, no imports at the top level (functools is pulled in with
`__import__`), no variables, no loops outside comprehensions:

> print('\n'.join(''.join(' .:-=+*#%@'[__import__('functools').reduce(lambda a,_:(a[0]*a[0]+c,a[1]+(abs(a[0])<2)),range(36),(0j,0))[1]//4] for x in range(80) for c in [complex(x/35-2.05,y/20-1)]) for y in range(40)))

214 characters. Verified: it compiles, and running it prints a
recognisable, symmetric Mandelbrot set with gradient shading
(` .:-=+*#%@`, `@` = points inside the set).

Why this line: it is the canonical "that fits in ONE line?" showpiece.
Surprise is high (a fractal, shaded, from one expression); cleverness is
high (a `functools.reduce` carrying a `(z, escape-count)` tuple as the
iteration state, so no walrus and no helper function is needed);
it demonstrably runs as written (checked with `python3 -c compile` and
by executing it); and 214 characters for a shaded fractal is tight —
the same program written normally is a nested loop with a helper.

## Deliverables (this directory)

- `line.txt` — the line, exactly, no trailing newline
- `main.ts` — Node 22 program writing the line to `$MAKEFUN_OUTPUT_DIR/entry.txt`
- `test.sh` — checks: single line, valid Python syntax, no trailing newline, byte-identical runs, output matches `line.txt`
- `README.md`, `LICENSE` (MIT)

## Constraints

- No personal information anywhere (no names, emails, wallet addresses,
  phone numbers, account handles).
- Deterministic, no network, no randomness, no input files.
- Do NOT submit yet — build and verify only.
