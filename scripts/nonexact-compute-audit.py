#!/usr/bin/env python3
"""Non-exact compute audit: every place compute produces a number by a non-exact method.

Owner, 2026-12-04 18:59Z: "strangle on non0exact is not just saddles, all comptue"
(widening the saddle-exactness strangler, scripts/saddle-exactness-audit.py).
Milestone qou-sdx0. The target is exact output: closed forms, algebraic numbers (a
Z-polynomial and a root selector), exact rationals / cyclotomic integers, or a
closed-form cut (a rational interval with a proved remainder). A floating-point value,
a root found by iteration, a grid search, numeric quadrature or a series truncated
without a closed-form remainder is NON-EXACT.

Clusters (each hit is one code token, comments and strings excluded):
  rootfind    findroot fsolve brentq newton bisect root_scalar nsolve polyroots np.roots ...
  fit         minimize argmax argmin curve_fit least_squares lstsq polyfit ...
              linprog milp, cvxpy `cp.Problem`, `clarabel.DefaultSolver` (float LP/SDP
              solves; bean qou-9l34, owner card 2026-12-11 "Also cvxpy/Clarabel")
  identify    pslq identify findpoly (a closed form guessed from digits)
  quadrature  quad quadgl quadts dblquad nsum odeint solve_ivp simpson trapz ...
  grid        linspace / logspace / meshgrid (scanning for a location)
  measured_inverse  a root find whose target is a measured value, marked
              `# measured-inverse: <reason>` on its line (never exact by nature)
  truncation  identifiers containing `trunc` (series cut at a fixed order)
  precision   mp.dps / mp.prec / getcontext().prec (a value only to N digits)
  literal     float literals with 4+ significant digits (a number typed in)
  float       Rust `f64`/`f32`, Lean `Float`

Scopes: python (computations/, qou-mass/, tools/, docs/audits/scripts/), rust
(crates/), lean (folio/**.lean, `Float` only: decimals in Lean are the saddle /
transcendental gates' business).

Usage:
    python3 scripts/nonexact-compute-audit.py                 # summary per scope + cluster
    python3 scripts/nonexact-compute-audit.py --top 30        # the 30 heaviest files
    python3 scripts/nonexact-compute-audit.py --clusters      # per directory x cluster
    python3 scripts/nonexact-compute-audit.py --check         # ratchet: exit 1 on a NEW
                                                              # file or a GROWN count
    python3 scripts/nonexact-compute-audit.py --rebaseline    # only after a DRAIN
    python3 scripts/nonexact-compute-audit.py --rebaseline --admit
                                                              # detector widened: owner
                                                              # card only (qou-9l34)

Baseline scripts/nonexact-compute-baseline.json (per file, per cluster) drains, never
grows. An empirical input (CODATA, AME) is a labelled literal and belongs in a named
input table, not inline; a probe that CHECKS an exact value numerically should say so
and may be listed with a reason in scripts/nonexact-compute-exclusions.json.
"""
from __future__ import annotations

import argparse
import io
import json
import re
import subprocess
import sys
import tokenize
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BASELINE = ROOT / "scripts" / "nonexact-compute-baseline.json"
EXCLUSIONS = ROOT / "scripts" / "nonexact-compute-exclusions.json"

NAMES = {
    "rootfind": {"findroot", "fsolve", "brentq", "brenth", "ridder", "newton", "bisect",
                 "bisection", "root_scalar", "nsolve", "polyroots", "fixed_point"},
    "fit": {"minimize", "minimize_scalar", "argmax", "argmin", "curve_fit", "least_squares",
            "leastsq", "lstsq", "polyfit", "differential_evolution", "basinhopping",
            "fmin", "nnls", "linprog", "milp"},
    "identify": {"pslq", "identify", "findpoly", "lindep", "integer_relation"},
    "quadrature": {"quad", "quadgl", "quadts", "quadosc", "dblquad", "tplquad", "nquad",
                   "nsum", "odeint", "odefun", "solve_ivp", "simpson", "simps", "trapz",
                   "trapezoid", "romberg", "fixed_quad", "richardson", "shanks"},
    "grid": {"linspace", "logspace", "meshgrid", "geomspace"},
}
PREC = re.compile(r"\b(mp|mpmath\.mp|mpmath)\.(dps|prec)\s*=|getcontext\(\)\.prec\s*=")
SCOPES = ("python", "rust", "lean")


def tracked(pattern: str) -> list[str]:
    r = subprocess.run(["git", "ls-files", pattern], cwd=ROOT, capture_output=True, text=True,
                       check=True)
    return r.stdout.split()


def files_for(scope: str) -> list[str]:
    if scope == "python":
        pre = ("computations/", "qou-mass/", "tools/", "docs/audits/scripts/")
        return [p for p in tracked("*.py") if p.startswith(pre)]
    if scope == "rust":
        return [p for p in tracked("*.rs") if p.startswith("crates/")]
    return [p for p in tracked("*.lean") if p.startswith("folio/") and "/.lake/" not in p]


def sig_digits(tok: str) -> int:
    m = tok.lower().replace("_", "").split("e")[0].lstrip("0").replace(".", "").lstrip("0")
    return len(m.rstrip("0")) if m else 0


