#!/usr/bin/env python3
"""Coev routing audit: a drain-only ratchet for the single non-constructive axiom.

Owner rulings (docs/coordination/owner-rulings.md):
  2026-11-27  one non-constructive axiom, Lawvere `coev = 0` (locatedness), the
              `Coev` hypothesis class of QOU/Core/LawvereCut.lean; residual
              analytic results migrate onto it strangler-style (epic qou-dk7p).
  2026-11-30  "push coev": no theorem takes `[Coev E]`. A result is routed by
              (a) an explicit rate, so locatedness is a theorem (`Cut.Located`),
              (b) a finite-resolution statement (`Cut.WithinResolution ε`), or
              (c) `[Coev E]` kept only as the hypothesis of a named conjecture.

This script counts the declarations inside QOU/Transcendental/ whose
non-constructive content does not route through one of (a)-(c):

  classical-choice   Classical.choose / choice / some / epsilon /
                     indefiniteDescription, Exists.choose, `open Classical`
  limit-existence    a value obtained as a limit or supremum whose existence is
                     not witnessed by a rate: limUnder, lim, tsum / ∑',
                     sSup / iSup / sInf / iInf, exists_isLUB,
                     cauchySeq_tendsto_of_complete, CauchySeq.tendsto_limUnder

A declaration counts as routed when its own text names the cut layer
(`Coev`, `Located`, `LocatedAt`, `WithinResolution`, `AdicCut`, `CutEvaluation`).
Comments, docstrings and strings are stripped before matching.

Separately, every `[Coev …]` binder anywhere in the package must sit on a named
conjecture (a declaration whose name contains `conjecture`/`Conjecture`, or a
`def … : Prop`); any other binder is a COEV-USE finding (ruling 2026-11-30).
That count has no baseline: it must stay zero.

Modes
  (default)    print counts by class and by directory
  --check      exit 1 on a NEW unrouted declaration, on a GONE baseline entry
               (shrink the baseline), or on any non-conjecture `[Coev]` binder
  --shrink     drop GONE entries from the baseline (never adds anything)
  --admit-moved MODULE
               admit the entries of one module that this branch moved INTO the
               boundary from outside (a `git diff -M origin/main` rename from a
               path outside QOU/Transcendental/). This is the only way the
               baseline gains entries: the transcendental-boundary strangler
               moves analytic modules in, and they arrive with their debt.
  --selftest   run the detector on built-in fixtures
  --write      write the baseline from scratch. Only for the first measurement:
               never use it to absorb growth.

The baseline only shrinks. Never add an entry by hand to pass --check: route the
result through a rate, a resolution, or a named Coev conjecture instead.
"""
import json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "folio/quantum-observable-universe/lean"
BOUNDARY = "QOU/Transcendental/"
BASELINE = ROOT / "docs/audits/coev-routing-baseline.json"

CLASSES = {
    "classical-choice": r"\bClassical\.(choose|choice|some|epsilon|indefiniteDescription|arbitrary)\b"
        r"|\bExists\.choose\b|\bopen\b[^\n]*\bClassical\b",
    "limit-existence": r"\blimUnder\b|(?<![\w.])lim(?![\w'])|\btsum\b|∑'"
        r"|(?<![\w.])(sSup|iSup|sInf|iInf|⨆|⨅)(?![\w'])|\bexists_isLUB\b|\bReal\.(sSup|iSup|sInf|iInf)\b"
        r"|\bcauchySeq_tendsto_of_complete\b|\bCauchySeq\.tendsto_limUnder\b",
}
RX = {k: re.compile(v) for k, v in CLASSES.items()}
ROUTED = re.compile(r"\b(Coev|Located|LocatedAt|WithinResolution|AdicCut|CutEvaluation)\b")
COEV_BINDER = re.compile(r"\[\s*(?:[\w.]+\.)?Coev\b")
DECL = re.compile(
    r"^(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial|unsafe|nonrec|scoped|local)\s+)*"
    r"(theorem|lemma|def|abbrev|instance|structure|class|inductive|opaque|example)\b\s*([^\s:(\[{]*)",
    re.M)
OPEN_LINE = re.compile(r"^\s*open\b[^\n]*\bClassical\b", re.M)


