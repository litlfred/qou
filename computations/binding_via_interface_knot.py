"""
binding_via_interface_knot.py — categorical binding energy via the
interface-knot Δ_I^K + Hecke-product constituent vacuum, both braids
living in the *same* H_{3A}(q) algebra.

Per the structural finding in PR #801: the tensor-product baseline
$Z·m(β_p) + N·m(β_n)$ (independent H_3 algebras) is categorically
wrong.  The correct composite is

    β_K = (β_p^(1) … β_n^(N))  ·  Δ_I^K   ∈ H_{3A}(q)
          ───────── disjoint Hecke product on
                    disjoint strand blocks ─────────  ──── interface knot ─

Per `def:ew-interface-knot` and `prop:atomic-mass-gb-nf` (deuteron's
Δ_I^D = σ_3 contributes the `+1` in u_shift = 18Z + 21N + 1).  The
existing canonical generator `atom_braid_word_3A(Z, N, include_inter=
True/False)` provides exactly the toggle: `True` yields β_K, `False`
yields T_constit^K (disjoint Hecke product, no interface crossings).

Mass-endomorphism conditions (`ident:mass-endomorphism-tower`)
satisfied by construction for the same-Hecke-algebra subtraction:

  - Markov-invariance term-by-term (Li_2^q tower preserves it)
  - |S| ≤ 2 R-side bound (descended + single + pair only)
  - Symmetric Li_2^q (NOT compact q-dilog Φ_q — compact-q-dilog gives −737 MeV
    mirror-nucleus pathology per SUPERSEDED banner)
  - Three blow-up types: descended, single-gen, pair (weighted by z²)
  - Three-calibration discipline (m_e, q_0; Q_β only for absolute
    scale — variance test uses dimensionless B_dim)
  - B(p) = B(n) = 0 by construction (no interface for single nucleon)

ONE WORD, ONE TRACE (bean qou-m45w, 2026-12-24).  The reported binding
values read the convention-D Markov trace of the interleaved atom word in
every term, with one factor per nucleon block and one per bond
(`mass_at_3A_proper.interleaved_block_V_hat_3A`; the derivation is in the
docstring of `binding_block_multiplicative.py`).  Every factor lies in
(0, 1], so every pair product is inside the Li_2^q radius q_0.

The per-generator tables (`atom_config`, `free_config`) use normalized
Plancherel weights on a word regrouped by generator.  They are not the
values of a trace on the atom word.  They stay in the witness because
`pentagon_reduction_li2q.py` reads them as sample arguments with
|V_i V_j| > q_0; the binding values they gave are recorded under
`superseded_per_generator`.

Ref: prop:unified-curvature-rank-mass-formula
Ref: ident:mass-endomorphism-tower
Ref: def:ew-interface-knot
Ref: prop:atomic-mass-gb-nf
"""

from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import mpmath as mp
from _precision import set_compute_dps, fmt, fmt_datum  # noqa: E402

set_compute_dps(85)

from witness_base import WitnessBuilder  # noqa: E402
from codata_constants import (  # noqa: E402
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
    M_E_MEV,
)
from mass_at_3A_proper import (  # noqa: E402
    E_0_CALIBRATION_MEV,
    interleaved_block_V_hat_3A,
    per_generator_V_hat_3A,
)
from _li_2_q_util import load_q_50dps, li_2_q  # noqa: E402
# Pentagon-reduced Li_2^q (with POST-τ Rogers log² correction).
# Per docs/audits/2026-05-19-pentagon-reduction-li2q.md: bare pentagon
# (P) holds pre-τ as the Hopf-algebraic characterisation; post-τ
# series form picks up the log² correction term. The pentagon
# reduction routes pair-product arguments |V_i V_j| > q_0 (outside
# the Li_2^q series radius) through a recursive identity using
# convergent sub-arguments.
from pentagon_reduction_li2q import li_2_q_pentagon  # noqa: E402