def is_float(tok: str) -> bool:
    t = tok.lower().replace("_", "")
    return not t.startswith(("0x", "0o", "0b")) and ("." in t or "e" in t) and not t.endswith("j")


def scan_python(text: str) -> dict[str, int]:
    out: dict[str, int] = {}
    try:
        toks = list(tokenize.generate_tokens(io.StringIO(text).readline))
    except (tokenize.TokenError, IndentationError, SyntaxError):
        return out
    lines = text.split("\n")
    sig = [t for t in toks if t.type not in (tokenize.NL, tokenize.NEWLINE, tokenize.COMMENT,
                                             tokenize.INDENT, tokenize.DEDENT)]
    for i, tok in enumerate(sig):
        before = sig[i - 1].string if i else ""
        after = sig[i + 1].string if i + 1 < len(sig) else ""
        after2 = sig[i + 2].string if i + 2 < len(sig) else ""
        if (tok.type == tokenize.NAME and tok.string == "roots" and before == "."
                and i >= 2 and sig[i - 2].string == "np"):
            out["rootfind"] = out.get("rootfind", 0) + 1
        # A float LP/SDP solve built through cvxpy or Clarabel (bean qou-9l34):
        # `cp.Problem(...)` / `cvxpy.Problem(...)` / `clarabel.DefaultSolver(...)`.
        if (tok.type == tokenize.NAME and before == "." and i >= 2
                and ((tok.string == "Problem" and sig[i - 2].string in ("cp", "cvxpy"))
                     or (tok.string == "DefaultSolver" and sig[i - 2].string == "clarabel"))):
            out["fit"] = out.get("fit", 0) + 1
        if tok.type == tokenize.NAME:
            # Not numeric methods (bean qou-sdx8): the stdlib `bisect` module
            # (`import bisect`, `bisect.bisect_left`: sorted-list search) and SnapPy's
            # argument-free `M.identify()` (census lookup by exact isometry
            # signature, not an integer-relation guess).
            if tok.string == "bisect" and (after == "." or before in ("import", "from")):
                continue
            if tok.string == "identify" and before == "." and after == "(" and after2 == ")":
                continue
            for c, names in NAMES.items():
                if tok.string in names:
                    # A solve whose target is a MEASURED value (a diagnostic: "what
                    # parameter would reproduce experiment") can never be exact; it is
                    # counted in its own cluster, flagged by a `# measured-inverse:`
                    # comment on the line (qou-sdx8, owner card 2026-12-04).
                    if c == "rootfind" and "measured-inverse:" in lines[tok.start[0] - 1]:
                        continue  # counted once per marked line below
                    out[c] = out.get(c, 0) + 1
            if "trunc" in tok.string.lower():
                out["truncation"] = out.get("truncation", 0) + 1
        elif tok.type == tokenize.NUMBER and is_float(tok.string) and sig_digits(tok.string) >= 4:
            out["literal"] = out.get("literal", 0) + 1
    # One per marked line, whether it calls a root finder or solves in closed form
    # (e.g. a linear solve for a coefficient that makes a prediction equal a
    # measured value): the target is measured either way.
    mi = sum(1 for t in toks if t.type == tokenize.COMMENT and "measured-inverse:" in t.string)
    if mi:
        out["measured_inverse"] = out.get("measured_inverse", 0) + mi
    n = len(PREC.findall(text))
    if n:
        out["precision"] = n
    return out


RS_COMMENT = re.compile(r"//[^\n]*|/\*.*?\*/", re.S)
RS_STRING = re.compile(r'"(?:\\.|[^"\\])*"')
RS_FLOAT = re.compile(r"(?<![\w.])\d[\d_]*\.\d[\d_]*(?:[eE][+-]?\d+)?(?:_?f(?:32|64))?(?![\w.])")


def scan_rust(text: str) -> dict[str, int]:
    code = RS_STRING.sub('""', RS_COMMENT.sub("", text))
    out: dict[str, int] = {}
    n = len(re.findall(r"\bf(?:64|32)\b", code))
    if n:
        out["float"] = n
    lit = sum(1 for m in RS_FLOAT.finditer(code) if sig_digits(re.sub(r"_?f(32|64)$", "", m.group(0))) >= 4)
    if lit:
        out["literal"] = lit
    for c, names in NAMES.items():
        k = sum(len(re.findall(r"\b%s\b" % re.escape(nm), code)) for nm in names)
        if k:
            out[c] = k
    k = len(re.findall(r"\w*trunc\w*", code, re.I))
    if k:
        out["truncation"] = k
    return out


LEAN_COMMENT = re.compile(r"/-.*?-/|--[^\n]*", re.S)


def scan_lean(text: str) -> dict[str, int]:
    if "Float" not in text:
        return {}
    n = len(re.findall(r"\bFloat\b", LEAN_COMMENT.sub("", text)))
    return {"float": n} if n else {}


SCAN = {"python": scan_python, "rust": scan_rust, "lean": scan_lean}


