#!/usr/bin/env python3
"""
Schur–Weyl / q-Plancherel structural refinement of the λ-coloured WRT handoff (#2603).

#2603 ("λ-coloured WRT colour-resolution") computed the 4 false-theta colour
components Ψ̃₃₀^(a), a∈{1,11,19,29}, of the bare Σ(2,3,5) invariant at 1/q₀, and
stated the obstruction:

    "WRT colour components: 4  vs  partitions λ⊢5: 7  vs  physical blocks: 3
     → 4 ≠ 7 and 4 ≠ 3 ⇒ no naive bijection; impossible by counting."

This probe SHARPENS that statement using two facts already in the corpus:

  (A) W_λ is the q-PLANCHEREL measure W_λ = d_q(λ)²/[5]_q!  (Plancherel
      target-clarification doc 2026-06-16). It is conjugation-symmetric,
      W_λ = W_{λ'} (d_q(λ)=d_q(λ') because the hook-length multiset is
      transpose-invariant). Hence on λ⊢5 it takes only **4 DISTINCT values**.
      ⇒ the right count comparison is 4 WRT components ↔ 4 distinct W_λ values:
        a count MATCH, not the "4≠7 / 4≠3" mismatch #2603 stated.

  (B) The #2364 Schur–Weyl row-bound: (ℂ^d)^⊗5 hosts H₅(q)-block λ iff rows(λ)≤d.
      SU(2)/spinor ℂ² (Temperley–Lieb / sl₂) hosts ONLY {(5),(4,1),(3,2)} and
      ANNIHILATES every ≥3-row block — including the electron (3,1,1), which is
      exactly where the Plancherel W_λ PEAKS (0.29467). So a fundamental-SU(2)
      Schur–Weyl map provably cannot reproduce the peak of W_λ.

DISCIPLINE (STRICT): no fit. We do NOT assert WRT_a = W_λ. We (1) recompute W_λ
from the q-hook formula and cross-check it against the canonical table; (2) verify
the conjugation symmetry → 4 distinct values; (3) report the HONEST normalized
residual of the ordered 4↔4 identification (it is NOT zero → no forced identity);
(4) state the #2364 obstruction. The deliverable is a structural sharpening of the
open object, not a closure.

Precision (bean qou-bake, 2026-12-19): the four WRT colour components are now
COMPUTED here, by `psi_component` from `keystone_wrt_color_schurweyl_probe.py`
at 1/q_0, instead of being typed in from the #2603 witness. That witness had no
producer that wrote it and was retired to fsh-guts on 2026-12-15 (qou-q0dr).
With its input live, this probe moves to the canonical proton pin like its
siblings (it was frozen at the CODATA-2018 muon value only because its inputs
were transcribed at that pin). All arithmetic is mpmath at the compute
precision; the witness is written by `WitnessBuilder`, so it carries
scriptFile, scriptHash and q0Anchor.
"""
import sys
from pathlib import Path

from mpmath import mp, mpf

_ROOT = Path(__file__).resolve().parents[3]
for _p in (_ROOT / "computations", _ROOT / "computations" / "substrate", Path(__file__).resolve().parent):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))
from _precision import fmt as _fmt, set_compute_dps  # noqa: E402

set_compute_dps()
from q_parameter import Q_50_DIGIT_STR as _Q0S  # noqa: E402  (proton pin, read not typed)
from witness_base import WitnessBuilder  # noqa: E402
from keystone_wrt_color_schurweyl_probe import RESIDUES, psi_component  # noqa: E402

Q0 = mpf(_Q0S)

# Canonical W_lambda at q_0, 5 significant figures, from the Plancherel
# target-clarification doc (2026-06-16). A cross-check only (tolerance 5e-5);
# no value below is derived from it.
CANON_W = {
    (5,): mpf("0.00762"), (4, 1): mpf("0.12862"), (3, 2): mpf("0.20754"),
    (3, 1, 1): mpf("0.29467"), (2, 2, 1): mpf("0.20754"),
    (2, 1, 1, 1): mpf("0.12862"), (1, 1, 1, 1, 1): mpf("0.00762"),
}

PARTITIONS_5 = [(5,), (4, 1), (3, 2), (3, 1, 1), (2, 2, 1), (2, 1, 1, 1), (1, 1, 1, 1, 1)]


def q_int(k, q):
    """Balanced q-integer [k]_q = (q^k - q^-k)/(q - q^-1)."""
    return (q ** k - q ** (-k)) / (q - q ** (-1))


def q_factorial(n, q):
    p = mpf(1)
    for k in range(1, n + 1):
        p *= q_int(k, q)
    return p


def conjugate(lam):
    if not lam:
        return ()
    m = lam[0]
    return tuple(sum(1 for part in lam if part >= j) for j in range(1, m + 1))


def hook_lengths(lam):
    lam_t = conjugate(lam)
    hooks = []
    for i, row in enumerate(lam):          # i = row index (0-based)
        for j in range(row):               # j = col index (0-based)
            arm = row - (j + 1)
            leg = lam_t[j] - (i + 1)
            hooks.append(arm + leg + 1)
    return hooks


