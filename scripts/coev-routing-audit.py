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

This script counts the transcendental QUANTITIES defined inside
QOU/Transcendental/ (a `def` / `abbrev` / `instance` whose body is
non-constructive) that no cut statement routes through (a)-(c):

  classical-choice   Classical.choose / choice / some / epsilon /
                     indefiniteDescription, Exists.choose, or a def under
                     `open Classical`
  limit-existence    a value obtained as a limit or supremum: limUnder, lim,
                     tsum / ∑', sSup / iSup / sInf / iInf / ⨆ / ⨅, exists_isLUB,
                     cauchySeq_tendsto_of_complete, CauchySeq.tendsto_limUnder

A quantity is ROUTED when a declaration names it together with the cut layer
(`Located`, `LocatedAt`, `WithinResolution`, `AdicCut`, `CutEvaluation`,
`ConvergesTo`, `seqCut`, `Coev`), in its own module or in a module that imports that module directly:
a located cut from an explicit tail bound, a finite-resolution statement, or a
named [Coev] conjecture about it. A statement through `Cut.ofPoint` routes
nothing (the point cut of any real is located with no rate). Example drain:
QOU/Transcendental/Core/InvSquareSeriesLocatedCut.lean (`Cl_2`, `LiTwo`, `catalanG` by the rate 2/(n+1)). Theorems are not counted one by one: a tsum
identity or a tail bound is about a quantity, and it is routed when the
quantity is. Comments, docstrings and strings are stripped before matching.

Separately, every `[Coev …]` binder anywhere in the package must sit on a named
conjecture (a declaration whose name contains `conjecture`/`Conjecture`, or a
`def … : Prop`); any other binder is a COEV-USE finding (ruling 2026-11-30).
That count has no baseline: it must stay zero.

Modes
  (default)    print counts by class and by directory
  --check      exit 1 on a NEW unrouted quantity, on a GONE baseline entry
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
quantity through a rate, a resolution, or a named Coev conjecture instead.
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
ROUTED = re.compile(r"\b(Coev|Located|LocatedAt|WithinResolution|AdicCut|CutEvaluation|ConvergesTo|seqCut)\b")
# `Cut.ofPoint x` is located for any `x` with no rate: naming it routes nothing.
TRIVIAL = re.compile(r"\bofPoint\w*")
COEV_BINDER = re.compile(r"\[\s*(?:[\w.]+\.)?Coev\b")
DECL = re.compile(
    r"^(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial|unsafe|nonrec|scoped|local)\s+)*"
    r"(theorem|lemma|def|abbrev|instance|structure|class|inductive|opaque|example)\b\s*([^\s:(\[{]*)",
    re.M)
# `open Classical` opens it for the rest of the file; `open Classical in` opens it for the next
# declaration only (Lean scopes `open … in` to one command), so it flags only that declaration.
OPEN_FILE = re.compile(r"^\s*open\b[^\n]*\bClassical\b(?![^\n]*\bin\s*$)", re.M)
OPEN_IN = re.compile(r"^\s*open\b[^\n]*\bClassical\b[^\n]*\bin\s*$", re.M)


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


QUANTITY_KINDS = ("def", "abbrev", "instance")
IMPORT_RX = re.compile(r"^import\s+([\w.]+)", re.M)


def short(name):
    return name.rsplit(".", 1)[-1]


def scan_source(code: str, inside: bool):
    """One stripped source -> (candidates {name: [classes]}, cut-statement texts,
    coev-use names). A candidate whose own text names the cut layer is routed."""
    file_classical = bool(OPEN_FILE.search(code))
    cand, cut_texts, coev_use = {}, [], []
    first = DECL.search(code)
    before = code[:first.start()] if first else ""  # text between the previous declaration and this one
    for kind, name, text in declarations(code):
        scoped = bool(OPEN_IN.search(before))
        before = text
        if COEV_BINDER.search(text) and not is_named_conjecture(kind, name, text):
            coev_use.append(name)
        if ROUTED.search(text) and not TRIVIAL.search(text):
            cut_texts.append(text)
        if not inside or kind not in QUANTITY_KINDS:
            continue
        # a trailing `open Classical in` scopes the NEXT declaration, not this one
        own = OPEN_IN.sub("", text)
        cls = {c for c, rx in RX.items() if rx.search(own)}
        if file_classical or scoped:
            cls.add("classical-choice")
        if cls and not ROUTED.search(text):
            cand[name] = sorted(cls)
    return cand, cut_texts, coev_use


def route(cand, cut_texts):
    """Drop the candidates some cut statement names."""
    out = {}
    for name, cls in cand.items():
        tok = re.compile(r"(?<![\w.'])(?:[\w.]*\.)?" + re.escape(short(name)) + r"(?![\w'])")
        if not any(tok.search(t) for t in cut_texts):
            out[name] = cls
    return out


def scan():
    mods, cands, cuts, imps, coev_use = {}, {}, {}, {}, []
    for p in sorted(LEAN.rglob("*.lean")):
        rel = p.relative_to(LEAN).as_posix()
        if rel.startswith(".lake/"):
            continue
        raw = p.read_text(encoding="utf-8", errors="replace")
        code = strip_comments(raw)
        mod = rel[:-5].replace("/", ".")
        mods[mod] = rel
        imps[mod] = IMPORT_RX.findall(code)
        c, t, u = scan_source(code, rel.startswith(BOUNDARY))
        cands[mod], cuts[mod] = c, t
        coev_use += [f"{rel}::{n}" for n in u]
    importers = {}
    for m, ims in imps.items():
        for i in ims:
            importers.setdefault(i, []).append(m)
    unrouted = {}
    for mod, c in cands.items():
        if not c:
            continue
        texts = cuts[mod] + [t for m in importers.get(mod, []) for t in cuts[m]]
        u = route(c, texts)
        if u:
            unrouted[mods[mod][len(BOUNDARY):]] = u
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
    if mod in data["quantities"]:
        print(f"refused: {mod} is already in the baseline")
        return 1
    ds = unrouted.get(mod, {})
    if ds:
        data["quantities"][mod] = ds
        BASELINE.write_text(json.dumps(data, indent=1, ensure_ascii=False, sort_keys=True) + "\n")
    print(f"admitted {len(ds)} quantities of {mod} (moved in from {out[1]})")
    return 0


