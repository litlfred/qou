#!/usr/bin/env python3
"""Base-ring audit: a shrink-only post-merge QA check on Lean (AGENTS.md §7c,
owner 2026-11-27, bean qou-8318).

On the algebraic side of the corpus, a Lean statement should use the weakest
typeclass that admits it. A field or division-ring binder, or a `field_simp`
call, marks a place where the statement may be
restatable over a commutative ring, usually with `q : Rˣ` for an invertible
parameter or by clearing denominators. This script counts those markers per
file and holds the counts to a baseline that only shrinks.

Scope. The paper's Lean tree minus:
  * `QOU/Transcendental/` (the analytic boundary, where fields are expected);
  * every module listed in `docs/audits/transcendental-boundary-baseline.json`
    (still analytic, on its way behind the boundary).
Comments, docstrings and string literals are stripped before matching.

Modes
  (default)  print totals by class and the largest files
  --write    write the baseline from the current tree (first run only:
             refuses to overwrite an existing baseline)
  --shrink   lower baseline counts to the current ones; never raises a count,
             except to admit a module that has left the transcendental baseline
             (newly in scope, not newly written)
  --check    exit 1 if any (file, class) count is above the baseline (NEW or
             GREW), or if a count dropped and the baseline was not shrunk (STALE)
  --triage   group the NEW/GREW findings by top directory and route: files
             that type ℝ/ℂ (or bind RCLike) go to the transcendental-boundary
             thread, the rest are restated over a ring here
  --selftest run the scanner on built-in fixtures (comments, strings, char
             literals, nested comments) and exit 1 on any miscount

Post-merge QA, not a pre-merge gate (owner ruling 2026-11-27: the KG JSON-LD
check is the only red gate before a merge). Run it on `main` after a merge (skill
`post-merge-rebuild`). A failure becomes a bean and a follow-up PR.

Never raise a baseline count by hand to get past --check. Restate the new
statement over a ring instead.
"""
import json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "folio/quantum-observable-universe/lean"
BOUNDARY = "QOU/Transcendental/"
TRANS_BASELINE = ROOT / "docs/audits/transcendental-boundary-baseline.json"
BASELINE = ROOT / "docs/audits/base-ring-baseline.json"
# Reviewed field-bound exceptions: files whose statement genuinely needs a field
# (e.g. a semisimple quotient at a root of unity). Each entry carries its counts
# and a one-line mathematical reason. Hand-added only, one PR per batch, never to
# get past --check for a file that could be restated. Shrink-only, like the baseline.
EXCEPTIONS = ROOT / "docs/audits/base-ring-exceptions.json"
SCHEMA = "base-ring-audit/v1"

CLASSES = {
    "field-class": r"\[\s*(?:Field|DivisionRing|LinearOrderedField|IsROrC|RCLike)\s",
    "field-tactic": r"\bfield_simp\b",
}
# Not counted, on purpose: `⁻¹` (braid generators σᵢ⁻¹ are group inverses, and
# Rˣ inverses are the very restatement this check pushes toward) and `ℚ`
# (concrete rational data is legitimate). Both would make every new braid or
# data file trip the check.
RX = {k: re.compile(v) for k, v in CLASSES.items()}


def strip_comments(src: str) -> str:
    out, i, depth, n = [], 0, 0, len(src)
    while i < n:
        if src.startswith("/-", i):
            depth += 1; i += 2; continue
        if depth and src.startswith("-/", i):
            depth -= 1; i += 2; continue
        if depth:
            i += 1; continue
        if src.startswith("--", i):
            j = src.find("\n", i); i = n if j < 0 else j; continue
        # Lean char literals '"' and '\"' must not open or close a string.
        if src.startswith("'\"'", i) or src.startswith("'\\\"'", i):
            out.append("' '"); i += 3 if src[i + 1] == '"' else 4; continue
        if src[i] == '"':
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == "\\" else 1
            out.append('""'); i = j + 1; continue
        out.append(src[i]); i += 1
    return "".join(out)


ANALYTIC_TYPE_RE = re.compile(r"ℝ|ℂ|\bReal\b|\bComplex\b|\[\s*(?:RCLike|IsROrC)\s")


def count(code: str) -> dict:
    c = {k: len(rx.findall(code)) for k, rx in RX.items()}
    return {k: v for k, v in c.items() if v}