def strip_comments(src: str) -> str:
    out, i, depth, n = [], 0, 0, len(src)
    while i < n:
        if src.startswith("/-", i):
            depth += 1; i += 2; continue
        if depth and src.startswith("-/", i):
            depth -= 1; i += 2; continue
        if depth:
            # keep newlines so line-anchored patterns stay anchored
            if src[i] == "\n": out.append("\n")
            i += 1; continue
        if src.startswith("--", i):
            j = src.find("\n", i); i = n if j < 0 else j; continue
        if src[i] == '"':
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == "\\" else 1
            out.append('""'); i = j + 1; continue
        out.append(src[i]); i += 1
    return "".join(out)


def declarations(code: str):
    """Yield (kind, name, text) for each top-level declaration."""
    ms = list(DECL.finditer(code))
    for k, m in enumerate(ms):
        end = ms[k + 1].start() if k + 1 < len(ms) else len(code)
        yield m.group(1), (m.group(2) or f"<anon@{code.count(chr(10), 0, m.start()) + 1}>"), code[m.start():end]


def is_named_conjecture(kind: str, name: str, text: str) -> bool:
    if "onjecture" in name:
        return True
    if kind in ("def", "abbrev"):
        head = text.split(":=", 1)[0]
        return bool(re.search(r":\s*Prop\s*$", head.strip()))
    return False


def scan_source(code: str, inside: bool):
    """Return ({decl: [classes]}, [coev-use decl names]) for one stripped source."""
    file_classical = bool(OPEN_LINE.search(code))
    unrouted, coev_use = {}, []
    for kind, name, text in declarations(code):
        if COEV_BINDER.search(text) and not is_named_conjecture(kind, name, text):
            coev_use.append(name)
        if not inside:
            continue
        cls = {c for c, rx in RX.items() if rx.search(text)}
        if file_classical and kind in ("theorem", "lemma", "def", "abbrev", "instance"):
            cls.add("classical-choice")
        if cls and not ROUTED.search(text):
            unrouted[name] = sorted(cls)
    return unrouted, coev_use


def scan():
    unrouted, coev_use = {}, []
    for p in sorted(LEAN.rglob("*.lean")):
        rel = p.relative_to(LEAN).as_posix()
        if rel.startswith(".lake/"):
            continue
        code = strip_comments(p.read_text(encoding="utf-8", errors="replace"))
        inside = rel.startswith(BOUNDARY)
        u, c = scan_source(code, inside)
        if u:
            unrouted[rel[len(BOUNDARY):]] = u
        coev_use += [f"{rel}::{n}" for n in c]
    return unrouted, coev_use


def flat(mods):
    return {f"{m}::{d}": cls for m, ds in mods.items() for d, cls in ds.items()}


def admit_moved(module, unrouted):
    import subprocess
    mod = module.split(BOUNDARY, 1)[-1]
    target = f"folio/quantum-observable-universe/lean/{BOUNDARY}{mod}"
    out = subprocess.run(["git", "diff", "-M", "--name-status", "origin/main", "--", target],
                         cwd=ROOT, capture_output=True, text=True).stdout.split()
    renamed_in = len(out) == 3 and out[0].startswith("R") and BOUNDARY not in out[1]
    if not renamed_in:
        print(f"refused: {target} is not renamed into the boundary from outside on this branch "
              f"(git diff -M origin/main: {' '.join(out) or 'no change'})")
        return 1
    data = json.loads(BASELINE.read_text())
    if mod in data["declarations"]:
        print(f"refused: {mod} is already in the baseline")
        return 1
    ds = unrouted.get(mod, {})
    if ds:
        data["declarations"][mod] = ds
        BASELINE.write_text(json.dumps(data, indent=1, ensure_ascii=False, sort_keys=True) + "\n")
    print(f"admitted {len(ds)} declarations of {mod} (moved in from {out[1]})")
    return 0