def selftest():
    def run(src, inside=True):
        c, t, u = scan_source(strip_comments(src), inside)
        return route(c, t), u
    cases = [
        ("def g : ℝ := Classical.choose h", True, {"g": ["classical-choice"]}, []),
        ("noncomputable def G : ℝ := ∑' k, t k", True, {"G": ["limit-existence"]}, []),
        ("def m (s : Set ℝ) : ℝ := sSup s", True, {"m": ["limit-existence"]}, []),
        ("def L (f : ℕ → ℝ) : ℝ := lim f", True, {"L": ["limit-existence"]}, []),
        ("theorem a : x = Classical.choose h := rfl", True, {}, []),
        ("def g : ℝ := Classical.choose h", False, {}, []),
        ("noncomputable def G : ℝ := ∑' k, t k\n"
         "theorem G_located : (Cut.ofTail G).Located := sorry", True, {}, []),
        ("noncomputable def G : ℝ := ∑' k, t k\n"
         "theorem Gx_located : (Cut.ofTail Gx).Located := sorry", True, {"G": ["limit-existence"]}, []),
        ("noncomputable def G : ℝ := ∑' k, t k\n"
         "theorem G_located : (Cut.ofPoint G).Located := ofPoint_located G", True,
         {"G": ["limit-existence"]}, []),
        ("noncomputable def G : ℝ := ∑' k, t k\n"
         "theorem G_conv : ConvergesTo (partial) G := convergesTo_of_rate h", True, {}, []),
        ("-- Classical.choose in a comment\ndef a : ℕ := 0", True, {}, []),
        ("/- tsum in a docstring -/\ndef a : ℕ := 0", True, {}, []),
        ("open Classical\ntheorem a : True := trivial\ndef b : ℕ := 0", True,
         {"b": ["classical-choice"]}, []),
        ("def a : ℕ := 0\nopen Classical in\ndef b : ℕ := 0\ndef c : ℕ := 0", True,
         {"b": ["classical-choice"]}, []),
        ("open Classical in\ndef b : ℕ := 0\ndef c : ℕ := 0", True,
         {"b": ["classical-choice"]}, []),
        ("open scoped Classical in\ndef b : ℕ := 0\nopen Classical Real\ndef c : ℕ := 0", True,
         {"b": ["classical-choice"], "c": ["classical-choice"]}, []),
        ("theorem a [Coev E] : (E.cut r).Located := Coev.located r", False, {}, ["a"]),
        ("def volumeConjecture [Coev E] : Prop := True", False, {}, []),
        ("def someStatement [Coev E] (r : R) : Prop :=\n  (E.cut r).Located", False, {}, []),
        ("def l : ℝ := liminf f", True, {}, []),
        ("def a : Prop := isLUB s\ndef b : Prop := x ∈ iSupSet", True, {}, []),
    ]
    bad = 0
    for k, (src, inside, want_u, want_c) in enumerate(cases):
        u, c = run(src, inside)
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
                                        "quantities": unrouted}, indent=1,
                                       ensure_ascii=False, sort_keys=True) + "\n")
        print(f"wrote {len(hits)} quantities in {len(unrouted)} modules to {BASELINE.relative_to(ROOT)}")
        return 0
    if "--admit-moved" in sys.argv:
        return admit_moved(sys.argv[sys.argv.index("--admit-moved") + 1], unrouted)
    if "--check" in sys.argv or "--shrink" in sys.argv:
        base_mods = json.loads(BASELINE.read_text())["quantities"]
        base = flat(base_mods)
        new = sorted(set(hits) - set(base))
        gone = sorted(set(base) - set(hits))
        if "--shrink" in sys.argv:
            kept = {m: {d: c for d, c in ds.items() if f"{m}::{d}" in hits} for m, ds in base_mods.items()}
            kept = {m: ds for m, ds in kept.items() if ds}
            BASELINE.write_text(json.dumps({"schema": "coev-routing/v1", "boundary": BOUNDARY,
                                            "quantities": kept}, indent=1,
                                           ensure_ascii=False, sort_keys=True) + "\n")
            print(f"shrank baseline by {len(gone)} to {len(base) - len(gone)}; {len(new)} NEW not absorbed")
            return 1 if new else 0
        for f in new: print(f"NEW       {f}  {hits[f]}")
        for f in gone: print(f"GONE      {f}  (run --shrink: it is routed or removed)")
        for f in coev_use: print(f"COEV-USE  {f}  ([Coev] outside a named conjecture, ruling 2026-11-30)")
        print(f"unrouted transcendental quantities in {BOUNDARY}: {len(hits)} (baseline {len(base)}), "
              f"new {len(new)}, gone {len(gone)}; [Coev] binders outside a named conjecture: {len(coev_use)}")
        return 1 if (new or gone or coev_use) else 0
    by_cls = {k: sum(1 for v in hits.values() if k in v) for k in CLASSES}
    print(f"unrouted transcendental quantities in {BOUNDARY}: {len(hits)} in {len(unrouted)} modules")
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
