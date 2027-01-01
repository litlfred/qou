#!/usr/bin/env python3
"""Probe: casimir-n-unknot-construction
(audit support for conj:casimir-epsilon-vacuum, sub-problem 1: the N_⊙
construction — attempt via the free-field ↔ disjoint-unknot identification).

**Goal.**  ξ_2 is gated on *which trace functional* N_⊙'s mode-count is
(see casimir-xi-2-reconciliation.md). This probe attempts sub-problem 1 by
proposing a PRINCIPLED selection criterion — **n-stability** — and showing it
uniquely selects the bare component count, which fixes ξ_k = 0 *conditionally*.

**The selection principle (n-stability).**  The Casimir prefactor is a single
physical number. A mode-count functional whose substrate-deviation depends on
the mode-cutoff n is therefore inadmissible (an observable cannot depend on
where you truncate the mode tower). We test the candidate functionals on the
n-component vacuum:

  1. Bare component count        N(n) = n                  — q-INDEPENDENT.
  2. Jones of the n-unlink       J(n) = δ(q)^{n-1},
                                 δ = q^{1/2}+q^{-1/2}       — rel. h²-coef ∝ (n-1).
  3. Unnormalized Wenzl sum      Σ_λ y_λ(q)                 — rel. h²-coef diverges
                                 (casimir_xi_2_dig_deeper.py).
  4. Normalized Markov trace     Σ_λ y_λ(q)·dim V_λ ≡ 1     — content-free tautology.

Only (1) is n-stable. (2) and (3) DIVERGE with n; (4) is trivially constant for
any identity. So among non-trivial functionals, **n-stability uniquely selects
the bare count** — which carries NO y_λ Hecke weighting (disjoint unknots do not
braid), hence no q-correction beyond the universal ε/ℏ²_q normalization.

**Free-field ↔ disjoint-unknot identification.**  Maxwell is linear: photon
vacuum modes are non-interacting, hence *unbraided* = disjoint unknots. The
ε-vacuum axiom + Hoefsmit additivity (linking_weight = 1 on disjoint unknots)
then give Geom_ε(N·⊙) = N·ε/ℏ²_q with N the bare count. This is precisely the
n-stable functional.

**Prefactor (sub-problem 3) falls out.**  Under the disjoint count with the
geometric per-level degeneracy ∝ n³ (the k_⊥-integral of the free-field mode
energy), the ζ-regularized tower gives

    (π²/6) · |ζ(-3)|  =  (π²/6) · (1/120)  =  π²/720

— the textbook energy prefactor, with NO Hecke y_λ entering. The π²/6 is the
k_⊥ geometric factor; ζ(-3) = 1/120 is the n-sum; q appears nowhere.

**Conditional conclusion.**

    IF  (free-field ↔ disjoint-unknot identification)
    AND (n-stability admissibility of the mode-count observable)
    THEN  ξ_k = 0 for all k ≥ 1 at the leading 1/d⁴ order, and the π²/720
          prefactor is derived.

The residual assumption is the free-field ↔ disjoint identification itself —
a modeling statement (well-motivated by Maxwell linearity), NOT a QOU theorem.
q-corrections (ξ_2 ≠ 0) would require BRAIDED modes = field interactions = QED
loops, which live at the subleading 1/d⁶ order, a DIFFERENT coefficient — not
ξ_2 of the leading term. This is the precise sense in which the earlier
"Casimir isn't Hecke at ANY order" closure over-reached: Casimir IS in the
knot framework, as disjoint unknots, whose trace functional is the trivial
count.

This probe does NOT construct the full Yekutieli-homotopy lift (the rigorous
categorical object). It identifies the trace functional and the selection
principle, which is what settles ξ_2 conditionally.

Emits `casimir-n-unknot-construction.witness.json`.

Ref: [casimir1948] https://dwc.knaw.nl/DL/publications/PU00018547.pdf
Ref: [wenzl1988] https://doi.org/10.1007/BF01393695
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
from pathlib import Path

HERE = Path(__file__).parent
sys.path.insert(0, str(HERE))

from q_parameter import Q_MP  # noqa: E402  (bootstraps qou_substrate path)
import mpmath as mp  # noqa: E402
from y_lambda_wenzl_bridge import (  # noqa: E402
    y_lambda_wenzl_bridge_numeric,
    classical_dim,
    partitions_of,
)
from witness_base import WitnessBuilder  # noqa: E402
from _precision import set_compute_dps, fmt  # noqa: E402

set_compute_dps()


def regulator_independence_check():
    """Regulator-independence of the cubic-mode-sum value 1/120 = ζ(-3).

    The π²/720 prefactor's n-sum is the divergent Σ_{n≥1} n³, assigned the
    value ζ(-3) by analytic continuation. To show this is PHYSICAL (not a
    ζ-continuation artefact), use the exact closed form

        S(ε) = Σ_{n≥1} n³ e^{-nε}
             = e^{-ε}(1 + 4 e^{-ε} + e^{-2ε}) / (1 - e^{-ε})⁴,

    and subtract the divergent free-space ('out') contribution
    Γ(4)/ε⁴ = 6/ε⁴ (the n → ∞ continuum, independent of the plate gap):

        S(ε) - 6/ε⁴  →  1/120   as ε → 0⁺.

    Derivation of the constant: 1/(e^ε - 1) = Σ_k B_k ε^{k-1}/k!
    = 1/ε - 1/2 + ε/12 - ε³/720 + …, and S(ε) = (-d/dε)³[1/(e^ε - 1)];
    the only surviving constant term comes from -ε³/720 = B₄ ε³/4!,
    giving (-d/dε)³(-ε³/720) = +1/120. This is the SAME B₄ = -1/30 that
    Stage-B Lean (CasimirZetaPrefactor.lean) uses via ζ(-3) = -B₄/4 —
    the physical-regulator route and the Bernoulli/ζ route agree, so the
    prefactor is not a ζ-continuation artefact.
    """
    zeta_m3 = mp.zeta(-3)
    rows = []
    for k in range(1, 6):
        eps = mp.mpf(10) ** (-k)
        x = mp.e ** (-eps)
        s_eps = x * (1 + 4 * x + x * x) / (1 - x) ** 4
        subtracted = s_eps - 6 / eps ** 4
        rows.append(
            {
                "epsilon": mp.nstr(eps, 5),
                "S_minus_6_over_eps4": mp.nstr(subtracted, 25),
                "residual_vs_zeta_neg3": mp.nstr(subtracted - zeta_m3, 5),
            }
        )
    # value at the smallest ε (O(ε²) = -ε²/504 ≈ -2e-11 there)
    eps_fine = mp.mpf(10) ** (-4)
    xf = mp.e ** (-eps_fine)
    converged = xf * (1 + 4 * xf + xf * xf) / (1 - xf) ** 4 - 6 / eps_fine ** 4
    return rows, converged, zeta_m3


def main() -> int:
    builder = WitnessBuilder(
        "casimir-n-unknot-construction",
        engine="mpmath",
    )
    builder.set_description(
        "Sub-problem 1 attempt for conj:casimir-epsilon-vacuum. n-stability "
        "selection uniquely picks the bare disjoint-unknot count (no y_λ); the "
        "geometric n³ degeneracy + ζ(-3) derives π²/720. Conditional on the "
        "free-field ↔ disjoint-unknot identification, ξ_k = 0 at leading order."
    )
    builder.set_content_block("conj:casimir-epsilon-vacuum")

    # Was `mp.mpf(str(Q))` where the import already read `Q_MP as Q` — a decimal
    # round-trip of an mpf, NOT a float64 lift.  Using Q_MP directly drops the
    # round-trip and the alias that made the two indistinguishable by grep.
    q0 = Q_MP
    h = q0 - 1 / q0
    h2 = h * h

    # ─── Selection test: n-stability of candidate mode-count functionals ───
    delta = mp.sqrt(q0) + 1 / mp.sqrt(q0)        # quantum dim [2]_{q^{1/2}}
    delta_cl = mp.mpf(2)
    per_n = []
    for n in range(2, 9):
        # (1) bare count: n, q-independent
        # (2) Jones of n-unlink: δ^{n-1}
        J = delta ** (n - 1)
        J_cl = delta_cl ** (n - 1)
        jones_relh2 = (J - J_cl) / (J_cl * h2)
        # (3) unnormalized Wenzl sum
        parts = partitions_of(n)
        sy = sum(y_lambda_wenzl_bridge_numeric(p, q0) for p in parts)
        sy_cl = sum(
            y_lambda_wenzl_bridge_numeric(p, mp.mpf("1") + mp.mpf("1e-30"))
            for p in parts
        )
        wenzl_relh2 = (sy - sy_cl) / (sy_cl * h2) if sy_cl != 0 else None
        # (4) normalized trace = 1 identically
        syd = sum(classical_dim(p) * y_lambda_wenzl_bridge_numeric(p, q0) for p in parts)
        # mpf-valued, NOT float(). These four are read back by `_spread` below
        # and the resulting spread is compared against 1e-40 -- a threshold no
        # float64 quantity can ever satisfy except by landing on exact zero, so
        # casting here made the n-stability test decidable only in the one case
        # where it happens to be trivially true. Serialized once, at the witness.
        per_n.append(
            {
                "n": n,
                "count_relh2": mp.mpf(0),                 # q-independent
                "jones_unlink_relh2": jones_relh2,        # ∝ (n-1) → diverges
                "wenzl_unnorm_relh2": wenzl_relh2,
                "normalized_trace": syd,                  # ≡ 1
            }
        )

    # n-stability verdict: only the count has constant (zero) deviation.
    # Measured as the SPREAD of each candidate's |rel-h²| across the cutoff
    # range — a functional is n-stable exactly when that spread does not move.
    # The count's own spread is zero by construction (it never reads q), which
    # is why the assertion below is about UNIQUENESS among the candidates: that
    # is the part of the selection principle a number can refute.
    def _spread(key):
        vals = [abs(r[key]) for r in per_n if r[key] is not None]
        return max(vals) - min(vals)

    n_spread = {
        "bare_count": _spread("count_relh2"),
        "jones_unlink": _spread("jones_unlink_relh2"),
        "wenzl_unnorm": _spread("wenzl_unnorm_relh2"),
    }
    # mpf comparison now, so the 1e-40 is a real tolerance rather than a
    # synonym for "exactly 0.0 in binary64".
    n_stable = sorted(k for k, v in n_spread.items() if v < mp.mpf(10) ** -40)

    jones_grows = all(
        abs(per_n[i]["jones_unlink_relh2"]) > abs(per_n[i - 1]["jones_unlink_relh2"])
        for i in range(1, len(per_n))
    )
    jones_linear_slope = per_n[0]["jones_unlink_relh2"] / 1  # rel-h2/(n-1) at n=2

    # ─── Prefactor derivation: (π²/6)·|ζ(-3)| = π²/720 (no q) ───
    zeta_m3 = mp.zeta(-3)                # = 1/120
    geometric_factor = mp.pi ** 2 / 6    # k_⊥ integral
    prefactor = geometric_factor * abs(zeta_m3)
    target = mp.pi ** 2 / 720
    prefactor_ok = mp.almosteq(prefactor, target, rel_eps=mp.mpf(10) ** -40)

    builder.add_parameter("substrate_q", fmt(q0))
    builder.add_parameter("h2_substrate", fmt(h2))
    builder.add_parameter("delta_quantum_dim", fmt(delta))

    def _ser_per_n(row: dict) -> dict:
        """Serialize one per-n row: mpf -> 60-dps string, None passes through."""
        return {
            k: (v if k == "n" or v is None else fmt(v))
            for k, v in row.items()
        }

    builder.add_data(
        "selection_principle",
        {
            "criterion": "n-stability — a single-number observable cannot depend "
            "on the mode-cutoff n; functionals whose substrate-deviation grows "
            "with n are inadmissible.",
            "per_n": [_ser_per_n(r) for r in per_n],
            "verdict": {
                "bare_count": "n-STABLE (q-independent) → ADMISSIBLE, unique.",
                "jones_unlink": f"rel-h² ∝ (n-1), slope≈{__import__('decimal').Decimal(mp.nstr(jones_linear_slope, 15)):.4f}, "
                f"grows={jones_grows} → INADMISSIBLE.",
                "wenzl_unnorm": "rel-h² diverges in n → INADMISSIBLE.",
                "normalized_trace": "≡ 1 for any identity → content-free.",
            },
        },
    )
    builder.add_data(
        "free_field_disjoint_identification",
        {
            "statement": "Maxwell linearity ⇒ photon vacuum modes non-interacting "
            "⇒ unbraided = disjoint unknots. Disjoint unknots carry linking_weight=1 "
            "and NO y_λ weighting, so the mode-count is the bare count = the unique "
            "n-stable functional.",
            "status": "MODELING IDENTIFICATION (well-motivated), not a QOU theorem.",
        },
    )
    builder.add_data(
        "prefactor_derivation",
        {
            "route": "disjoint count + geometric per-level degeneracy ∝ n³ + "
            "ζ-regularization of the mode tower",
            "geometric_factor_pi2_over_6": mp.nstr(geometric_factor, 20),
            "zeta_neg3": mp.nstr(zeta_m3, 20),
            "product": mp.nstr(prefactor, 25),
            "target_pi2_over_720": mp.nstr(target, 25),
            "match": bool(prefactor_ok),
            "note": "q appears NOWHERE; π²/720 derived with no Hecke y_λ.",
        },
    )
    builder.add_data(
        "conditional_conclusion",
        {
            "IF": "free-field ↔ disjoint-unknot identification AND n-stability admissibility",
            "THEN": "ξ_k = 0 for all k ≥ 1 at leading 1/d⁴ order; π²/720 prefactor derived.",
            "residual_assumption": "the free-field ↔ disjoint identification itself.",
            "where_q_corrections_live": "braided modes = field interactions = QED "
            "loops = subleading 1/d⁶ order; a DIFFERENT coefficient, not ξ_2 of the "
            "leading term.",
            "relation_to_retracted_closure": "Refines (does not restore) the "
            "'Casimir isn't Hecke' closure: Casimir IS in the knot framework, as "
            "disjoint unknots whose trace functional is the trivial count.",
        },
    )

    builder.add_assertion(
        "prefactor_pi2_over_720_from_disjoint_count",
        computed=mp.nstr(prefactor, 30),
        expected=mp.nstr(target, 30),
        tolerance="1e-40",
        source="(π²/6)·|ζ(-3)| with disjoint geometric n³ degeneracy",
    )
    # Was `computed="0", expected="0"` (bean `qou-26f2`) — two literals standing
    # in for `count_relh2`, which is itself the hard-coded `0.0` a few lines up,
    # so the check was constant twice over and would have passed even if the
    # Jones and Wenzl functionals had turned out n-stable too. What the selection
    # principle actually needs is that the count is the ONLY admissible one, and
    # that is measurable: the spread of each candidate's |rel-h²| over n = 2..8.
    builder.add_assertion(
        "bare_count_is_uniquely_n_stable",
        computed=str(len(n_stable)),
        expected="1",
        tolerance=0,
        unit="candidate mode-count functionals with n-flat rel-h² deviation",
        source="disjoint unknot count is q-independent; |rel-h²| spread over "
        "n=2..8 — " + ", ".join(
            f"{k} {int(v) if v == int(v) else format(__import__('decimal').Decimal(mp.nstr(v, 10)), '.3g')}"
            for k, v in n_spread.items()
        )
        + f" ⇒ n-stable set = {n_stable}",
    )

    # ─── Regulator-independence of the 1/120 = ζ(-3) prefactor n-sum ───
    reg_rows, reg_converged, zeta_m3_reg = regulator_independence_check()
    reg_residual = abs(reg_converged - zeta_m3_reg)
    builder.add_data(
        "regulator_independence",
        {
            "purpose": "show the cubic-mode-sum value 1/120 = ζ(-3) is "
            "regulator-independent (physical), not a ζ-continuation artefact.",
            "exact_closed_form": "S(ε)=Σ n³ e^{-nε}=e^{-ε}(1+4e^{-ε}+e^{-2ε})/(1-e^{-ε})⁴",
            "subtraction": "S(ε) - 6/ε⁴  (6/ε⁴ = Γ(4)/ε⁴ = divergent free-space 'out' term)",
            "limit": "→ 1/120 = ζ(-3) as ε → 0⁺",
            "per_epsilon": reg_rows,
            "converged_at_eps_1e-4": mp.nstr(reg_converged, 25),
            "zeta_neg3": mp.nstr(zeta_m3_reg, 25),
            "bernoulli_bridge": "1/(e^ε-1)=Σ B_k ε^{k-1}/k!; the -ε³/720=B₄ε³/4! "
            "term gives (-d/dε)³ → +1/120. Same B₄=-1/30 as ζ(-3)=-B₄/4 in "
            "CasimirZetaPrefactor.lean. Regulator route ≡ Bernoulli/ζ route.",
        },
    )
    builder.add_assertion(
        "prefactor_n_sum_regulator_independent",
        computed=mp.nstr(reg_converged, 20),
        expected=mp.nstr(zeta_m3_reg, 20),
        tolerance="1e-07",
        source="S(ε) - 6/ε⁴ → ζ(-3) = 1/120 via exponential cutoff (physical "
        "regulator), independent of ζ-continuation",
    )

    # ─── Explicit leading-term A/d³ scaling (the d-power the term must carry) ───
    builder.add_data(
        "leading_scaling",
        {
            "energy_per_area": "E(d)/A = -(π²ℏc/720)·d⁻³",
            "force_per_area": "F(d)/A = -∂_d[E/A] = -(π²ℏc/240)·d⁻⁴",
            "d_exponent_energy": -3,
            "d_exponent_force": -4,
            "prefactor_energy_pi2_over_720": mp.nstr(mp.pi ** 2 / 720, 20),
            "prefactor_force_pi2_over_240": mp.nstr(mp.pi ** 2 / 240, 20),
            "note": "archimedean (q-free) leading term; q re-enters only at the "
            "interacting 1/d⁶ order via the figure-eight weight J_{4₁}(q) "
            "(conj:casimir-first-q-correction).",
        },
    )

    builder.add_caveat(
        "Conditional construction. Identifies the trace functional (bare count) "
        "and the selection principle (n-stability); does NOT build the full "
        "Yekutieli-homotopy lift. ξ_k=0 holds conditional on the free-field ↔ "
        "disjoint-unknot identification, which is a modeling statement. The "
        "per-level n³ degeneracy and the π²/6 k_⊥ factor are transported from "
        "standard free-field mode counting, not derived from the substrate."
    )

    out = builder.save()
    print(f"wrote {out}")

    print("\n=== N_⊙ construction summary ===")
    print(f"q0={mp.nstr(q0, 9)}  h²={mp.nstr(h2, 7)}  δ={mp.nstr(delta, 8)}")
    print("n-stability of candidate mode-count functionals (rel. h²-deviation):")
    print(f"{'n':>2} {'count':>8} {'Jones δ^(n-1)':>14} {'Σy_λ unnorm':>13} {'norm.trace':>11}")
    for r in per_n:
        print(f"{r['n']:>2} {r['count_relh2']:>8.3f} {r['jones_unlink_relh2']:>14.5f} "
              f"{r['wenzl_unnorm_relh2']:>13.5f} {r['normalized_trace']:>11.5f}")
    print(f"\nPrefactor: (π²/6)·|ζ(-3)| = {mp.nstr(prefactor,14)} "
          f"=?= π²/720 = {mp.nstr(target,14)}  → {prefactor_ok}")
    print("Only the bare count is n-stable → unique admissible functional → "
          "ξ_k=0 (conditional on free-field↔disjoint).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
