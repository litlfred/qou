#!/usr/bin/env python3
"""Is the binding residual c_λ = B_AME/E_gate a parameter-free function of partition shape?

Context (session 2026-06-30). The SU(4)-occupancy binding E_gate = E₀·ln(1/W_λ) gets the
magic/mid-mass SCALE right (⁴He 6%) where the production B_sym misses by ~2.1×. The entire
remaining error is one factor
    c_λ = B_AME / E_gate
which runs 0.24 → 0.94 (⁴He, the doubly-magic rectangular (3,3,3,3)) → 1.46. "Fixing" binding
= deriving c_λ. The Δ_λ gate forbids FITTING c_λ; this probe instead TESTS whether c_λ is a
parameter-free function of partition-shape invariants — formalize-first hypothesis screening,
NOT a fit. A clean no-tuned-constant relationship would be a lead; its absence confirms the full
keystone W_λ match is required.

Shape invariants of the SU(4) ground partition λ (all parameter-free, dimensionless where noted):
  • imbalance   I_rect = 1 − n/(m·λ_max)   (0 ⟺ rectangular/magic; the ⁴He anchor)
  • contentVar  Σ_c c(c)² / n²             (the keystone Identity-I object, normalised)
  • aspect      λ_max / m                   (row length / row count)
  • nDistinct   #distinct row lengths / m   (shape complexity)

Key control: ³H and ³He share the SAME SU(4) partition (3,2,2,2) but have DIFFERENT c_λ
(0.534 vs 0.486). So if c_λ depended on λ alone, they'd be equal — they are not. The probe
surfaces this split explicitly: it is the signature of a charge/Coulomb (Z-dependent) component
that no shape invariant of λ can carry. Reported, not fitted.
"""
from __future__ import annotations

from fractions import Fraction
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(HERE))

import _path_bridge as _bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
import mass_binding_dashboard as mbd  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402


def _frac_to_mpf(x: Fraction) -> mp.mpf:
    return mp.mpf(x.numerator) / mp.mpf(x.denominator)


def shape_invariants(lam):
    """Parameter-free shape invariants of partition λ (tuple of row lengths)."""
    rows = [r for r in lam if r > 0]
    n = sum(rows)
    m = len(rows)
    lam_max = max(rows)
    I_rect = Fraction(1) - Fraction(n, m * lam_max)
    # content c(i,j) = j − i over cells (0-indexed)
    content_sq = sum((j - i) ** 2 for i, r in enumerate(rows) for j in range(r))
    contentVar = Fraction(content_sq, n * n)
    aspect = Fraction(lam_max, m)
    nDistinct = Fraction(len(set(rows)), m)
    return {
        "n": n, "m": m,
        "I_rect": _frac_to_mpf(I_rect),
        "contentVar": _frac_to_mpf(contentVar),
        "aspect": _frac_to_mpf(aspect),
        "nDistinct": _frac_to_mpf(nDistinct),
        "content_sq": content_sq,
    }


def _pearson(xs, ys):
    nn = len(xs)
    mx = mp.fsum(xs) / nn
    my = mp.fsum(ys) / nn
    sxy = mp.fsum((x - mx) * (y - my) for x, y in zip(xs, ys))
    sxx = mp.fsum((x - mx) ** 2 for x in xs)
    syy = mp.fsum((y - my) ** 2 for y in ys)
    if sxx <= 0 or syy <= 0:
        return None
    return sxy / mp.sqrt(sxx * syy)


def run():
    set_compute_dps()
    me, q0, E0 = mbd._constants()
    ame = mbd._ame_table()
    Lbond = mbd._bond_type_L()
    nucleon_msym = mbd._nucleon_msym(E0)
    rows = []
    # Use the dashboard's own low-group isotope list so NUCLEAR_SPINS (keyed on those
    # names) resolves — wrong names default spin to 0, impossible for odd-quark nuclei.
    for (nm, Z, N) in mbd.GROUPS["low"]:
        r = mbd._row(nm, Z, N, E0, me, Lbond, nucleon_msym, ame, max_strands=0)
        lam = r["su4_partition"]
        if lam is None or not r["B_AME"] or not r["E_gate"]:
            continue
        inv = shape_invariants(lam)
        c_lam = r["B_AME"] / r["E_gate"]
        rows.append({
            "iso": nm, "Z": Z, "N": N, "A": Z + N, "lambda": list(lam),
            "B_AME": r["B_AME"], "W_lam": r["W_lam"], "E_gate": r["E_gate"], "c_lam": c_lam,
            **inv,
        })
    return {"q0": q0, "E0": E0, "rows": rows}


INVARIANTS = ["I_rect", "contentVar", "aspect", "nDistinct"]