def survey(scope: str, excl: dict) -> dict[str, dict[str, int]]:
    ex = excl.get(scope, {})
    res = {}
    for rel in files_for(scope):
        p = ROOT / rel
        if not p.exists():
            continue
        h = SCAN[scope](p.read_text(encoding="utf-8", errors="replace"))
        e = ex.get(rel, {})
        h = {c: n for c, n in h.items() if c not in e and "*" not in e}
        if h:
            res[rel] = h
    return res


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--scope", default=",".join(SCOPES))
    ap.add_argument("--top", type=int, default=0)
    ap.add_argument("--clusters", action="store_true")
    ap.add_argument("--json", action="store_true")
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--rebaseline", action="store_true")
    ap.add_argument("--admit", action="store_true",
                    help="with --rebaseline: also admit growth from a widened detector "
                         "(owner card only; PR body carries 'Strangler-admit: nonexact-compute')")
    a = ap.parse_args()
    excl = json.loads(EXCLUSIONS.read_text()) if EXCLUSIONS.exists() else {}
    res = {s: survey(s, excl) for s in a.scope.split(",")}
    if a.check or a.rebaseline:
        return ratchet(res, a.rebaseline, a.admit)
    if a.json:
        json.dump(res, sys.stdout, indent=1, ensure_ascii=False)
        print()
        return 0
    for s, files in res.items():
        tot: dict[str, int] = {}
        for h in files.values():
            for c, n in h.items():
                tot[c] = tot.get(c, 0) + n
        print(f"[{s}] non-exact compute: {len(files)} of {len(files_for(s))} files, "
              f"{sum(tot.values())} hits")
        for c, n in sorted(tot.items(), key=lambda x: -x[1]):
            nf = sum(1 for h in files.values() if c in h)
            print(f"    {c:11s} {n:6d} hits in {nf:5d} files")
        if a.clusters:
            by: dict[str, dict[str, int]] = {}
            for f, h in files.items():
                d = "/".join(f.split("/")[:2])
                for c, n in h.items():
                    by.setdefault(d, {})[c] = by.setdefault(d, {}).get(c, 0) + n
            for d, h in sorted(by.items(), key=lambda x: -sum(x[1].values())):
                print(f"  {sum(h.values()):6d}  {d:40s} " + " ".join(f"{c}={n}" for c, n in
                                                               sorted(h.items(), key=lambda x: -x[1])))
        if a.top:
            for f, h in sorted(files.items(), key=lambda x: -sum(x[1].values()))[:a.top]:
                print(f"  {sum(h.values()):6d}  {f}  {h}")
    return 0


def ratchet(res: dict, rebaseline: bool, admit: bool = False) -> int:
    base_all = json.loads(BASELINE.read_text()) if BASELINE.exists() else {}
    red = False
    for s, files in res.items():
        base = base_all.get(s, {})
        new, grew, drained = [], [], []
        for f, h in files.items():
            b = base.get(f)
            if b is None:
                new.append(f)
                continue
            for c, n in h.items():
                allowed = b.get(c, 0)
                if c == "measured_inverse":
                    # re-labelling a root find as a measured inverse is a move, not growth
                    allowed += max(0, b.get("rootfind", 0) - h.get("rootfind", 0))
                if n > allowed:
                    grew.append((f, c, b.get(c, 0), n))
        for f, b in base.items():
            for c, n in b.items():
                if files.get(f, {}).get(c, 0) < n:
                    drained.append((f, c, n, files.get(f, {}).get(c, 0)))
        if rebaseline:
            if s in base_all and (new or grew) and not admit:
                print(f"[{s}] refusing to rebaseline: the count would GROW ({len(new)} new, "
                      f"{len(grew)} grown).")
                red = True
                continue
            base_all[s] = {f: dict(sorted(h.items())) for f, h in sorted(files.items())}
            print(f"[{s}] baseline: {len(files)} files"
                  + (f" (ADMITTED {len(new)} new, {len(grew)} grown)" if new or grew else ""))
            continue
        if drained:
            print(f"[{s}] drained {len(drained)} (file, cluster) counts; --rebaseline to lock in")
        if new or grew:
            red = True
            print(f"[{s}] non-exact compute gate RED (milestone qou-sdx0). Produce the value in")
            print("  exact form (closed form, algebraic number, exact rational, closed-form cut),")
            print(f"  or list it with a reason in {EXCLUSIONS.relative_to(ROOT)}.")
            for f in new[:40]:
                print(f"  NEW   {f}  {files[f]}")
            for f, c, b, n in grew[:40]:
                print(f"  GREW  {f}  {c} {b} -> {n}")
        else:
            print(f"[{s}] non-exact compute gate green: {len(files)} files in baseline, 0 new, 0 grown")
    if rebaseline and not red:
        base_all["$comment"] = ("Ratchet baseline for scripts/nonexact-compute-audit.py --check "
                                "(milestone qou-sdx0): per scope, file -> cluster -> hits. Drains "
                                "only; never add a file here to make the gate pass.")
        BASELINE.write_text(json.dumps(dict(sorted(base_all.items())), indent=0,
                                       ensure_ascii=False) + "\n")
    return 1 if red else 0


if __name__ == "__main__":
    sys.exit(main())