SELFTEST = [
    # (source, expected counts)
    ("variable {K : Type*} [Field K]\nexample : True := by field_simp", {"field-class": 1, "field-tactic": 1}),
    ("-- [Field K] field_simp\n/- [Field K] /- nested -/ field_simp -/\nexample := 1", {}),
    ('def s := "[Field K] field_simp"\nexample := 1', {}),
    ("def c := '\"'\nvariable [Field K]\ndef d := \"x\"", {"field-class": 1}),
    ("def c := '\\\"'\nvariable [DivisionRing K] [LinearOrderedField L]", {"field-class": 2}),
    ("theorem field_simp_free : True := trivial\nvariable [CommRing R] [IsField R]", {}),
    ("variable [ Field K ]  -- spaced binder\n", {"field-class": 1}),
]


def selftest() -> int:
    bad = 0
    for src, want in SELFTEST:
        got = count(strip_comments(src))
        if got != want:
            bad += 1
            print(f"FAIL {src!r}: got {got}, want {want}")
    eff = with_exceptions({"a.lean": {"field-class": 1}},
                          {"a.lean": {"field-class": 3, "reason": "x" * 20},
                           "b.lean": {"field-tactic": 2, "reason": "x" * 20}})
    want = {"a.lean": {"field-class": 3}, "b.lean": {"field-tactic": 2}}
    if eff != want:
        bad += 1; print(f"FAIL with_exceptions: {eff}")
    if bad_exceptions({"c.lean": {"field-class": 1, "reason": "short"}}) != ["c.lean"]:
        bad += 1; print("FAIL bad_exceptions")
    print(f"selftest: {len(SELFTEST) + 2 - bad}/{len(SELFTEST) + 2} passed")
    return 1 if bad else 0


def analytic_modules():
    if not TRANS_BASELINE.exists():
        return set()
    return set(json.loads(TRANS_BASELINE.read_text())["modules"])


def scan():
    skip = analytic_modules()
    hits = {}
    for p in sorted(LEAN.rglob("*.lean")):
        rel = p.relative_to(LEAN).as_posix()
        if rel.startswith(".lake/") or rel.startswith(BOUNDARY) or rel in skip:
            continue
        code = strip_comments(p.read_text(encoding="utf-8", errors="replace"))
        c = count(code)
        if c:
            hits[rel] = c
    return hits


def load_full():
    return json.loads(BASELINE.read_text())


def load_exceptions():
    if not EXCEPTIONS.exists():
        return {}
    return json.loads(EXCEPTIONS.read_text()).get("files", {})


def bad_exceptions(exc):
    """Entries without a real reason, or with no counted class."""
    return sorted(f for f, e in exc.items()
                  if len(str(e.get("reason", "")).strip()) < 20
                  or not any(e.get(k, 0) for k in CLASSES))


def with_exceptions(base, exc):
    eff = {f: dict(c) for f, c in base.items()}
    for f, e in exc.items():
        cur = eff.setdefault(f, {})
        for k in CLASSES:
            if e.get(k, 0) > cur.get(k, 0):
                cur[k] = e[k]
    return eff


def shrink_exceptions(hits, exc):
    out = {}
    for f, e in exc.items():
        h = hits.get(f, {})
        m = {k: min(e.get(k, 0), h.get(k, 0)) for k in CLASSES}
        m = {k: v for k, v in m.items() if v}
        if m:
            out[f] = {**m, **{k: v for k, v in e.items() if k not in CLASSES}}
    full = json.loads(EXCEPTIONS.read_text())
    full["files"] = out
    EXCEPTIONS.write_text(json.dumps(full, indent=1, ensure_ascii=False, sort_keys=True) + "\n")
    return out


def load():
    return load_full()["files"]


def save(files, excluded):
    BASELINE.write_text(json.dumps({"schema": SCHEMA, "boundary": BOUNDARY,
                                    "classes": CLASSES,
                                    "excluded_analytic": sorted(excluded),
                                    "files": files},
                                   indent=1, ensure_ascii=False, sort_keys=True) + "\n")


def compare(hits, base):
    grew, stale = [], []
    for f in sorted(set(hits) | set(base)):
        h, b = hits.get(f, {}), base.get(f, {})
        for k in CLASSES:
            if h.get(k, 0) > b.get(k, 0):
                grew.append((f, k, b.get(k, 0), h.get(k, 0)))
            elif h.get(k, 0) < b.get(k, 0):
                stale.append((f, k, b.get(k, 0), h.get(k, 0)))
    return grew, stale