def selftest():
    cases = [
        ("theorem a : x = Classical.choose h := rfl", True, {"a": ["classical-choice"]}, []),
        ("theorem a (s : Set ℝ) : sSup s ≤ 1 := sorry", True, {"a": ["limit-existence"]}, []),
        ("theorem a : (∑' n, f n) = 1 := sorry", True, {"a": ["limit-existence"]}, []),
        ("theorem a : lim f = 0 := sorry", True, {"a": ["limit-existence"]}, []),
        ("theorem a (h : c.WithinResolution ε) : sSup s ≤ 1 := sorry", True, {}, []),
        ("theorem a : (E.cut r).Located := by exact limUnder_spec", True, {}, []),
        ("-- Classical.choose in a comment\ntheorem a : True := trivial", True, {}, []),
        ("/- tsum in a docstring -/\ntheorem a : True := trivial", True, {}, []),
        ("theorem a : x = Classical.choose h := rfl", False, {}, []),
        ("open Classical\ntheorem a : True := trivial\ndef b : ℕ := 0", True,
         {"a": ["classical-choice"], "b": ["classical-choice"]}, []),
        ("theorem a [Coev E] : (E.cut r).Located := Coev.located r", False, {}, ["a"]),
        ("def volumeConjecture [Coev E] : Prop := True", False, {}, []),
        ("def someStatement [Coev E] (r : R) : Prop :=\n  (E.cut r).Located", False, {}, []),
        ("theorem limitIsLimit : liminf f = 0 := sorry", True, {}, []),
        ("theorem a : isLUB s := sorry\ntheorem b : x ∈ iSupSet := sorry", True, {}, []),
    ]
    bad = 0
    for k, (src, inside, want_u, want_c) in enumerate(cases):
        u, c = scan_source(strip_comments(src), inside)
        if u != want_u or c != want_c:
            bad += 1
            print(f"FAIL case {k}: {src!r}\n  got   {u} {c}\n  want  {want_u} {want_c}")
    print(f"selftest: {len(cases) - bad}/{len(cases)} pass")
    return 1 if bad else 0


def main():
    if "--selftest" in sys.argv:
        return selftest()
    unrouted, coev_use = scan()
    hits = flat(unrouted)
    if "--write" in sys.argv:
        BASELINE.parent.mkdir(parents=True, exist_ok=True)
        BASELINE.write_text(json.dumps({"schema": "coev-routing/v1", "boundary": BOUNDARY,
                                        "declarations": unrouted}, indent=1,
                                       ensure_ascii=False, sort_keys=True) + "\n")
        print(f"wrote {len(hits)} declarations in {len(unrouted)} modules to {BASELINE.relative_to(ROOT)}")
        return 0
    if "--admit-moved" in sys.argv:
        return admit_moved(sys.argv[sys.argv.index("--admit-moved") + 1], unrouted)
    if "--check" in sys.argv or "--shrink" in sys.argv:
        base_mods = json.loads(BASELINE.read_text())["declarations"]
        base = flat(base_mods)
        new = sorted(set(hits) - set(base))
        gone = sorted(set(base) - set(hits))
        if "--shrink" in sys.argv:
            kept = {m: {d: c for d, c in ds.items() if f"{m}::{d}" in hits} for m, ds in base_mods.items()}
            kept = {m: ds for m, ds in kept.items() if ds}
            BASELINE.write_text(json.dumps({"schema": "coev-routing/v1", "boundary": BOUNDARY,
                                            "declarations": kept}, indent=1,
                                           ensure_ascii=False, sort_keys=True) + "\n")
            print(f"shrank baseline by {len(gone)} to {len(base) - len(gone)}; {len(new)} NEW not absorbed")
            return 1 if new else 0
        for f in new: print(f"NEW       {f}  {hits[f]}")
        for f in gone: print(f"GONE      {f}  (run --shrink: it is routed or removed)")
        for f in coev_use: print(f"COEV-USE  {f}  ([Coev] outside a named conjecture, ruling 2026-11-30)")
        print(f"unrouted non-constructive declarations in {BOUNDARY}: {len(hits)} (baseline {len(base)}), "
              f"new {len(new)}, gone {len(gone)}; [Coev] binders outside a named conjecture: {len(coev_use)}")
        return 1 if (new or gone or coev_use) else 0
    by_cls = {k: sum(1 for v in hits.values() if k in v) for k in CLASSES}
    print(f"unrouted non-constructive declarations in {BOUNDARY}: {len(hits)} in {len(unrouted)} modules")
    for k, v in by_cls.items(): print(f"  {k}: {v}")
    print(f"[Coev] binders outside a named conjecture: {len(coev_use)}")
    for f in coev_use: print(f"  {f}")
    dirs = {}
    for m, ds in unrouted.items():
        d = m.rsplit("/", 1)[0] if "/" in m else "."
        dirs[d] = dirs.get(d, 0) + len(ds)
    for d, c in sorted(dirs.items(), key=lambda x: -x[1])[:15]: print(f"  {c:5d} {d}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
