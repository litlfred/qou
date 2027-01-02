#!/usr/bin/env python3
"""
lp_confinement_nf_forcing.py — Step 5: confinement → NF-structure forcing
                                (conjecture, witness only — no Lean proof).

Setup
─────
For a compound braid β = β₁ ⋆ I ⋆ β₂ ∈ B_n where I is a basis
"interface" braid, the operator-selection LP/SDP from
prop:operator-selection-lp returns dual variables y_λ* ≥ 0 over
the Wedderburn channels {V_λ : λ ⊢ n}. The active set is
A := {λ : y_λ* > 0}.

**Confinement hypothesis:** |A| < dim H_n(q) (= n!).

**Conjecture (this witness probes, does not prove):**
Confinement forces the NF support of β to lie inside the
sub-lattice of NH_n indexed by A, with

  shift_NF(β) = α_shift(I) + Δ(β₁, β₂; A),  |Δ| ≤ duality_gap.

Probe
─────
For each test compound β = β₁ ⋆ I ⋆ β₂:
 1. Build the operator-selection LP from the seminormal Markov
    traces t_λ = tr_λ(T_β) and the Frobenius Gram
    G_{λμ} = δ_{λμ} dim V_λ (diagonal: irreducible blocks are
    orthogonal under the Markov inner product).
 2. Solve via solve_operator_selection_lp → (x*, y_0*, y*, A,
    duality_gap).
 3. Compute shift_NF(β) directly from the seminormal pole order
    of T_β (reusing nh_basis_shift.shift_full).
 4. Compute α_shift(I) directly.
 5. Δ_observed := shift_NF(β) − α_shift(I).
 6. Δ_predicted_bound := duality_gap (from LP).
 7. Check (i) |A| < n!  (confinement), (ii) the maximizer λ of
    pole_order is in A (NF support lies in active sub-lattice),
    (iii) |Δ_observed| ≤ Δ_predicted_bound + numerical_slack.

The witness emits BOTH primal and dual fields per AGENTS.md
§LP/SDP duals (so lp_dual_witness_validator.py recognises it).

@module computations/lp_confinement_nf_forcing
"""

from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
import math  # float64-ok: integer math.factorial only
from itertools import permutations
from pathlib import Path
from typing import Dict, List, Tuple

import numpy as np  # float64-ok: LP cost/Gram vector interface to solve_operator_selection_lp
import sympy as sp

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from alpha_shift_torus import (  # noqa: E402
    build_seminormal_matrices_sym,
    pole_order_at_zero,
    q_sym,
)
from hecke_characters import partitions_of  # noqa: E402
from fractions import Fraction  # noqa: E402
from exact_lp import as_lp_dual_result, simplex_lp_min  # noqa: E402
from lp_dual_solver import provenance  # noqa: E402
from nh_basis_shift import (  # noqa: E402
    cyclic_coxeter_word,
    hecke_word_matrix,
    lex_min_reduced_word,
    shift_full,
)
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from qou_substrate.precision import f64_repr_strings  # noqa: E402


# ──────────────────────────────────────────────────────────────────────
# Markov trace via seminormal: t_λ = tr ρ_λ(T_w)
# ──────────────────────────────────────────────────────────────────────

def markov_trace_per_irrep(word: List[int], n: int, q0_sp: sp.Rational) -> Dict[Tuple[int, ...], float]:
    """Return {λ : tr ρ_λ(T_w) at q = q₀} for each λ ⊢ n.
    The Markov trace itself is a positive linear combination of the
    irreducible characters; here we take the per-irrep trace as the
    LP cost t_λ (the channel-resolved interpretation)."""
    out: Dict[Tuple[int, ...], float] = {}
    for lam in partitions_of(n):
        lam_t = tuple(lam)
        M = hecke_word_matrix(word, lam_t)
        chi = sp.cancel(M.trace())
        # Exact: chi is a rational function of q and q0_sp is rational, so
        # the per-irrep trace is an exact rational (bean qou-wqm3).
        val = sp.Rational(sp.cancel(chi.subs(q_sym, q0_sp)))
        out[lam_t] = Fraction(int(val.p), int(val.q))
    return out