def report(res):
    rows = res["rows"]
    print("# Is c_λ a parameter-free function of partition shape?")
    print(f"E₀ = {mp.nstr(res['E0'], 6)} MeV   q₀ = {mp.nstr(res['q0'], 8)}\n")
    print("| iso | A | λ (SU(4)) | B_AME | E_gate | c_λ | I_rect | contentVar | aspect | nDistinct |")
    print("|---|--:|---|--:|--:|--:|--:|--:|--:|--:|")
    for r in rows:
        lam = ",".join(map(str, r["lambda"]))
        print(f"| {r['iso']} | {r['A']} | ({lam}) | {mp.nstr(r['B_AME'], 5)} | {mp.nstr(r['E_gate'], 5)} "
              f"| {mp.nstr(r['c_lam'], 4)} | {mp.nstr(r['I_rect'], 4)} | {mp.nstr(r['contentVar'], 4)} "
              f"| {mp.nstr(r['aspect'], 4)} | {mp.nstr(r['nDistinct'], 4)} |")

    print("\n## c_λ vs each shape invariant (Pearson r over the 6 isotopes)\n")
    print("| invariant | Pearson r |")
    print("|---|--:|")
    cs = [r["c_lam"] for r in rows]
    corr = {}
    for inv in INVARIANTS:
        xs = [r[inv] for r in rows]
        rr = _pearson(xs, cs)
        corr[inv] = rr
        print(f"| {inv} | {(mp.nstr(rr, 4) if rr is not None else '—')} |")

    # The 3H/3He control: same λ, different c_λ
    th = next((r for r in rows if r["iso"] == "3H"), None)
    he = next((r for r in rows if r["iso"] == "3He"), None)
    print("\n## Control — ³H vs ³He (mirror nuclei, SAME SU(4) partition)\n")
    if th and he:
        print(f"- ³H  λ=({','.join(map(str,th['lambda']))}) Z=1  c_λ={mp.nstr(th['c_lam'], 4)}")
        print(f"- ³He λ=({','.join(map(str,he['lambda']))}) Z=2  c_λ={mp.nstr(he['c_lam'], 4)}")
        print(f"- Δc_λ = {mp.nstr(abs(th['c_lam']-he['c_lam']), 4)} with IDENTICAL λ ⇒ c_λ is NOT a")
        print(f"  function of the SU(4) partition alone: a charge/Coulomb (Z-dependent) component")
        print(f"  is present that no shape invariant of λ can carry.")

    print("\n## Verdict\n")
    best = max(corr.items(), key=lambda kv: abs(kv[1]) if kv[1] is not None else mp.mpf(0))
    print(f"- Strongest single-invariant correlation: {best[0]} (r={mp.nstr(best[1], 4)}) — but the SU(4)")
    print(f"  partition always has m=4 rows, so aspect = λ_max/4 ≈ SIZE: this largely re-encodes")
    print(f"  the known A-trend, not a new shape law. The size-normalised contentVar (r≈−0.75, the")
    print(f"  keystone Identity-I object) is the more shape-specific (weaker) signal.")
    print(f"- ⁴He (rectangular (3,3,3,3), I_rect=0) anchors c_λ≈0.94≈1 — consistent with the")
    print(f"  magic/rectangular = saturated reading.")
    print(f"- The ³H/³He split proves c_λ ≠ f(λ) alone: a Z-dependent (Coulomb) term is needed")
    print(f"  beyond any partition-shape function. So a clean parameter-free c_λ=f(shape) does")
    print(f"  NOT close the binding by itself — the full keystone W_λ match + a charge term is")
    print(f"  required. This SCREENS the hypothesis (no fit); it does not fit c_λ.")
    return corr


def main(argv=None):
    set_compute_dps()
    res = run()
    corr = report(res)
    w = WitnessBuilder("clambda-shape-invariant-probe", engine="python")
    w.set_description(
        "Screens whether the binding residual c_lambda = B_AME/E_gate (E_gate = E0*ln(1/W_lambda)) "
        "is a parameter-free function of SU(4)-partition shape invariants (I_rect, contentVar, "
        "aspect, nDistinct) over 2H/3H/3He/4He/6Li/7Li. Formalize-first hypothesis screening, NOT a "
        "fit. Key control: 3H and 3He share the SAME partition (3,2,2,2) but differ in c_lambda "
        "(0.534 vs 0.486) -> c_lambda is NOT a function of lambda alone; a charge/Coulomb (Z) term "
        "is present. 4He (rectangular, I_rect=0) anchors c_lambda~1. Conclusion: a clean shape-only "
        "c_lambda does not close binding; the full keystone W_lambda match + a charge term is needed."
    )
    w.add_data("q0", fmt(res["q0"]))
    w.add_data("E0_MeV", fmt(res["E0"]))
    rows_out = [
        {
            "iso": r["iso"], "Z": r["Z"], "N": r["N"], "A": r["A"], "lambda": r["lambda"],
            "B_AME": fmt(r["B_AME"]), "W_lam": fmt(r["W_lam"]), "E_gate": fmt(r["E_gate"]),
            "c_lam": fmt(r["c_lam"]), "n": r["n"], "m": r["m"],
            "I_rect": fmt(r["I_rect"]), "contentVar": fmt(r["contentVar"]),
            "aspect": fmt(r["aspect"]), "nDistinct": fmt(r["nDistinct"]),
            "content_sq": r["content_sq"],
        }
        for r in res["rows"]
    ]
    w.add_data("rows", rows_out)
    w.add_data("pearson_c_lambda_vs_invariant", {
        k: (fmt(v) if v is not None else None) for k, v in corr.items()
    })
    th = next((r for r in res["rows"] if r["iso"] == "3H"), None)
    he = next((r for r in res["rows"] if r["iso"] == "3He"), None)
    if th and he:
        w.add_data("mirror_split_3H_3He_c_lambda", fmt(abs(th["c_lam"] - he["c_lam"])))
    he4 = next((r for r in res["rows"] if r["iso"] == "4He"), None)
    w.add_assertion(
        "he4_rectangular_anchor_c_lambda_near_one",
        computed=he4["c_lam"] if he4 else mp.mpf(0),
        expected=mp.mpf(1), tolerance=mp.mpf("0.10"),
        source="At the doubly-magic, RECTANGULAR SU(4) partition (3,3,3,3) (I_rect=0), "
               "c_lambda = B_AME/E_gate ~ 0.94 ~ 1 — the magic/rectangular = saturated anchor "
               "the shape hypothesis predicts.",
    )
    out = w.save()
    print(f"\nwitness → {out.name}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