AME_SIG = {"D": 8, "T": 8, "3He": 9, "4He": 9}
B_AME = {
    "D":   mp.mpf(fmt_datum(AME_B_DEUTERON_MEV_VALIDATION, 8)),
    "T":   mp.mpf(fmt_datum(AME_B_TRITIUM_MEV_VALIDATION, 8)),
    "3He": mp.mpf(fmt_datum(AME_B_HE3_MEV_VALIDATION, 9)),
    "4He": mp.mpf(fmt_datum(AME_B_HE4_MEV_VALIDATION, 9)),
}

ZN = {_lab: _nuclide(_lab).zn for _lab in ("D", "T", "3He", "4He")}


def mass_tower_first_order(
    vols: list[dict], q: mp.mpf, q_inv: mp.mpf, z: mp.mpf,
) -> dict:
    """First-order |S| ≤ 1 mass tower (descended + single-generator)
    plus T3 (pair-Li_2^q via pentagon reduction).

    T1 = |∏ V̂_i|
    T2 = − Σ_i Li_2^q(−|V̂_i|)
    T3 = − z² · Σ_{i<j} Li_2^q(−|V̂_i V̂_j|)

    Each Li_2^q(−|V̂_i|) in T2 is finite at q_0 ≈ 1.1097 since
    |V̂_i| < q_0. For T3 the pair products |V̂_i V̂_j| can exceed q_0;
    the algebraic pentagon identity reorganises these into convergent
    sub-arguments (see `pentagon_reduction_li2q.li_2_q_pentagon` +
    `docs/audits/2026-05-19-pentagon-reduction-li2q.md`).
    """
    flat = [mp.mpf(str(vd["full"])) for vd in vols]
    n = len(flat)

    desc = mp.mpf(1)
    for v in flat:
        desc *= v
    t1 = mp.fabs(desc)

    # T2: -Σ Li_2^q(-|V_i|)
    t2 = mp.mpf(0)
    for v in flat:
        t2 += li_2_q(-v, q, q_inv)
    t2 = -t2

    # T3: -z² · Σ_{i<j} Li_2^q(-|V_i V_j|) via pentagon reduction.
    # For pair products |V_i V_j| ≥ q_0 the pentagon factors the
    # divergent target into convergent sub-arguments (post-τ Rogers
    # log² correction is included in li_2_q_pentagon).
    t3 = mp.mpc(0)
    max_pair = mp.mpf(0)
    div_pairs = 0
    for i in range(n):
        for j in range(i + 1, n):
            vi = mp.fabs(flat[i])
            vj = mp.fabs(flat[j])
            p = vi * vj
            if p > max_pair:
                max_pair = p
            if p >= q:
                div_pairs += 1
            # Argument to Li_2^q is -|V_i V_j| (negative real).
            arg = -p
            li = li_2_q_pentagon(arg, q, q_inv)
            t3 += li
    t3 = -z ** 2 * t3
    # Pentagon factorisation introduces complex intermediates whose
    # imaginary parts cancel structurally; keep the real part (with
    # tracking of residual for diagnostic).
    # Copilot review #2 on PR #822: keep imag residue as mp.mpf string
    # to preserve high-precision (don't truncate to ~53 bits).
    t3_imag_residue = str(mp.im(t3))
    t3 = mp.re(t3)

    return {
        "t1": t1, "t2": t2, "t3": t3,
        "m_first_order": t1 + t2,       # T1+T2 only — backward compat
        "m_with_t3": t1 + t2 + t3,       # T1+T2+T3 — new full first-order
        "max_pair_product": max_pair,
        "t3_divergent_pairs": div_pairs,
        "t3_imag_residue": fmt(mp.im(t3)) if isinstance(t3, mp.mpc) else fmt(mp.mpf(t3_imag_residue)),
        "n_generators": n,
        "vols_full": [fmt(v) for v in flat],
    }


def interleaved_units(Z: int, N: int, q: mp.mpf, *, include_inter: bool) -> list[dict]:
    """Tower units of the interleaved atom word: one trace per nucleon block, one per
    bond (1 in the free word)."""
    r = interleaved_block_V_hat_3A(Z, N, q=q, include_inter=include_inter)
    return [{"full": u["trace"]} for u in r["blocks"] + r["interfaces"]]