def q_dim(lam, q):
    """q-hook-length quantum dimension d_q(λ) = [n]_q! / ∏_cells [h(c)]_q."""
    n = sum(lam)
    denom = mpf(1)
    for h in hook_lengths(lam):
        denom *= q_int(h, q)
    return q_factorial(n, q) / denom


def main():
    q = Q0
    n = 5
    tight = mpf(10) ** (-(mp.dps - 10))  # equality at working precision
    # The four false-theta colour components of the bare Sigma(2,3,5) invariant
    # at 1/q_0, computed (not transcribed): see the module docstring.
    WRT = {a: psi_component(a, 1 / q) for a in RESIDUES}
    fact = q_factorial(n, q)
    print(f"q_0 = {q}   [5]_q! = {fact:.6f}   (balanced q-integers)\n")

    print("q-Plancherel measure  W_λ = d_q(λ)²/[5]_q!  (cross-check vs canonical table):")
    W = {}
    max_err = mpf(0)
    for lam in PARTITIONS_5:
        d = q_dim(lam, q)
        w = d * d / fact
        W[lam] = w
        err = abs(w - CANON_W[lam])
        max_err = max(max_err, err)
        print(f"  λ={str(lam):<16} d_q={d:8.5f}  W_λ={w:.6f}  (canon {CANON_W[lam]:.5f}, |Δ|={err:.2e})")
    print(f"  → max |Δ vs canonical table| = {max_err:.2e}  "
          f"({'CROSS-CHECK OK' if max_err < 5e-5 else 'MISMATCH — convention wrong'})")
    plancherel_total = mp.fsum(W.values())
    print(f"  Σ_λ W_λ = {plancherel_total:.6f}  (sub-normalized Plancherel total Z; mass-defect 1−Z = {1-plancherel_total:.5f})\n")

    print("Conjugation symmetry  W_λ = W_{λ'}  (Plancherel hallmark) ⇒ distinct-value collapse:")
    sym_ok = all(abs(W[lam] - W[conjugate(lam)]) < tight for lam in PARTITIONS_5)
    pairs = [((5,), (1, 1, 1, 1, 1)), ((4, 1), (2, 1, 1, 1)), ((3, 2), (2, 2, 1))]
    for a, b in pairs:
        print(f"  W_{a} = {W[a]:.6f} = W_{b} = {W[b]:.6f}   ({'✓' if abs(W[a]-W[b]) < tight else '✗'})")
    print(f"  (3,1,1) self-conjugate: W = {W[(3,1,1)]:.6f}  (PEAK)")
    distinct = []
    for w in sorted(W.values(), reverse=True):
        if not distinct or abs(distinct[-1] - w) > tight:
            distinct.append(w)
    print(f"  → conjugation symmetry holds: {sym_ok};  distinct W_λ values: {len(distinct)} = {[f'{d:.5f}' for d in distinct]}\n")

    print("The count comparison, corrected:")
    print(f"  #2603 stated:  4 WRT components  vs  7 partitions  vs  3 physical blocks  → 4≠7, 4≠3.")
    print(f"  Plancherel symmetry collapses 7 blocks → {len(distinct)} distinct values.")
    print(f"  ⇒ right comparison: 4 WRT components ↔ {len(distinct)} distinct W_λ values  "
          f"= {'COUNT MATCH' if len(distinct)==len(WRT) else 'still mismatch'} (NOT counting-forbidden).\n")

    print("HONEST numerical test of the ordered 4↔4 identification (NO fit):")
    wrt_sorted = sorted(WRT.values(), reverse=True)
    wrt_sum = mp.fsum(wrt_sorted)
    print(f"  WRT sum = {wrt_sum:.6f}  (= bare Ψ(1/q_0))")
    wrt_norm = [v / wrt_sum for v in wrt_sorted]
    dist_sum = mp.fsum(distinct)
    w_norm = [v / dist_sum for v in distinct]
    print(f"  rank | WRT_norm  | Wλ_norm   | abs Δ    | rel Δ")
    residuals = []
    for r, (a, b) in enumerate(zip(wrt_norm, w_norm), 1):
        rel = (a - b) / b
        residuals.append(rel)
        print(f"   {r}   | {a:.5f}   | {b:.5f}   | {a-b:+.5f} | {rel:+.1%}")
    max_rel = max(abs(x) for x in residuals)
    print(f"  → max |rel Δ| = {max_rel:.1%}  ⇒ "
          f"{'SHAPE-SIMILAR but NO parameter-free identity (forcing = numerology)' if max_rel > 1e-3 else 'EXACT MATCH'}\n")

    print("The #2364 Schur–Weyl row-bound obstruction (corpus-grounded):")
    print("  (ℂ^d)^⊗5 hosts H₅(q)-block λ iff rows(λ) ≤ d.")
    print("  SU(2)/spinor ℂ²  → hosts {(5),(4,1),(3,2)} only; ANNIHILATES (3,1,1),(2,2,1),(2,1,1,1),(1⁵).")
    print(f"  But W_λ PEAKS on (3,1,1) [W={W[(3,1,1)]:.5f}], a 3-row block ⇒ a fundamental-SU(2)")
    print("  Schur–Weyl map CANNOT reproduce the peak. Reaching it needs ≥3-dim (colour) data.")

    witness = {
        "description": "Schur-Weyl / q-Plancherel structural refinement of the lambda-coloured WRT "
                       "handoff (#2603). Shows (A) W_lambda is the conjugation-symmetric q-Plancherel "
                       "measure with only 4 distinct values on lambda|-5, so the right count comparison "
                       "is 4 WRT components <-> 4 distinct W_lambda (a MATCH, refining #2603's '4!=7,4!=3'); "
                       "(B) the ordered 4<->4 identification is NOT a numerical identity (no fit); "
                       "(C) the #2364 SU(2) Schur-Weyl row-bound annihilates the (3,1,1) peak block. No fit; nothing wired.",
        "computation": "docs/audits/scripts/keystone_wrt_schurweyl_plancherel_4count_probe.py",
        "convention": "balanced q-integers [k]=(q^k-q^-k)/(q-q^-1); W_lambda=d_q(lambda)^2/[5]_q!",
        "W_lambda": {str(lam): _fmt(W[lam]) for lam in PARTITIONS_5},
        "W_lambda_cross_check_max_abs_err_vs_canonical": _fmt(max_err),
        "plancherel_total_Z": _fmt(plancherel_total),
        "conjugation_symmetry_holds": sym_ok,
        "distinct_W_lambda_values": [_fmt(v) for v in distinct],
        "n_distinct_W_lambda": len(distinct),
        "wrt_colour_components": {str(a): _fmt(v) for a, v in WRT.items()},
        "n_wrt_components": len(WRT),
        "count_match_4_to_4": len(distinct) == len(WRT),
        "ordered_identification_normalized": {
            "wrt_norm": [_fmt(v) for v in wrt_norm], "W_norm": [_fmt(v) for v in w_norm],
            "rel_residuals": [_fmt(v) for v in residuals],
            "max_abs_rel_residual": _fmt(max_rel),
        },
        "numerical_identity": bool(max_rel < mpf("1e-3")),
        "schur_weyl_2364_obstruction": {
            "rule": "(C^d)^{x5} hosts H5(q)-block lambda iff rows(lambda)<=d",
            "su2_fundamental_hosts": ["(5)", "(4,1)", "(3,2)"],
            "su2_fundamental_annihilates": ["(3,1,1)", "(2,2,1)", "(2,1,1,1)", "(1^5)"],
            "W_lambda_peak_block": "(3,1,1)",
            "peak_is_annihilated_by_su2": True,
        },
        "verdict": "The #2603 counting obstruction is refined: via Plancherel conjugation symmetry the "
                   "count comparison is 4<->4 (a match), so a value-level correspondence is NOT "
                   "counting-forbidden. BUT the ordered identification is not a numerical identity "
                   "(max rel residual reported; forcing it would be numerology), AND the #2364 SU(2) "
                   "Schur-Weyl row-bound provably annihilates the (3,1,1) peak block. So the WRT->W_lambda "
                   "route via fundamental SU(2) Schur-Weyl is OBSTRUCTED; the genuine open object is the "
                   "derived higher-Wilson-line / colour-C^3 Schur-Weyl weighting (or the route is underdetermined).",
        "discipline": "No fit; no component=W_lambda match asserted; c_k/Delta_lambda cal-anchored. Owner closes (bean s5bb section 4a).",
    }
    wb = WitnessBuilder.wrap_legacy(
        "keystone-wrt-schurweyl-plancherel-4count",
        witness,
        script_path=__file__,
        engine="mpmath",
        output_dir=_ROOT / "computations",
    )
    wb.add_assertion(
        "W_lambda_matches_canonical_table",
        computed=_fmt(max_err),
        expected="0",
        tolerance="5e-5",
        source="q-hook W_lambda vs the 5-figure Plancherel table (2026-06-16 target-clarification doc)",
    )
    wb.add_assertion(
        "W_lambda_conjugation_symmetric",
        computed=_fmt(max(abs(W[lam] - W[conjugate(lam)]) for lam in PARTITIONS_5)),
        expected="0",
        tolerance=_fmt(tight),
        source="d_q(lambda) = d_q(lambda') (hook multiset is transpose-invariant)",
    )
    wb.add_assertion(
        "four_distinct_W_lambda_values",
        computed=str(len(distinct)),
        expected=str(len(WRT)),
        tolerance="0",
        source="conjugation symmetry collapses 7 partitions of 5 to 4 values; 4 WRT colour components",
    )
    saved = wb.save({"q0Anchor": "proton", "q0Value": _Q0S})
    print(f"\nwitness -> {saved}")
    print("SCHUR-WEYL / PLANCHEREL 4-COUNT PROBE COMPLETE")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
