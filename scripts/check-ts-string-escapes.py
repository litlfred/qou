#!/usr/bin/env python3
r"""check-ts-string-escapes.py — catch unescaped LaTeX backslashes in folio/**/*.ts strings.

WHY THIS EXISTS (2026-12-30, issue #21695, owner directive 12:27-12:28Z)
------------------------------------------------------------------------
In TypeScript/JavaScript string literals (`"..."` and `'...'`), a single backslash
before a LaTeX macro fails in two distinct ways:

  1. `invalid-json-escape` (Rule A):
     Characters outside JSON's escape alphabet (`\"`, `\\`, `\/`, `\b`, `\f`, `\n`,
     `\r`, `\t`, `\uXXXX`) — such as `\mathrm`, `\alpha`, `\mathcal`, `\pm`, `\{`,
     `\_` — are treated by JS/TS as silent identity escapes (`"\mathrm"` evaluates
     to `"mathrm"`, dropping the backslash in generated `.jsonld` nodes), while
     `folio-assistant-sci/adapters/paper/lean/lean-kg-ingest.ts:307` parses raw
     `title:` regex captures with `JSON.parse`, crashing `site-publish.yml` with
     `SyntaxError: JSON Parse error: Invalid escape character ...` (#21695).

  2. `ctrl-char-latex` (Rule B):
     LaTeX macros starting with `b`, `f`, `n`, `r`, `t`, or `v` — such as `\tau`,
     `\text`, `\theta`, `\times`, `\tilde`, `\to`, `\nu`, `\nabla`, `\neq`, `\neg`,
     `\frac`, `\forall`, `\rho`, `\right`, `\rightarrow`, `\beta`, `\bar`, `\binom`,
     `\big`, `\varphi`, `\varepsilon`, `\vee` — collide with JS/TS control-character
     escapes (`\t` TAB, `\n` LF, `\f` FF, `\r` CR, `\b` BS, `\v` VT), silently
     replacing the macro prefix with an ASCII control byte that `JSON.parse` accepts
     without error!

MODES
-----
  python3 scripts/check-ts-string-escapes.py --selftest
  python3 scripts/check-ts-string-escapes.py --staged
  python3 scripts/check-ts-string-escapes.py --base origin/main
  python3 scripts/check-ts-string-escapes.py --all [--strict]
  python3 scripts/check-ts-string-escapes.py --count
  python3 scripts/check-ts-string-escapes.py --paths folio/meqou-annexes/.../foo.ts

Part of `Process_PrecommitContentLint` (`processes/tools/precommit-content-lint.bpmn`,
skill `skills/local/precommit-content-lint.md`).
"""
from __future__ import annotations

import argparse
import dataclasses
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SKIP_DIRS = {"lean", "node_modules", "pipeline", "schema", "scripts", "tests", "__tests__"}

# Lexical scanner over TS source: skips // comments, /* */ comments, String.raw`...`,
# and regular `...` template literals before matching "..." (group 1) or '...' (group 2).
TOKEN_RE = re.compile(
    r"//[^\n]*"
    r"|/\*[\s\S]*?\*/"
    r"|String\.raw`(?:[^`\\]|\\[\s\S])*`"
    r"|`(?:[^`\\]|\\[\s\S])*`"
    r"|\"((?:[^\"\\]|\\[\s\S])*)\""
    r"|'((?:[^'\\]|\\[\s\S])*)'"
)

TITLE_PROP_RE = re.compile(r"\btitle\s*:\s*$")
VALID_JSON_ESC = set('"\\/bfnrt')
HEX_DIGITS = set("0123456789abcdefABCDEF")

# Unmistakable LaTeX macros whose initial letter collides with JS control escapes
# (\b, \f, \n, \r, \t, \v). Genuine standalone "\n" or "\t" indentation is NOT matched.
LATEX_CTRL_RE = re.compile(
    r"\\("
    r"tau|text(?:rm|bf|it|sf|tt|up|normal)?|theta|times|tilde|to|top"
    r"|triangle(?:left|right|q)?|tfrac|tanh|tan"
    r"|nu|nabla|neq|ne|neg|notin|ni|natural|nmid|nparallel|nsubseteq"
    r"|frac|forall|flat|frown|fint"
    r"|rho|right(?:arrow|harpoondown|harpoonup|leftarrows|leftharpoons)?|rtimes|rangle|rceil|rfloor|rm"
    r"|beta|bar|binom|big(?:cup|cap|oplus|otimes|sqcup|vee|wedge|uplus|odot|l|r|m)?"
    r"|bm|bot|bullet|bowtie|backslash|breve"
    r"|varphi|varepsilon|vartheta|varpi|varrho|varsigma|varnothing|vdash|vDash|vdots|vec|vee"
    r")(?![A-Za-z])"
)


