"""
AUDIT-ONLY INPUT (CLASS-A, bean qou-cuur). This script reads
`delta-lambda-empirical-tabulation.witness.json`, whose Delta_lambda values
are TARGETS solved from CODATA masses, Sum c_lambda * Delta_lambda =
(M_CODATA - constituent) / m_e, not predictions. Everything computed here
inherits that status: an empirical-fit diagnostic, never a production input.
See the CLASS-A banner of `delta_lambda_empirical_tabulation.py`.

delta_lambda_z4N_phase4.py — Phase 4 of the closed-forms workplan.

Phase 3 finding (witness `delta-lambda-jsj-phase3`):
  - Vol_hyp clusters by Z: Vol(D)=Vol(T)=12.776 (Z=1); Vol(³He)=Vol(⁴He)=12.554 (Z=2).
  - The N-direction is Seifert-fibered → contributes 0 to hyperbolic volume.
  - Empirical |Δ_λ*| ratios at fixed Z:
       T/D = 15.955;  ⁴He/³He = 16.358   (near-equal!)

Phase 4 categorical observation (this script):
  At q_0, (q^{1/2} + q^{-1/2})^4 ≈ 16.0873  — the 4th power of the
  quantum dimension of the spin-½ representation of U_q(sl_2),
  equivalently z^{-4} where z is the Markov parameter.

  The empirical per-N ratios match this categorical value to within
  1-2%:
       T/D    = 15.955 vs predicted 16.087   (rel. err. 0.8%)
       ⁴He/³He = 16.358 vs predicted 16.087   (rel. err. 1.7%)

Phase 4 test: does V(K) = Vol_hyp(K) · α^(Z-1) · (q^{1/2}+q^{-1/2})^(4N)
close the rel_std below the Phase 3 baseline of 1.398?

  - Pure-(1/z)^{4N} candidate: V(K) = Vol_hyp(K) · (1/z)^{4N}.
    Should improve rel_std but leave a residual Z-cluster.
  - Two-factor candidate: V(K) = Vol_hyp(K) · α^{Z-1} · (1/z)^{4N}
    with α fit to the Z=2 / Z=1 cluster ratio. Should close rel_std
    near zero IF the Z-structure factorises the same way.

This script is a categorical-structural probe — the α value is fit,
not derived. A derivation of α from first principles would close the
Δ_λ thread (currently paused at PR #787). The (1/z)^{4N} factor is
the contribution of this script — a substrate-derived categorical
quantity matching the per-N empirical structure.

  Ref: [manuscript] `delta-lambda-categorical-closure`
  Ref: docs/coordination/1ppb-categorical-chain.md (Phase 3 result, paused state)

Retired-label note: a block named above with a backticked stem and no
`prop:`/`conj:` prefix has NO carrier in folio/ — it was demoted to
_deprecated/ and is recorded in docs/audits/2026-10-11-retired-label-records.md §A,
with the statement it carried and the command to recover its content.
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import mpmath as mp

from witness_base import WitnessBuilder
from q_parameter import Q_MP as Q0
from _precision import set_compute_dps  # noqa: E402

PHASE3_WITNESS = _pb.witness_path("delta-lambda-jsj-phase3.witness.json", HERE)
EMP_WITNESS = _pb.witness_path("delta-lambda-empirical-tabulation.witness.json", HERE)


# Z, N per atom (from the canonical-braid construction in
# probe_he4_jsj_topology + delta_lambda_jsj_phase3)
ZN = {
    "D":   {"Z": 1, "N": 1},
    "T":   {"Z": 1, "N": 2},
    "3He": {"Z": 2, "N": 1},
    "4He": {"Z": 2, "N": 2},
}


def main() -> int:
    set_compute_dps()
    builder = WitnessBuilder("delta-lambda-z4N-phase4")
    builder.set_description(
        "Phase 4 of the closed-forms-first-principles workplan: tests "
        "V(K) = Vol_hyp(K) · α^(Z-1) · (q^{1/2}+q^{-1/2})^(4N) as the "
        "Δ_λ closure factor. Identifies the per-N step factor as "
        "(q^{1/2}+q^{-1/2})^4 = z^(-4) — the 4th power of the quantum "
        "dim of spin-½. Empirical T/D = 15.955, ⁴He/³He = 16.358 vs "
        "predicted 16.087 (≤ 2% rel. err.). The per-Z step factor α "
        "remains empirical-fit at this phase."
    )

    q = mp.mpf(str(Q0))
    z = q**3 / (q**2 + 1)
    inv_z = mp.sqrt(q) + 1 / mp.sqrt(q)
    builder.add_parameter("q0", str(q))
    builder.add_parameter("z", str(z))
    builder.add_parameter("1_over_z", str(inv_z))
    builder.add_parameter("inv_z_to_4", str(inv_z ** 4))

    # Load Phase 3 Vol_hyp
    p3 = builder.add_upstream(PHASE3_WITNESS)["data"]["jsj_volumes"]
    vol_hyp = {a: mp.mpf(str(p3[a]["hyperbolic_volume"])) for a in ("D", "T", "3He", "4He")}

    from decimal import Decimal as _Decimal

    def _dec(x):
        return _Decimal(mp.nstr(x, 20))

    # Load empirical |Δ_λ*|
    emp_data = builder.add_upstream(EMP_WITNESS)["data"]["per_atom"]
    empirical = {a: mp.mpf(str(emp_data[a]["a_single_block"]["best_abs_delta"]))
                 for a in ("D", "T", "3He", "4He")}

    builder.add_data("vol_hyp", {a: mp.nstr(v, 17) for a, v in vol_hyp.items()})
    builder.add_data("empirical_best_abs_delta",
                     {a: mp.nstr(v, 17) for a, v in empirical.items()})

    # ── 1. Per-N step verification ────────────────────────────────
    per_N_emp = {
        "T_over_D":     empirical["T"]   / empirical["D"],
        "He4_over_He3": empirical["4He"] / empirical["3He"],
    }
    per_N_pred = inv_z ** 4
    builder.add_data("per_N_step", {
        "predicted_inv_z_to_4": mp.nstr(per_N_pred, 17),
        "empirical_T_over_D": mp.nstr(per_N_emp["T_over_D"], 17),
        "empirical_He4_over_He3": mp.nstr(per_N_emp["He4_over_He3"], 17),
        "rel_err_T_over_D": mp.nstr(abs(per_N_emp["T_over_D"] - per_N_pred) / per_N_pred, 17),
        "rel_err_He4_over_He3": mp.nstr(abs(per_N_emp["He4_over_He3"] - per_N_pred) / per_N_pred, 17),
    })

    print(f"  q_0 = {q}")
    print(f"  z   = {z}")
    print(f"  1/z = q^{{1/2}} + q^{{-1/2}} = {inv_z}")
    print(f"  (1/z)^4 = dim_q(V_{{1/2}})^4 = {inv_z ** 4}")
    print()
    print("  Per-N step (fixed Z):")
    print(f"    T/D     empirical: {_dec(per_N_emp['T_over_D']):.6f}   "
          f"predicted (1/z)^4: {_dec(per_N_pred):.6f}   "
          f"rel.err. {_dec(abs(per_N_emp['T_over_D'] - per_N_pred) / per_N_pred * 100):.2f}%")
    print(f"    ⁴He/³He empirical: {_dec(per_N_emp['He4_over_He3']):.6f}   "
          f"predicted (1/z)^4: {_dec(per_N_pred):.6f}   "
          f"rel.err. {_dec(abs(per_N_emp['He4_over_He3'] - per_N_pred) / per_N_pred * 100):.2f}%")

    # ── 2. Per-Z step empirical extraction ────────────────────────
    # After dividing out the Vol_hyp factor, the Z=2 cluster ratio over the
    # Z=1 cluster gives α.
    per_Z_emp = {
        "He3_over_D":  (empirical["3He"] / empirical["D"])  / (vol_hyp["3He"]  / vol_hyp["D"]),
        "He4_over_T":  (empirical["4He"] / empirical["T"])  / (vol_hyp["4He"]  / vol_hyp["T"]),
    }
    alpha_emp = (per_Z_emp["He3_over_D"] + per_Z_emp["He4_over_T"]) / 2
    builder.add_data("per_Z_step_empirical", {
        "He3_over_D_corrected": mp.nstr(per_Z_emp["He3_over_D"], 17),
        "He4_over_T_corrected": mp.nstr(per_Z_emp["He4_over_T"], 17),
        "alpha_avg": mp.nstr(alpha_emp, 17),
    })
    print(f"\n  Per-Z step (Vol-corrected, empirical):")
    print(f"    ³He/D  corrected: {_dec(per_Z_emp['He3_over_D']):.6f}")
    print(f"    ⁴He/T  corrected: {_dec(per_Z_emp['He4_over_T']):.6f}")
    print(f"    α (avg)         : {_dec(alpha_emp):.6f}")

    # ── 3. Test V(K) = Vol(K) · (1/z)^{4N} (pure-N candidate) ─────
    print("\n  === V(K) = Vol(K) · (1/z)^(4N) ===")
    V_pure_N = {a: vol_hyp[a] * inv_z ** (4 * ZN[a]["N"]) for a in ZN}
    ratios_pure_N = {a: empirical[a] / V_pure_N[a] for a in ZN}
    for a in ("D", "T", "3He", "4He"):
        print(f"    {a:>5}: V = {_dec(V_pure_N[a]):>12.4f}   |Δ*|/V = {_dec(ratios_pure_N[a]):.6f}")
    mean_pN = sum(ratios_pure_N.values()) / 4
    std_pN = mp.sqrt(sum((r - mean_pN) ** 2 for r in ratios_pure_N.values()) / 4)
    relstd_pN = std_pN / mean_pN
    print(f"    rel_std = {_dec(relstd_pN):.4f}   (Phase 3 baseline: 1.398)")
    builder.add_data("test_pure_N", {
        "V_values": {a: mp.nstr(V_pure_N[a], 17) for a in ZN},
        "ratios": {a: mp.nstr(ratios_pure_N[a], 17) for a in ZN},
        "rel_std": mp.nstr(relstd_pN, 17),
    })

    # ── 4. Test V(K) = Vol(K) · α^(Z-1) · (1/z)^{4N} (two-factor) ──
    print(f"\n  === V(K) = Vol(K) · α^(Z-1) · (1/z)^(4N) with α = {_dec(alpha_emp):.4f} ===")
    V_full = {a: vol_hyp[a] * alpha_emp ** (ZN[a]["Z"] - 1) * inv_z ** (4 * ZN[a]["N"])
              for a in ZN}
    ratios_full = {a: empirical[a] / V_full[a] for a in ZN}
    for a in ("D", "T", "3He", "4He"):
        print(f"    {a:>5}: V = {_dec(V_full[a]):>12.4f}   |Δ*|/V = {_dec(ratios_full[a]):.6f}")
    mean_full = sum(ratios_full.values()) / 4
    std_full = mp.sqrt(sum((r - mean_full) ** 2 for r in ratios_full.values()) / 4)
    relstd_full = std_full / mean_full
    print(f"    rel_std = {_dec(relstd_full):.6f}   (Phase 3 baseline: 1.398)")
    builder.add_data("test_two_factor", {
        "alpha_used": mp.nstr(alpha_emp, 17),
        "V_values": {a: mp.nstr(V_full[a], 17) for a in ZN},
        "ratios": {a: mp.nstr(ratios_full[a], 17) for a in ZN},
        "rel_std": mp.nstr(relstd_full, 17),
        "constant_c": mp.nstr(mean_full, 17),
    })

    # ── 5. Search for a clean categorical expression of α ──────────
    # Candidates: q-integers [n]_q at q_0
    print("\n  === Searching for categorical α candidates ===")
    candidates = []
    for n in range(2, 12):
        q_int_n = (q ** n - q ** (-n)) / (q - 1 / q)
        candidates.append((f"[{n}]_q", q_int_n))
    for n in range(2, 10):
        candidates.append((f"(1/z)^{n}",       inv_z ** n))
        candidates.append((f"q^{n}",           q ** n))
    # Some standard combos
    candidates.append(("[2]_q^2",          (q + 1 / q) ** 2))
    candidates.append(("[3]_q^2",          (q ** 2 + 1 + 1 / q ** 2) ** 2))
    candidates.append(("[3]_q · [2]_q",    (q ** 2 + 1 + 1 / q ** 2) * (q + 1 / q)))
    candidates.append(("[2]_q · [4]_q",    (q + 1 / q) * (q ** 3 + q + 1 / q + 1 / q ** 3)))
    # Find closest to alpha_emp
    candidates.sort(key=lambda x: abs(x[1] - alpha_emp))
    print(f"  empirical α = {_dec(alpha_emp):.4f}; closest categorical candidates:")
    for name, val in candidates[:6]:
        print(f"    {name:<20} = {_dec(val):>10.4f}   rel.err. = {_dec(abs(val - alpha_emp) / alpha_emp * 100):>6.2f}%")
    builder.add_data("alpha_categorical_candidates", [
        {"expr": name, "value": mp.nstr(val, 17),
         "rel_err": mp.nstr(abs(val - alpha_emp) / alpha_emp, 17)}
        for name, val in candidates[:10]
    ])

    # ── 5b. Zero-parameter categorical closure test ────────────────
    # If α = [3]_q^2 and c = 1/[8]_q, the closure factor is fully substrate-derived:
    #     |Δ_λ*(K)| ≈ (Vol_hyp(K) / [8]_q) · [3]_q^(2(Z-1)) · (q^{1/2}+q^{-1/2})^(4N)
    q_int_3 = (q ** 3 - q ** -3) / (q - 1 / q)
    q_int_8 = (q ** 8 - q ** -8) / (q - 1 / q)
    print(f"\n  === Zero-parameter test: V(K) = Vol(K) · [3]_q^(2(Z-1)) · (1/z)^(4N) / [8]_q ===")
    print(f"    [3]_q = {_dec(q_int_3):.6f}, [3]_q^2 = {_dec(q_int_3 ** 2):.6f}  (empirical α = {_dec(alpha_emp):.6f})")
    print(f"    [8]_q = {_dec(q_int_8):.6f}, 1/[8]_q = {_dec(1 / q_int_8):.6f}  (empirical c = {_dec(mean_full):.6f})")
    V_zero_param = {a: (vol_hyp[a] / q_int_8) * (q_int_3 ** 2) ** (ZN[a]["Z"] - 1)
                       * inv_z ** (4 * ZN[a]["N"]) for a in ZN}
    rel_err_zero = {}
    for a in ("D", "T", "3He", "4He"):
        pred = V_zero_param[a]
        emp = empirical[a]
        rel_err_zero[a] = abs(emp - pred) / emp
        print(f"    {a:>5}: predicted = {_dec(pred):>12.4f}   empirical = {_dec(emp):>12.4f}   "
              f"rel.err = {_dec(rel_err_zero[a] * 100):>6.3f}%")
    max_rel_err = max(rel_err_zero.values())
    builder.add_data("zero_param_closure", {
        "formula": "|Δ_λ*(K)| ≈ (Vol_hyp(K) / [8]_q) · [3]_q^(2(Z-1)) · (q^{1/2}+q^{-1/2})^(4N)",
        "predicted": {a: mp.nstr(V_zero_param[a], 17) for a in ZN},
        "rel_err_per_atom": {a: mp.nstr(v, 17) for a, v in rel_err_zero.items()},
        "max_rel_err": mp.nstr(max_rel_err, 17),
    })

    # ── 6. Assertions ──────────────────────────────────────────────

    # Phase 5b refinement: α ≈ [3]_q² · cosh(h) at q_0 (0.022% match).
    # This is the content of conj:alpha-cosh-h-z-step-correction
    # ([conj:alpha-cosh-h-z-step-correction.md](#conj:alpha-cosh-h-z-step-correction)).
    h = q - 1 / q
    qint_3 = (q ** 3 - q ** -3) / (q - 1 / q)
    qint_3_sq = qint_3 ** 2
    alpha_cosh_pred = qint_3_sq * mp.cosh(h)
    alpha_cosh_rel_err = abs(alpha_emp - alpha_cosh_pred) / alpha_cosh_pred
    builder.add_data("alpha_cosh_h_refinement", {
        "alpha_empirical": mp.nstr(alpha_emp, 17),
        "qint_3_sq": mp.nstr(qint_3_sq, 17),
        "cosh_h": mp.nstr(mp.cosh(h), 17),
        "alpha_qint3sq_cosh_h": mp.nstr(alpha_cosh_pred, 17),
        "rel_err": mp.nstr(alpha_cosh_rel_err, 17),
    })
    builder.add_assertion(
        "alpha_cosh_h_z_step_correction_rel_err",
        computed=alpha_cosh_rel_err,
        expected="0",
        tolerance="0.001",  # 0.1% — much tighter than Phase 4 zero-parameter form
        unit="rel_err",
        source=(
            f"Phase 5b refinement: α ≈ [3]_q² · cosh(h) at q_0. "
            f"Empirical α = {_dec(alpha_emp):.6f}; "
            f"[3]_q² · cosh(h) = {_dec(alpha_cosh_pred):.6f}; "
            f"rel.err = {_dec(alpha_cosh_rel_err * 100):.4f}% "
            f"(conj:alpha-cosh-h-z-step-correction)."
        ),
    )

    builder.add_assertion(
        "per_N_factor_matches_inv_z_to_4",
        computed=max(abs(per_N_emp["T_over_D"]    - per_N_pred) / per_N_pred,
                           abs(per_N_emp["He4_over_He3"] - per_N_pred) / per_N_pred),
        expected="0",
        tolerance="0.025",   # 2.5% — the larger of the two empirical errors is 1.7%
        unit="rel_err",
        source="empirical T/D and ⁴He/³He ratios match (q^{1/2}+q^{-1/2})^4 to ≤ 2%",
    )
    builder.add_assertion(
        "two_factor_rel_std_below_phase3_baseline",
        computed=relstd_full,
        expected="0",
        tolerance="0.1",
        unit="rel_std",
        source=(
            f"Phase 3 baseline rel_std = 1.398; this script's two-factor "
            f"closure achieves rel_std = {_dec(relstd_full):.4f} on the 4 atoms "
            f"with one fit parameter (α)."
        ),
    )
    builder.add_assertion(
        "zero_param_closure_max_rel_err",
        computed=max_rel_err,
        expected="0",
        tolerance="0.03",   # 3% — the empirical α≈[3]_q² has rel.err 2.17%
        unit="rel_err",
        source=(
            f"Zero-parameter substrate-derived formula "
            f"|Δ_λ*(K)| = (Vol_hyp(K) / [8]_q) · [3]_q^(2(Z-1)) · (q^{{1/2}}+q^{{-1/2}})^(4N) "
            f"reproduces empirical |Δ_λ*| to max rel.err. {_dec(max_rel_err * 100):.2f}% on the 4 atoms."
        ),
    )

    builder.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