def totals(d):
    return {k: sum(v.get(k, 0) for v in d.values()) for k in CLASSES}


def triage(hits, base):
    grew, _ = compare(hits, base)
    files = sorted({f for f, *_ in grew})
    groups = {}
    for f in files:
        code = strip_comments((LEAN / f).read_text(encoding="utf-8", errors="replace"))
        route = "boundary" if ANALYTIC_TYPE_RE.search(code) else "ring"
        top = "/".join(f.split("/")[:2]) if f.startswith("QOU/") else f.split("/")[0]
        g = groups.setdefault(top, {"ring": 0, "boundary": 0, "markers": 0})
        g[route] += 1
        g["markers"] += sum(hits.get(f, {}).values()) - sum(base.get(f, {}).values())
    print(f"{'directory':40s} {'ring':>5s} {'bound':>5s} {'markers':>7s}")
    for top, g in sorted(groups.items(), key=lambda x: -(x[1]["ring"] + x[1]["boundary"])):
        print(f"{top:40s} {g['ring']:5d} {g['boundary']:5d} {g['markers']:7d}")
    print(f"total: {sum(g['ring'] for g in groups.values())} to restate over a ring, "
          f"{sum(g['boundary'] for g in groups.values())} typed ℝ/ℂ (route to the boundary thread)")
    return 0


def main():
    if "--selftest" in sys.argv:
        return selftest()
    hits = scan()
    if "--triage" in sys.argv:
        return triage(hits, with_exceptions(load(), load_exceptions()))
    if "--write" in sys.argv:
        if BASELINE.exists():
            print(f"refusing: {BASELINE.relative_to(ROOT)} exists; use --shrink")
            return 2
        save(hits, analytic_modules())
        print(f"wrote {len(hits)} files to {BASELINE.relative_to(ROOT)}")
        return 0
    if "--shrink" in sys.argv:
        full = load_full()
        base = full["files"]
        # A module that has left the transcendental baseline since this baseline was
        # written is newly in scope, not newly written: admit it at its current
        # counts. Anything else above the baseline stays a GREW finding.
        was_excluded = set(full.get("excluded_analytic", []))
        admitted = sorted(f for f in hits if f in was_excluded and f not in base)
        for f in admitted:
            base[f] = hits[f]
            print(f"ADMIT {f}  {hits[f]}  (left the transcendental baseline)")
        new = {}
        for f, b in base.items():
            h = hits.get(f, {})
            m = {k: min(b.get(k, 0), h.get(k, 0)) for k in CLASSES}
            m = {k: v for k, v in m.items() if v}
            if m:
                new[f] = m
        save(new, analytic_modules())
        print(f"shrunk baseline: {len(base)} -> {len(new)} files; totals {totals(new)}")
        exc = load_exceptions()
        if exc:
            exc2 = shrink_exceptions(hits, exc)
            print(f"shrunk exceptions: {len(exc)} -> {len(exc2)} files")
            exc = exc2
        grew, _ = compare(hits, with_exceptions(new, exc))
        for f, k, b, h in grew:
            print(f"GREW {f} {k}: {b} -> {h}  (not absorbed; restate over a ring)")
        return 1 if grew else 0
    if "--check" in sys.argv:
        base = load()
        exc = load_exceptions()
        for f in bad_exceptions(exc):
            print(f"BAD-EXCEPTION {f}  (needs counts and a one-line mathematical reason)")
        grew, stale = compare(hits, with_exceptions(base, exc))
        for f, k, b, h in grew:
            tag = "NEW " if f not in base else "GREW"
            print(f"{tag} {f}  {k}: {b} -> {h}")
        for f, k, b, h in stale:
            print(f"STALE {f}  {k}: {b} -> {h}  (run --shrink)")
        print(f"algebraic side: {len(hits)} files (baseline {len(base)}, "
              f"field-bound exceptions {len(exc)}); "
              f"totals {totals(hits)}; grew {len(grew)}, stale {len(stale)}")
        return 1 if (grew or stale or bad_exceptions(exc)) else 0
    t = totals(hits)
    print(f"algebraic-side files with field markers: {len(hits)}")
    for k, v in t.items():
        print(f"  {k}: {v} in {sum(1 for x in hits.values() if k in x)} files")
    for f, c in sorted(hits.items(), key=lambda x: -sum(x[1].values()))[:15]:
        print(f"  {sum(c.values()):5d} {f}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