@dataclasses.dataclass(frozen=True)
class Finding:
    path: str
    line: int
    rule: str        # "invalid-json-escape" | "ctrl-char-latex"
    in_title: bool   # True when the string literal is the value of `title:`
    snippet: str

    def format(self) -> str:
        scope = "title (CRITICAL: crashes site-publish JSON.parse)" if self.in_title else "manifest string"
        fixed = "\\" + self.snippet if self.snippet.startswith("\\") else self.snippet
        return f"{self.path}:{self.line}: [{self.rule}] in {scope}: `{self.snippet}` (write `{fixed}`)"


def is_manifest_ts(rel_path: str) -> bool:
    p = pathlib.PurePosixPath(rel_path.replace("\\", "/"))
    if len(p.parts) < 2 or p.parts[0] != "folio" or p.suffix != ".ts":
        return False
    return not any(part in SKIP_DIRS for part in p.parts[1:])


def scan_string_literal(raw: str, quote: str, rel_path: str, base_line: int, in_title: bool) -> list[Finding]:
    if "\\" not in raw:
        return []
    out: list[Finding] = []
    i = 0
    n = len(raw)
    line_offset = 0
    while i < n:
        ch = raw[i]
        if ch == "\n":
            line_offset += 1
            i += 1
            continue
        if ch != "\\":
            i += 1
            continue
        if i + 1 >= n:
            out.append(Finding(rel_path, base_line + line_offset, "invalid-json-escape", in_title, "\\"))
            break
        nxt = raw[i + 1]
        if nxt == "\n":
            line_offset += 1
            i += 2
            continue
        if nxt == "\r":
            i += 2
            continue
        if nxt == "\\" or (quote == "'" and nxt == "'") or (quote == '"' and nxt == '"'):
            i += 2
            continue
        mc = LATEX_CTRL_RE.match(raw, i)
        if mc:
            out.append(
                Finding(
                    rel_path,
                    base_line + line_offset,
                    "ctrl-char-latex",
                    in_title,
                    "\\" + mc.group(1),
                )
            )
            i += 1 + len(mc.group(1))
            continue
        if nxt in VALID_JSON_ESC:
            i += 2
            continue
        if nxt == "u":
            if i + 2 < n and raw[i + 2] == "{":
                end = raw.find("}", i + 3)
                if end != -1 and end > i + 3 and all(c in HEX_DIGITS for c in raw[i + 3 : end]):
                    i = end + 1
                    continue
            if i + 5 < n and all(c in HEX_DIGITS for c in raw[i + 2 : i + 6]):
                i += 6
                continue
        end_snip = min(n, i + 12)
        snip = raw[i:end_snip].splitlines()[0]
        out.append(Finding(rel_path, base_line + line_offset, "invalid-json-escape", in_title, snip))
        i += 2
    return out


def scan_source(src: str, rel_path: str) -> list[Finding]:
    if "\\" not in src:
        return []
    findings: list[Finding] = []
    for m in TOKEN_RE.finditer(src):
        dq, sq = m.group(1), m.group(2)
        if dq is None and sq is None:
            continue
        raw = dq if dq is not None else sq
        if "\\" not in raw:
            continue
        quote = '"' if dq is not None else "'"
        prefix = src[max(0, m.start() - 48) : m.start()]
        in_title = bool(TITLE_PROP_RE.search(prefix))
        line_no = src.count("\n", 0, m.start()) + 1
        findings.extend(scan_string_literal(raw, quote, rel_path, line_no, in_title))
    return findings


def scan_file(root: pathlib.Path, rel_path: str) -> list[Finding]:
    p = root / rel_path
    if not p.is_file():
        return []
    data = p.read_bytes()
    if b"\\" not in data:
        return []
    return scan_source(data.decode("utf-8", errors="replace"), rel_path)