# ──────────────────────────────────────────────────────────────────────
# Compound construction: β₁ ⋆ I ⋆ β₂ as concatenated reduced word
# ──────────────────────────────────────────────────────────────────────

def compose_words(*words: List[int]) -> List[int]:
    """Concatenate braid words (free product) — the result is generally
    NOT reduced, which is the point: GS reduction will fire."""
    out: List[int] = []
    for w in words:
        out.extend(w)
    return out


# ──────────────────────────────────────────────────────────────────────
# Probe — assemble compounds and run LP
# ──────────────────────────────────────────────────────────────────────

def main() -> None:
    q0 = q_at(50)
    q0_sp = sp.Rational(str(q0))
    builder = WitnessBuilder("lp-confinement-nf-forcing", engine="scipy")
    builder.set_description(
        "Probe of the conjecture (AGENTS.md / step 5 of the multiplicative-"
        "chain plan): for compound braids β = β₁ ⋆ I ⋆ β₂ on B_n, the LP/SDP "
        "active set A = {λ : y_λ* > 0} from prop:operator-selection-lp "
        "(i) is strictly smaller than n! (confinement), (ii) contains the "
        "Wedderburn maximizer of shift_NF(β). It also reports the deviation "
        "Δ = shift_NF(β) − α_shift(I) against the exact LP duality gap: the "
        "former part 2, |Δ| ≤ gap, fails wherever Δ ≠ 0. Per AGENTS.md "
        "§LP/SDP duals, the witness emits BOTH primal and dual fields."
    )
    builder.set_content_block("conj:confinement-nf-structure-forcing")
    builder.add_caveat(
        "Conjectural — no Lean proof attempted at this step. The witness "
        "compares predicted vs observed NF support across a small bench "
        "of compound braids. The Frobenius Gram is taken diagonal "
        "(G_{λμ} = δ_{λμ} dim V_λ), reflecting the orthogonality of "
        "irreducible Markov channels — a simplification of the full "
        "non-diagonal G that would arise from a non-trivial inner product."
    )

    # Test bench: at most n=4 to keep the LP small (24 partitions of S_4
    # would push too far; we use partitions of n).
    cases: List[Tuple[str, int, List[int], List[int], List[int]]] = [
        # (label, n, β₁, I, β₂)
        ("n3_id_cyc1_id",    3, [],        cyclic_coxeter_word(3, 1), []),
        ("n3_s1_cyc1_s1",    3, [1],       cyclic_coxeter_word(3, 1), [1]),
        ("n3_s2_cyc2_s1",    3, [2],       cyclic_coxeter_word(3, 2), [1]),
        ("n4_id_cyc1_id",    4, [],        cyclic_coxeter_word(4, 1), []),
        ("n4_s1_cyc1_s2",    4, [1],       cyclic_coxeter_word(4, 1), [2]),
        ("n4_s1s2_cyc1_s3",  4, [1, 2],    cyclic_coxeter_word(4, 1), [3]),
    ]

    rows: List[Dict[str, object]] = []
    print("=" * 78)
    print(" LP confinement → NF-structure forcing — probe")
    print("=" * 78)

    for (label, n, beta1, I, beta2) in cases:
        compound = compose_words(beta1, I, compose_words(beta2))
        # NB: the compound word is unreduced; shift_full uses ρ_λ which is
        # well-defined on the formal product (Hecke relations hold in ρ_λ).
        compound_pole, compound_lam = shift_full(compound, n)
        if I:
            I_pole, I_lam = shift_full(I, n)
        else:
            I_pole, I_lam = 0, tuple([1] * n)

        # Build LP
        parts = [tuple(p) for p in partitions_of(n)]
        d = len(parts)
        traces = markov_trace_per_irrep(compound, n, q0_sp)
        # Use NEGATIVE trace as LP cost so that LARGE-trace channels
        # are favoured (minimisation → maximum). Sign choice does not
        # affect the active-set semantics.
        t_lp = [-traces[lam] for lam in parts]
        # Diagonal Frobenius Gram (irreducible orthogonality).
        # dim V_λ from the seminormal construction:
        dims_q1: List[int] = []
        for lam in parts:
            _, dim = build_seminormal_matrices_sym(lam)
            dims_q1.append(int(dim))
        # Positive diagonal Frobenius Gram diag(dim V_λ), net target
        # Σ dim / 2. With a positive diagonal Gram the operator-selection LP
        # is closed form (exact_lp.simplex_lp_min): all mass on argmin t,
        # dual y0 = min t, y_λ = (t_λ − y0)/dim_λ; certificate checked
        # exactly over Q. Replaces the clarabel-MPFR solve (bean qou-wqm3).
        n_target = Fraction(sum(dims_q1), 2)
        result = as_lp_dual_result(
            simplex_lp_min(t_lp, n_target, g=[Fraction(x) for x in dims_q1]),
            backend="closed-form (exact_lp.simplex_lp_min, exact over Q)",
        )
        if not result.certified:
            raise RuntimeError(f"LP certificate failed: {result.certificate}")
        # Ensure active_set is consistent with y_star on diagonal G (bean qou-ff4b).
        active_indices = list(result.active_set)
        if not active_indices and result.y_star:
            ymax = max(abs(y) for y in result.y_star)
            y0_abs = abs(result.y0_star)
            if ymax > 1e-8 * max(y0_abs, 1.0):
                active_indices = [i for i, y in enumerate(result.y_star) if abs(y) > 1e-8 * ymax]
        # active_set indexed against partition list `parts`
        active_lambdas = [list(parts[i]) for i in active_indices]
        confinement_holds = bool(len(active_indices) < d)
        # Did the maximizer of compound's pole order land in the active set?
        maximizer_in_active = list(compound_lam) in active_lambdas

        delta_observed = compound_pole - I_pole
        # Gap test, exact (bean qou-cj05, owner card 2026-12-31 "A Drop part 2"):
        # the conjecture's old part 2 asserted |Δ| ≤ duality_gap. The gap is an
        # exact rational here. The previous test compared |Δ| with
        # max(gap bound, ℓ(β₁)+ℓ(β₂)), so it could never fail.
        delta_within_gap = abs(delta_observed) <= abs(Fraction(result.duality_gap))
        # Observed pattern, reported, not asserted: Δ = ℓ(β₁)+ℓ(β₂) and
        # pole order = word length.
        delta_equals_outer_length = delta_observed == len(beta1) + len(beta2)
        pole_equals_length = compound_pole == len(compound)

        row = {
            "label": label,
            "n": n,
            "beta1_word": beta1,
            "I_word": I,
            "beta2_word": beta2,
            "compound_word": compound,
            "compound_pole": int(compound_pole),
            "compound_maximizer_lambda": list(compound_lam),
            "I_pole": int(I_pole),
            "I_maximizer_lambda": list(I_lam),
            "delta_observed": int(delta_observed),
            "active_set_partitions": active_lambdas,
            "active_set_size": len(active_indices),
            "n_factorial": int(math.factorial(n)),
            "confinement_holds": confinement_holds,
            "maximizer_in_active_set": maximizer_in_active,
            "delta_within_gap": delta_within_gap,
            "delta_equals_outer_length": delta_equals_outer_length,
            "pole_equals_length": pole_equals_length,
            # Required by AGENTS.md §LP/SDP duals
            "lp_x_star": result.x_star,
            "lp_y0_star": result.y0_star,
            "lp_y_star": result.y_star,
            "lp_active_set_indices": active_indices,
            "lp_primal_obj": result.primal_obj,
            "lp_dual_obj": result.dual_obj,
            "lp_duality_gap": result.duality_gap,
            "lp_feasible": result.feasible,
            # Solver, precision, and the full-precision decimals behind the
            # f64 fields above, under both the row's `lp_` prefix and a
            # nested copy the summary block below re-emits.
            **{f"lp_{k}": v for k, v in provenance(result).items()},
            "lp_provenance": provenance(result),
        }
        rows.append(row)

        print(
            f"  [{label}] n={n}  ℓ(β)={len(compound)}  pole(β)={compound_pole} "
            f"on {compound_lam}  α_shift(I)={I_pole} on {I_lam}  Δ={delta_observed}"
        )
        print(
            f"           |A|={len(result.active_set)}/{d}  conf={confinement_holds}  "
            f"max∈A={maximizer_in_active}  gap={result.duality_gap:.3e}"
        )

    builder.add_data("compounds", f64_repr_strings(rows))
    builder.add_data("q0", str(q0))
    # Required-by-CLAUDE-§LP/SDP-duals top-level summary fields
    builder.add_data("lp_dual_emitted", True)
    builder.add_data(
        "lp_dual_summary",
        f64_repr_strings([
            {
                "label": r["label"],
                "y0_star": r["lp_y0_star"],
                "y_star": r["lp_y_star"],
                "active_set": r["lp_active_set_indices"],
                "primal_obj": r["lp_primal_obj"],
                "dual_obj": r["lp_dual_obj"],
                "duality_gap": r["lp_duality_gap"],
                # Solver, precision, and full-precision decimals for the row.
                **r.get("lp_provenance", {}),
            }
            for r in rows
        ]),
    )

    # Assertions
    builder.add_assertion(
        name="all_compounds_feasible",
        computed=int(all(r["lp_feasible"] for r in rows)),
        expected=1,
    )
    builder.add_assertion(
        name="confinement_holds_all",
        computed=int(all(r["confinement_holds"] for r in rows)),
        expected=1,
    )
    builder.add_assertion(
        name="lp_duality_gap_small_all",
        computed=float(max(r["lp_duality_gap"] for r in rows)),  # float64-ok: LP duality gap assertion
        expected=0.0,
        tolerance=1e-4,  # float64-ok: LP duality gap assertion tolerance
    )
    # Maximizer-in-active is the conjecture's remaining claim; reported,
    # not gated (the witness probes, it does not prove).
    n_max_in_active = sum(1 for r in rows if r["maximizer_in_active_set"])
    builder.add_data("n_compounds_total", len(rows))
    builder.add_data("n_compounds_maximizer_in_active", n_max_in_active)
    # The retired shift bound |Δ| ≤ duality_gap, tested honestly: it holds
    # only where Δ = 0.
    builder.add_data("n_compounds_delta_within_gap",
                     sum(1 for r in rows if r["delta_within_gap"]))
    builder.add_data("n_compounds_delta_equals_outer_length",
                     sum(1 for r in rows if r["delta_equals_outer_length"]))
    builder.add_data("n_compounds_pole_equals_length",
                     sum(1 for r in rows if r["pole_equals_length"]))

    out = builder.save()
    print(f"\n  → maximizer-in-active: {n_max_in_active}/{len(rows)} compounds")
    print(f"\nWitness written: {out}")
    print(f"All passed: {all(a.passed for a in builder.assertions)}")


def _selftest() -> int:
    """Fast self-test (bean qou-ff4b): verify `lp-confinement-nf-forcing.witness.json`
    passes `verify_dual_present` with zero inconsistent active_set records."""
    from lp_dual_solver import verify_dual_present
    wpath = HERE / "lp-confinement-nf-forcing.witness.json"
    res = verify_dual_present(wpath)
    assert res["ok"] is True, res
    assert res["missing"] == [], res["missing"]
    assert res["inconsistent"] == [], res["inconsistent"]
    print("self-test: ok (lp-confinement-nf-forcing.witness.json passes verify_dual_present)")
    return 0


if __name__ == "__main__":
    if "--self-test" in sys.argv or "--selftest" in sys.argv:
        raise SystemExit(_selftest())
    main()
