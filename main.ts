// Best One Line of Python — Mandelbrot ASCII art in one Python expression.
// Competition slug: u-mfnakmal-best-one-line-of-python-04eb5875
//
// This program's only job is to hand over the entry line below, exactly
// as written, with no trailing newline. It writes entry.txt into the
// directory named by MAKEFUN_OUTPUT_DIR (falling back to /output).
// To try it outside the grader:
//   mkdir -p out && MAKEFUN_OUTPUT_DIR=out node main.ts
import * as fs from "node:fs";
import * as path from "node:path";

// The entry itself: one Python statement that prints an 80x40 shaded
// Mandelbrot picture using a gradient of ten characters.
const entryLine =
  "print('\\n'.join(''.join(' .:-=+*#%@'[__import__('functools').reduce(lambda a,_:(a[0]*a[0]+c,a[1]+(abs(a[0])<2)),range(36),(0j,0))[1]//4] for x in range(80) for c in [complex(x/35-2.05,y/20-1)]) for y in range(40)))";

// Fail-fast guard: verify the embedded line before writing anything.
// It must be non-empty, a single line, within the 1000-char gate, and
// byte-identical to line.txt. Throw instead of writing a bad entry.
const lineFromFile = fs.readFileSync(new URL("line.txt", import.meta.url), "utf8");
if (entryLine.length === 0) throw new Error("entry line is empty");
if (/[\r\n]/.test(entryLine)) throw new Error("entry line must be a single line");
if (entryLine.length > 1000) throw new Error(`entry line is ${entryLine.length} chars, over the 1000-char gate`);
if (entryLine !== lineFromFile) throw new Error("embedded entry line does not match line.txt");

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
const target = path.join(outDir, "entry.txt");

fs.mkdirSync(outDir, { recursive: true });
fs.writeFileSync(target, entryLine, "utf8");