def git_lines(root: pathlib.Path, *args: str) -> list[str]:
    r = subprocess.run(["git", *args], cwd=root, capture_output=True, text=True)
    if r.returncode != 0:
        return []
    return [line.strip() for line in r.stdout.splitlines() if line.strip()]


def all_manifest_files(root: pathlib.Path) -> list[str]:
    folio = root / "folio"
    if not folio.is_dir():
        return []
    out: list[str] = []
    for p in sorted(folio.rglob("*.ts")):
        rel = p.relative_to(root).as_posix()
        if is_manifest_ts(rel):
            out.append(rel)
    return out


def staged_manifest_files(root: pathlib.Path) -> list[str]:
    paths = set(git_lines(root, "diff", "--cached", "--name-only", "--diff-filter=ACMR"))
    paths |= set(git_lines(root, "diff", "--name-only", "--diff-filter=ACMR"))
    paths |= set(git_lines(root, "ls-files", "--others", "--exclude-standard", "--", "folio"))
    return sorted(p for p in paths if is_manifest_ts(p))


def selftest() -> int:
    # 1. #21695 reproducer: unescaped \mathrm in title
    bad_title = (
        'export default theorem({\n'
        '  label: "thm:test",\n'
        '  title:\n'
        '    "Identities: $\\mathrm{SU}(2)_L$ elimination",\n'
        '});\n'
    )
    f1 = scan_source(bad_title, "folio/meqou-annexes/ch/test.ts")
    assert len(f1) == 1 and f1[0].in_title and f1[0].rule == "invalid-json-escape", f1

    # 2. Properly escaped \\mathrm and \\tau in title -> 0 findings
    good_title = (
        'export default theorem({\n'
        '  label: "thm:test",\n'
        '  title: "Identities: $\\\\mathrm{SU}(2)_L$ and $\\\\tau_e$",\n'
        '});\n'
    )
    assert scan_source(good_title, "folio/meqou-annexes/ch/test.ts") == []

    # 3. Rule B control-character LaTeX collisions (\t, \n, \f, \r, \b, \v)
    ctrl_src = (
        'export default remark({\n'
        '  authorNotes: [{ kind: "note", date: "2026-12-30",\n'
        '    body: "$\\tau$ $2\\times 2$ $\\nu$ $\\frac{1}{2}$ $\\rho$ $\\beta$ $\\varphi$"\n'
        '  }],\n'
        '});\n'
    )
    f3 = scan_source(ctrl_src, "folio/meqou-standard-model/ch/rem.ts")
    assert [x.snippet for x in f3] == [
        "\\tau", "\\times", "\\nu", "\\frac", "\\rho", "\\beta", "\\varphi"
    ], f3
    assert all(x.rule == "ctrl-char-latex" and not x.in_title for x in f3), f3

    # 4. Genuine \n and \t formatting escapes + comments + String.raw must NOT trigger
    clean_src = (
        '// Comment with \\mathrm{SU}(2) and \\tau and \\frac{1}{2}\n'
        '/* Block comment \\beta \\alpha */\n'
        'const raw = String.raw`\\mathrm{SU}(2) \\tau`;\n'
        'export default remark({\n'
        '  title: "Line 1\\nLine 2\\tindented \\\\alpha \\\\tau \\\\frac{1}{2} \\u03b1",\n'
        '});\n'
    )
    assert scan_source(clean_src, "folio/meqou-foundations/ch/clean.ts") == []
    print("check-ts-string-escapes: selftest PASS (4/4 cases)")
    return 0