def binding_from_configs(rf: dict, ra: dict) -> dict:
    """B = E_0 · (m_free − m_atom), at first order (T1 + T2) and with T3."""
    e0 = mp.mpf(str(E_0_CALIBRATION_MEV))
    first = rf["m_first_order"] - ra["m_first_order"]
    full = rf["m_with_t3"] - ra["m_with_t3"]
    return {"B_dim_first_order": first, "B_MeV_first_order": e0 * first,
            "B_dim_with_t3": full, "B_MeV_with_t3": e0 * full}


def main() -> int:
    set_compute_dps(85)
    builder = WitnessBuilder("binding-via-interface-knot")
    builder.set_description(
        "Categorical binding energy via interface-knot Δ_I^K + Hecke-"
        "product constituent vacuum (both in same H_{3A}(q)). "
        "Li_2^q tower T1 + T2 + T3 on the convention-D Markov trace of the "
        "interleaved atom word, one factor per nucleon block and one per "
        "bond. The per-generator tables are kept as sample arguments."
    )
    builder.add_parameter("Q_beta_CAL3_MeV", fmt_datum(E_0_CALIBRATION_MEV, 11))
    builder.add_parameter("m_e_CAL1_MeV", fmt_datum(M_E_MEV, 11))
    # MeV-scale provenance (Copilot review #5 on PR #822): the
    # per-atom B_MeV_first_order / B_MeV_with_t3 fields below use
    # E_0 = Q_β as the dimensionful conversion (binding-energy
    # scale, per PR #801 convention). pentagon-reduction-li2q's
    # witness uses m_e (CAL-1) for B_MeV^(1+T3) on the same
    # dimensionless number, so the two MeV columns differ by
    # ~ m_e / E_0 ≈ 0.654× by design. Compare the dimensionless
    # B_dim_* fields directly across the two witnesses for an
    # apples-to-apples check.
    builder.add_parameter("MeV_scale_factor", "E_0=Q_beta_CAL3")
    builder.add_parameter(
        "MeV_scale_note",
        "B_MeV_* fields use Q_beta as the dimensionful scale; "
        "pentagon-reduction-li2q.witness.json uses m_e. Same B_dim_* "
        "values, different MeV multipliers by ~m_e/E_0 ≈ 0.654×.",
    )

    q, q_inv, z = load_q_50dps()
    builder.add_parameter("q0_50dps", fmt(q, dps=50))
    builder.add_parameter("z_markov_50dps", fmt(z, dps=50))
    print(f"q_0 = {float(q):.6f},  z_M = {float(z):.6f}")
    print(f"{'atom':<6} {'A':>2} {'T1_a':>10} {'T2_a':>10} {'m_a':>10} "
          f"{'T1_f':>10} {'T2_f':>10} {'m_f':>10} {'B_dim^(1)':>10} "
          f"{'B_MeV^(1)':>10} {'B_AME':>8} {'ratio':>8} "
          f"{'max|VV|_a':>10} {'div_a':>6}")

    # 4He H_12 character sum requires > 12 GB RAM and ~5 min CPU; skip
    # by default. Override with INCLUDE_4HE=1 on a larger host.
    include_4he = os.environ.get("INCLUDE_4HE") == "1"
    atom_list = ("D", "T", "3He", "4He") if include_4he else ("D", "T", "3He")

    results = {}
    # mpf ratios kept OUT of `results`: that dict is serialized into the
    # witness AND consumed by this producer for the cross-atom spread. Storing
    # the mpf inside it would either leak an mpf into the witness or depend on
    # popping before add_data() -- which runs BEFORE the consumer, so the
    # ordering is not obvious. A side table has neither problem.
    ratio_mpf: dict = {}
    for atom in atom_list:
        Z, N = ZN[atom]
        try:
            vols_atom = per_generator_V_hat_3A(
                Z, N, include_inter=True,
                weight_scheme="normalized_plancherel")
            vols_free = per_generator_V_hat_3A(
                Z, N, include_inter=False,
                weight_scheme="normalized_plancherel")
        except (MemoryError, RuntimeError) as exc:
            results[atom] = {
                "Z": Z, "N": N, "A": Z + N, "n_strands": 3 * (Z + N),
                "compute_failed": True,
                "failure_reason": f"{type(exc).__name__}: {exc}",
                "canonical_status": "canonical-with-empirical-assignment",
                "T3_deferred": True,
                "T3_deferral_reason": (
                    "Compute failed before T3; H_12 character on this "
                    "host insufficient RAM. Retry on larger host or "
                    "use Rust geck_pfeiffer kernel (cherry-pick from PR #761)."
                ),
            }
            print(f"  {atom:<6} {Z+N:>2}  COMPUTE FAILED: "
                  f"{type(exc).__name__}: {exc}")
            continue

        ra = mass_tower_first_order(vols_atom, q, q_inv, z)
        rf = mass_tower_first_order(vols_free, q, q_inv, z)

        old = binding_from_configs(rf, ra)

        ua = mass_tower_first_order(
            interleaved_units(Z, N, q, include_inter=True), q, q_inv, z)
        uf = mass_tower_first_order(
            interleaved_units(Z, N, q, include_inter=False), q, q_inv, z)
        new = binding_from_configs(uf, ua)
        B_dim1, B_MeV1 = new["B_dim_first_order"], new["B_MeV_first_order"]
        B_dim_full, B_MeV_full = new["B_dim_with_t3"], new["B_MeV_with_t3"]
        B_emp = B_AME[atom]
        ratio_old = B_MeV1 / B_emp
        ratio_full = B_MeV_full / B_emp

        ratio_mpf[atom] = ratio_old
        results[atom] = {
            "Z": Z, "N": N, "A": Z + N, "n_strands": 3 * (Z + N),
            # Per-generator tables (superseded for binding; sample arguments
            # for pentagon_reduction_li2q.py).
            "atom_config": ra, "free_config": rf,
            "interleaved_atom_config": ua, "interleaved_free_config": uf,
            "superseded_per_generator": {k: fmt(v) for k, v in old.items()},
            # Backward-compat: T1+T2-only fields kept for downstream
            # consumers that diff'd against PR #801 baseline.
            "B_dim_first_order": fmt(B_dim1),
            "B_MeV_first_order": fmt(B_MeV1),
            # fmt(), not float(). ratio_old is B_MeV1 / B_emp, both mpf, and
            # float() truncated an mpf to 53 bits on the way into the witness.
            # These are RATIOS, not counts, so the fix is to carry the mpf and
            # serialize -- matching this dict's own neighbours, which already
            # use str() on their mpf values.
            "ratio_pred_over_AME": fmt(ratio_old),
            "B_dim_with_t3": fmt(B_dim_full),
            "B_MeV_with_t3": fmt(B_MeV_full),
            "ratio_with_t3_over_AME": fmt(ratio_full),
            "T3_atom_contribution": fmt(ua["t3"]),
            "T3_free_contribution": fmt(uf["t3"]),
            "T3_imag_residue_atom": ua.get("t3_imag_residue"),
            "T3_imag_residue_free": uf.get("t3_imag_residue"),
            "B_AME_MeV": fmt_datum(B_emp, AME_SIG[atom]),
            "B_pred_sign": "+" if B_MeV_full > 0 else "-",
            "canonical_status": "canonical-with-empirical-assignment",
            "T3_deferred": False,
            "T3_method": "direct Li_2^q (all pair products inside the radius)",
        }
        # mpf→fmt for the diagnostics fields
        for k in ("t1", "t2", "t3", "m_first_order", "m_with_t3", "max_pair_product"):
            for sub in (ra, rf, ua, uf):
                sub[k] = fmt(sub[k])
        print(f"  {atom:<6} {Z+N:>2} "
              f"T1+T2 atom={float(ua['m_first_order']):>8.4f} "
              f"T3={float(ua['t3']):>+8.4f} "
              f"| free={float(uf['m_first_order']):>8.4f} "
              f"T3={float(uf['t3']):>+8.4f} "
              f"| B(T1+T2)={float(B_MeV1):>6.3f} MeV (r={float(ratio_old):.3f}) "
              f"B(+T3)={float(B_MeV_full):>6.3f} MeV (r={float(ratio_full):.3f}) "
              f"AME={float(B_emp):>6.3f}")

    builder.add_data("per_atom", results)

    # Cross-atom variance (only successfully-computed atoms)
    computed = {k: r for k, r in results.items() if not r.get("compute_failed")}
    ratios = [ratio_mpf[k] for k in computed]
    abs_ratios = [abs(x) for x in ratios]
    rmin, rmax = (min(abs_ratios), max(abs_ratios)) if abs_ratios else (0, 0)
    mom = rmax / rmin if rmin > 0 else mp.inf
    signs_correct = all(r["B_pred_sign"] == "+" for r in computed.values())
    builder.add_data("atoms_computed", list(computed.keys()))
    builder.add_data("atoms_failed",
                      [k for k, r in results.items() if r.get("compute_failed")])
    if not include_4he:
        builder.add_data("atoms_deferred", ["4He"])
        builder.add_data("deferral_note", (
            "4He H_12 character sum requires > 12 GB RAM. Run with "
            "INCLUDE_4HE=1 on a larger host, or cherry-pick the "
            "geck_pfeiffer Rust kernel from PR #761 for a faster path."
        ))

    builder.add_data("max_over_min_abs_first_order", fmt(mom))
    builder.add_data("all_signs_correct_first_order", signs_correct)

    # Categorical-derivation comparison
    builder.add_data("compared_to_tensor_product_baseline", {
        # Transcribed baseline from the tensor-product construction, carried as
        # mpf text rather than a float64 literal. It is a RECORDED reference
        # value, not a recomputed one -- flagged so a later reader does not
        # mistake it for something this producer derives.
        "tensor_product_max_over_min": fmt_datum("3.96", 3),
        "tensor_product_sign_correct": False,
        "tensor_product_failure_modes": [
            "T/³He predicted UNBOUND (wrong sign)",
            "Wrong Hecke algebra (independent H_3 instead of common H_{3A})",
            "No interface knot in baseline (tensor → no inter-block crossing)",
        ],
        "this_first_order_max_over_min": fmt(mom),
        "this_first_order_sign_correct": signs_correct,
    })

    if mom < 1.05 and signs_correct:
        verdict = (f"PASS — max/min^(1) = {float(mom):.3f} < 1.05; all signs correct. "
                   "First-order interface-knot tower closes the variance.")
    elif mom < 1.5 and signs_correct:
        verdict = (f"STRONG — max/min^(1) = {float(mom):.3f} < 1.5×, signs correct. "
                   "Major improvement over tensor-product 3.96× variance + "
                   "sign-wrong.")
    elif signs_correct:
        verdict = (f"PARTIAL — max/min^(1) = {float(mom):.3f}, signs correct. "
                   "Tower terms beyond T3 are not computed.")
    else:
        verdict = (f"NO IMPROVEMENT — max/min^(1) = {float(mom):.3f}, "
                   f"signs_correct = {signs_correct}")
    builder.add_data("verdict", verdict)
    print(f"\n  max/min |ratio|^(1) = {float(mom):.4f}  (was 3.96× under tensor-product)")
    print(f"  All B_pred^(1) > 0:   {signs_correct}  "
          "(was False — T/³He were UNBOUND under tensor-product)")
    print(f"  Verdict: {verdict}")

    builder.add_assertion(
        "data_loaded",
        computed=fmt_datum(B_AME["D"], 8),
        expected=fmt_datum(AME_B_DEUTERON_MEV_VALIDATION, 8),
        tolerance="1e-10",
        unit="B(D) MeV",
        source="AME 2020 deuteron binding",
    )

    # Whole-word trace against the product of the unit factors (tr_atomWord). No target value.
    for atom in computed:
        Z, N = ZN[atom]
        r = interleaved_block_V_hat_3A(Z, N, q=q)
        builder.add_assertion(
            f"interleaved_T1_atom_is_word_trace_{atom}",
            computed=results[atom]["interleaved_atom_config"]["t1"],
            expected=fmt(r["total_trace"]), tolerance="1e-40",
            unit="convention-D trace",
            source="QOU.Mass.AtomTraceFactorisation.tr_atomWord",
        )

    builder.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
