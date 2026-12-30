import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
-- Imports the parent block's content (CanonicalMarkovWeightsH3 class,
-- delta_tau_M_canonical, chi_block_*, chi_blocks_have_q2_minus_1_factor).
-- Resolves via the Lake-tree mirror at
-- `folio/quantum-observable-universe/lean/QOU/BraidKnot/QBetaPerBlockChiClosedForms.lean`
-- (added in this PR alongside the conditional theorem).
import QOU.BraidsAndKnots.QBetaPerBlockChiClosedForms

/-!
# QOU.BraidKnot.DeltaTauMCanonicalConditional

**Conditional theorem (§3b-cond, AGENTS.md):** Under the
`CanonicalMarkovWeightsH3` class hypothesis, the canonical
$\Delta\tau_M^{\text{can}}(q) = \sum_\lambda y_\lambda(q) \cdot \chi_\lambda(q)$
factors $(q^2 - 1)$ for $q > 0$.

The block is a rigorous conditional consequence of the per-block
$\chi_\lambda$ closed-form theorems landed in
`qbeta-per-block-chi-closed-forms.lean` (PR #1764). The weights
enter through `CanonicalMarkovWeightsH3`. That the closed forms are the
characters of `Δ_{T_β}` is `conj:qbeta-per-block-chi-closed-forms` and is
not used here.

LaTeX label: `prop:qbeta-delta-tau-canonical-conditional-q2-minus-1-factor`

## Dependency

This file imports `QOU.BraidKnot.QBetaPerBlockChiClosedForms` from
the parent block's Lake-tree mirror, which provides:

- `CanonicalMarkovWeightsH3` class
- `delta_tau_M_canonical` conditional def
- `chi_block_3 / chi_block_21 / chi_block_111` defs
- `chi_blocks_have_q2_minus_1_factor` theorem

## References

- [hoefsmit1974] seminormal representation matrices for H_3
- [wenzl1988] Hecke-algebra subfactors (Markov-trace weights y_λ)
- Witness: `qbeta-per-block-paper-closed-forms.witness.json`
-/

namespace QOU.BraidKnot

/-- The cofactor of `chi_block_3`: `P_(3) = -(q² + 1)² / (4q)`. -/
noncomputable def cofactor_3 (q : ℝ) : ℝ := -(q^2 + 1)^2 / (4 * q)

/-- The cofactor of `chi_block_21`. -/
noncomputable def cofactor_21 (q : ℝ) : ℝ :=
  (q^4 + 1) * (2*q^12 - 5*q^10 + 5*q^8 - 5*q^6 + 5*q^4 - 5*q^2 + 2) / (4 * q^9)

/-- The cofactor of `chi_block_111`: `P_(1,1,1) = -(q² + 1)² / (4q⁵)`. -/
noncomputable def cofactor_111 (q : ℝ) : ℝ := -(q^2 + 1)^2 / (4 * q^5)

/-- **The factorisation with its explicit cofactor.**
`Δtr_M^can(q) = (q² - 1) · (y₃ P₃ + y₂₁ P₂₁ + y₁₁₁ P₁₁₁)(q)` for `q > 0`. -/
theorem delta_tau_M_canonical_eq_factor
    [w : CanonicalMarkovWeightsH3] (q : ℝ) (_hq : 0 < q) :
    delta_tau_M_canonical q
      = (q^2 - 1) * (w.y3 q * cofactor_3 q + w.y21 q * cofactor_21 q
          + w.y111 q * cofactor_111 q) := by
  unfold delta_tau_M_canonical chi_block_3 chi_block_21 chi_block_111
    cofactor_3 cofactor_21 cofactor_111
  ring

/-- **Theorem (conditional on `CanonicalMarkovWeightsH3`,
§3b-cond pattern).** The canonical $\Delta\tau_M$ factors $(q^2 - 1)$
for any $q > 0$.

**Proof.** `delta_tau_M_canonical_eq_factor` gives the cofactor
$P^{\text{can}}(q) = y_3(q) P_3(q) + y_{21}(q) P_{21}(q) + y_{111}(q) P_{111}(q)$.

This is fully verified by Lean modulo the single class instance —
the §3b-cond conditional rigour pattern. -/
theorem delta_tau_M_canonical_has_q2_minus_1_factor
    [w : CanonicalMarkovWeightsH3] (q : ℝ) (hq : 0 < q) :
    ∃ P : ℝ, delta_tau_M_canonical q = (q^2 - 1) * P := by
  exact ⟨_, delta_tau_M_canonical_eq_factor q hq⟩

/-- **Corollary (vanishing at q = 1 from the factorisation).** As an
immediate consequence of the factorisation,
$\Delta\tau_M^{\text{can}}(1) = 0$.

This is the same vanishing already proved as
`delta_tau_M_canonical_vanish_at_one` in the parent block; we restate
it here as a corollary of the factorisation to make the structural
connection explicit. -/
theorem delta_tau_M_canonical_vanish_at_one_via_factor
    [CanonicalMarkovWeightsH3] :
    delta_tau_M_canonical 1 = 0 := by
  obtain ⟨P, hP⟩ := delta_tau_M_canonical_has_q2_minus_1_factor 1 one_pos
  rw [hP]; ring

end QOU.BraidKnot
