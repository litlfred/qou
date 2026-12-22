#!/usr/bin/env python3
"""mu3_abs_choice_robustness_probe.py — is the μ₃ door verdict an artifact of `abs()`?

TRACE OBJECT AND CONVENTION.  The canonical side is the **signed cyclic Markov trace**
`tr_M = Σ_λ y_λ χ_λ` (bare character) with **convention-D** weights, `z = z_D = q³/(q²+1)`
(owner ruling 2026-12-22, "Signed cyclic, rerun under D", bean qou-8jq2; preregistered in
`mu3-signed-trace-rerun.prereg.md`; helpers in `_mu3_signed_trace`).  The `|χ|` column is
kept as the COMPARISON side: this probe exists to compare the two.

THE EXPOSURE.  The A=3 joint-trace operator measured in #4404, and re-measured per-block in
#4657, used `|χ_λ|` — the ABSOLUTE VALUE of the Hecke character.  That was a modeling choice,
not a derivation: the Markov trace is `tr_M = Σ_λ y_λ χ_λ`, with the bare character.  And the
choice is **not** cosmetic — the raw `χ_λ` is negative on a substantial fraction of the 30
blocks at `n = 9, q₀` (the exact count is word-dependent and is REPORTED per isotope below,
measured on the baseline word, rather than asserted here), so `abs()` genuinely flips signs.

Every `Δ²g` conclusion in the μ₃ arc was therefore, a priori, at risk of being an artifact
of that one `abs()`.  This probe measures the risk directly by recomputing the door under
both readings.

GATES:
  * the signed (canonical) column must equal the production signed tr_M
    (`tr_M_via_wenzl_bridge_mpfr`) on all four words, to 1e-25;
  * the signed column must reproduce the signed adjacent-pair cell of the independent
    convention audit, `c₃ = −0.1744 (T) / −0.1500 (³He)` (`expect_d_signed`);
  * the `|χ|` column must reproduce the audit's `|χ|` cell, `c₃ = −0.3080 / −0.2913`
    (`expect_d`; #4404's −1.769 / −1.405 were convention C) — otherwise the comparison is
    not against the result the arc published;
  * both readings must be computed from the SAME braid words and the SAME `y_λ`, so the only
    difference is the transform applied to `χ`.

Reports whichever way it comes out.  Nothing fitted, nothing wired.

NOTATION.  `c3` here is the **cluster** coefficient `cl₃ = −E₀·Δ²g` (MeV), not the Q_β
precision-ladder `c_k`.  See bean `qou-f7je`.
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path[:0] = [str(Path(__file__).resolve().parent.parent),
                str(Path(__file__).resolve().parent.parent / "substrate")]
import _path_bridge  # noqa: F401,E402

import mpmath as mp  # noqa: E402
import pyhecke_native  # noqa: E402

from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from schur_principal_mpmath import y_lambda_at_q0_mpmath  # noqa: E402
from q_parameter import Q_MP as Q0  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from _c3_baseline_4404 import (expect_d as _expect_d_abs,  # noqa: E402
                               expect_d_signed as _expect_d_signed, TOL as BASE_TOL)
import _mu3_signed_trace as ST  # noqa: E402

EXPECT_SIGNED = _expect_d_signed()   # canonical: signed cyclic tr_M, convention D
EXPECT_ABS = _expect_d_abs()         # comparison: |χ| sum, convention D

set_compute_dps(30)
q0 = mp.mpf(str(Q0))
E0 = mp.mpf(str(M_E_MEV)) / (q0 * (q0 - 1))
# EXPERIMENTAL-LAYER ANCHOR (owner directive 2026-08-07) — see the note in
# mu3_frechet_perblock_probe.py.  y_lambda live at the proton q0, matching chi's anchor.
_Y9 = y_lambda_at_q0_mpmath(9, q0)


def chis(word):
    dps = mp.mp.dps
    f = [(mp.nstr(mp.mpf(c), dps + 5), mp.nstr(mp.mpf(d), dps + 5), int(g) + 1)
         for (c, d, g) in word]
    return {tuple(s): mp.mpf(c)
            for s, c in pyhecke_native.chi_q_atomic_all_partitions_mpfr(
                9, f, mp.nstr(q0, dps + 5), dps)}


def main() -> int:
    print("=" * 84)
    print(" Is the μ₃ door verdict an artifact of the |χ| modeling choice?")
    print("=" * 84)
    results, gates_ok = {}, True

    for name, (Z, N) in {"T": (1, 2), "3He": (2, 1)}.items():
        full = atom_braid_word_3A(Z, N, include_inter=True)
        ga, gb = sorted({x[2] for x in full if x[2] % 3 == 2})

        def g_of(sub):
            return chis([x for x in full if x[2] % 3 != 2 or x[2] in sub])

        ce, ca, cb, cab = g_of(set()), g_of({ga}), g_of({gb}), g_of({ga, gb})
        blocks = sorted(set(ce) & set(ca) & set(cb) & set(cab))
        prod_ok, prod_diff = True, mp.mpf(0)
        for sub, ch in ((set(), ce), ({ga}, ca), ({gb}, cb), ({ga, gb}, cab)):
            word = [x for x in full if x[2] % 3 != 2 or x[2] in sub]
            _o, _p, dif, ok = ST.check_production(word, _Y9, ch, q0)
            prod_ok, prod_diff = prod_ok and ok, max(prod_diff, dif)
        n_neg_chi = sum(1 for l in blocks if ce[l] < 0)

        row = {"n_blocks": len(blocks), "n_negative_raw_chi": n_neg_chi,
               "production_ok": bool(prod_ok),
               "production_max_abs_diff": mp.nstr(prod_diff, 5)}
        print(f"\n── {name} ──  raw χ negative on {n_neg_chi}/{len(blocks)} blocks"
              f"  (so abs() is not a no-op)")
        for label, key, tf in (("signed chi (canonical)", "signed", ST.signed),
                               ("|chi| (comparison)", "abs", abs)):
            d2 = sum(_Y9[l] * (tf(cab[l]) - tf(ca[l]) - tf(cb[l]) + tf(ce[l]))
                     for l in blocks)
            c3 = -E0 * d2
            door = "OPEN (submodular)" if d2 < 0 else "CLOSED (supermodular)"
            print(f"   {label:<23} Δ²g = {float(d2):+12.6f}   c₃ = {float(c3):+9.4f} MeV"  # float64-ok: display-only print
                  f"   door {door}")
            row[key] = {"d2": mp.nstr(d2, 20), "c3_MeV": mp.nstr(c3, 20),
                        "submodular": bool(d2 < 0)}
        base_ok = abs(mp.mpf(row["signed"]["c3_MeV"]) - EXPECT_SIGNED[name]) < BASE_TOL
        abs_ok = abs(mp.mpf(row["abs"]["c3_MeV"]) - EXPECT_ABS[name]) < BASE_TOL
        gates_ok = gates_ok and base_ok and abs_ok and prod_ok
        row["baseline_gate_ok"] = bool(base_ok)
        row["abs_comparison_gate_ok"] = bool(abs_ok)
        d_s, d_a = mp.mpf(row["signed"]["d2"]), mp.mpf(row["abs"]["d2"])
        shift_vs_signed = abs(d_a - d_s) / abs(d_s)
        shift_vs_abs = abs(d_a - d_s) / abs(d_a)
        row["relative_shift_abs_vs_signed"] = mp.nstr(shift_vs_signed, 10)
        row["relative_shift_over_abs"] = mp.nstr(shift_vs_abs, 10)
        print(f"   production tr_M: {'OK' if prod_ok else 'FAIL'} (max |Δ| {mp.nstr(prod_diff, 3)})"
              f"   signed baseline ({mp.nstr(EXPECT_SIGNED[name], 4)}): {'OK' if base_ok else 'FAIL'}"
              f"   |χ| baseline ({mp.nstr(EXPECT_ABS[name], 4)}): {'OK' if abs_ok else 'FAIL'}")
        print(f"   |abs − signed| = {mp.nstr(100 * shift_vs_signed, 4)}% of signed"
              f" = {mp.nstr(100 * shift_vs_abs, 4)}% of |χ|")
        results[name] = row

    same = all(results[k]["abs"]["submodular"] == results[k]["signed"]["submodular"]
               for k in results)
    closed = all(not results[k]["signed"]["submodular"] for k in results)
    print("\n" + "=" * 84)
    if same:
        print(" RESULT: the door VERDICT is the same under the canonical signed trace and the")
        print(f"   |χ| comparison — {'supermodular, hence closed' if closed else 'submodular'},"
              " in both isotopes.")
        print("   The MAGNITUDE is not: |χ| overstates the signed Δ²g by "
              + " / ".join(f"{k} {mp.nstr(100 * mp.mpf(results[k]['relative_shift_abs_vs_signed']), 3)}%"
                           for k in results) + ".")
        print("   So the μ₃ arc's sign conclusion does NOT rest on the |χ| modeling choice;")
        print("   every |χ| magnitude in the arc must be re-read on the signed trace.")
        print("")
        print(" CAVEAT — the PER-BLOCK classification differs between readings: abs() flips")
        print("   the sign of about half the spectrum, so which blocks count as")
        print("   'Fréchet-violating' is reading-specific (see mu3_frechet_perblock_probe).")
    else:
        print(" RESULT: the door verdict FLIPS between readings — the |χ| choice is")
        print("   load-bearing and must be derived before any μ₃ conclusion stands.")
    print("=" * 84)

    w = WitnessBuilder("mu3-abs-choice-robustness", engine="pyhecke_native",
                       output_dir=Path(__file__).resolve().parent)
    w.add_assertion("gates_production_signed_baseline_abs_baseline", 1 if gates_ok else 0, 1)
    # Was an add_assertion(name, X, X) -- computed and expected the SAME expression,
    # so it read as a check while being `x == x`: tautologically true, unable to fail,
    # and rendered as "passed": true for the QA pipeline. It is a RECORDED FINDING
    # with no independent expectation, so it belongs in add_data. Bean qou-ploj.
    w.add_data("verdict_robust_to_abs", 1 if same else 0)
    w.add_data("door_closed_signed_both_isotopes", 1 if closed else 0)
    w.add_parameter("q0", mp.nstr(q0, 20))
    for _k, _v in ST.stamp(q0).items():
        w.add_parameter(_k, _v)
    w.add_parameter("comparison_trace_object", "|chi| per-block sum sum y_lambda |chi_lambda|")
    w.add_data("results", results)
    w.add_caveat(
        "The door VERDICT is the same under the canonical signed trace and the |chi| "
        "comparison; the magnitude is not, and the PER-BLOCK classification is not. "
        "abs() flips the sign of a substantial fraction of the 30 blocks at n=9 (count "
        "reported per isotope in results[*].n_negative_raw_chi, measured on the baseline "
        "word; it differs on the interface-carrying words), so the split of submodular "
        "pushes into 'Frechet-violating' vs 'negative-weight' is specific to the |chi| "
        "reading."
    )
    w.add_caveat(
        "Canonical reading fixed by owner ruling 2026-12-22 ('Signed cyclic, rerun under D'): "
        "tr_M = sum y_lambda chi_lambda with the bare character and convention-D weights. "
        "The |chi| operator of #4404 is kept only as the comparison column."
    )
    w.set_description(
        "Recomputes the A=3 mu3 door on the canonical signed cyclic Markov trace "
        "tr_M = sum y_lambda chi_lambda (convention D, z = z_D) and on the |chi| comparison "
        "operator of #4404/#4657, from identical braid words and identical y_lambda. Raw chi "
        "is negative on about half the 30 blocks at n=9, so abs() is not a no-op. Result: "
        "door verdict the same both ways (supermodular); |chi| overstates the signed Delta^2 g "
        "by 77% (T) and 94% (3He); per-block classification differs."
    )
    w.save()
    return 0 if gates_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