def run_base_diff(root: pathlib.Path, base_ref: str) -> int:
    r = subprocess.run(["git", "rev-parse", "--verify", base_ref], cwd=root, capture_output=True, text=True)
    if r.returncode != 0:
        print(f"check-ts-string-escapes: base ref '{base_ref}' not found", file=sys.stderr)
        return 2
    base_sha = r.stdout.strip()
    changed = sorted(
        p for p in (
            set(git_lines(root, "diff", "--name-only", "--diff-filter=ACMR", base_sha))
            | set(git_lines(root, "ls-files", "--others", "--exclude-standard", "--", "folio"))
        )
        if is_manifest_ts(p)
    )
    added: list[Finding] = []
    carried = 0
    for rel in changed:
        head_f = scan_file(root, rel)
        if not head_f:
            continue
        prev = subprocess.run(["git", "show", f"{base_sha}:{rel}"], cwd=root, capture_output=True, text=True)
        base_f = scan_source(prev.stdout, rel) if prev.returncode == 0 else []
        base_counts: dict[tuple[str, bool, str], int] = {}
        for bf in base_f:
            key = (bf.rule, bf.in_title, bf.snippet)
            base_counts[key] = base_counts.get(key, 0) + 1
        for hf in head_f:
            key = (hf.rule, hf.in_title, hf.snippet)
            # Any title defect on a touched file ALWAYS blocks, even if carried.
            if hf.in_title:
                added.append(hf)
            elif base_counts.get(key, 0) > 0:
                base_counts[key] -= 1
                carried += 1
            else:
                added.append(hf)
    # Also scan all untouched manifest titles so an existing main title crash is visible.
    for rel in all_manifest_files(root):
        if rel in changed:
            continue
        for hf in scan_file(root, rel):
            if hf.in_title:
                added.append(hf)
    if added:
        print(f"check-ts-string-escapes: {len(added)} blocking escape finding(s) vs {base_sha[:12]}:")
        for f in added:
            print("  " + f.format())
        return 1
    note = f" ({carried} legacy non-title finding(s) carried from base)" if carried else ""
    print(f"check-ts-string-escapes: PASS ({len(changed)} changed manifest .ts file(s) checked vs {base_sha[:12]}{note})")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description="Check folio/**/*.ts string literals for unescaped LaTeX backslashes.")
    ap.add_argument("--root", type=pathlib.Path, default=ROOT, help="Repository root")
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--selftest", action="store_true", help="Run built-in unit tests")
    g.add_argument("--staged", action="store_true", help="Check staged/modified/untracked folio/**/*.ts files")
    g.add_argument("--base", metavar="REF", help="Diff-scoped gate against git REF (fails on new or title escapes)")
    g.add_argument("--all", action="store_true", help="Scan all folio/**/*.ts manifest files")
    g.add_argument("--count", action="store_true", help="Print TSV counts (ts-string-escapes:title and ts-string-escapes)")
    g.add_argument("--paths", nargs="+", metavar="FILE", help="Check explicit repo-relative paths")
    ap.add_argument("--strict", action="store_true", help="With --all, exit 1 on legacy non-title findings too")
    args = ap.parse_args()

    if args.selftest:
        return selftest()

    root = args.root.resolve()

    if args.base:
        return run_base_diff(root, args.base)

    if args.paths:
        targets = [p for p in args.paths if is_manifest_ts(p)]
        findings = [f for rel in targets for f in scan_file(root, rel)]
        for f in findings:
            print(f.format())
        return 1 if findings else 0

    if args.staged:
        targets = staged_manifest_files(root)
        findings = [f for rel in targets for f in scan_file(root, rel)]
        if not findings:
            return 0
        for f in findings:
            print("  " + f.format())
        return 1

    # --all or --count (default to --all when no mode flag given)
    targets = all_manifest_files(root)
    findings = [f for rel in targets for f in scan_file(root, rel)]
    title_findings = [f for f in findings if f.in_title]

    if args.count:
        print(f"ts-string-escapes:title\t{len(title_findings)}")
        print(f"ts-string-escapes\t{len(findings)}")
        return 0

    if title_findings:
        print(f"check-ts-string-escapes: FAIL — {len(title_findings)} CRITICAL title escape finding(s):")
        for f in title_findings:
            print("  " + f.format())
    non_title = [f for f in findings if not f.in_title]
    files_non_title = len({f.path for f in non_title})
    if non_title:
        print(
            f"check-ts-string-escapes: {len(non_title)} legacy non-title manifest string finding(s) across "
            f"{files_non_title} file(s) (ratcheted in scripts/lint-baseline.json under `ts-string-escapes`):"
        )
        for f in non_title[:25]:
            print("  " + f.format())
        if len(non_title) > 25:
            print(f"  ... and {len(non_title) - 25} more")
    else:
        print(f"check-ts-string-escapes: PASS — 0 findings across {len(targets)} manifest .ts files.")

    if title_findings or (args.strict and non_title):
        return 1
    if not title_findings:
        print(f"check-ts-string-escapes: PASS — 0 critical title escape findings across {len(targets)} manifest .ts files.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
