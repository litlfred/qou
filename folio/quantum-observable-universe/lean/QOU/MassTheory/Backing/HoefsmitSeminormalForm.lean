import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.FinCases

/-!
# Partial backing for `prop:hoefsmit-seminormal-form`

**Partial.** This file proves only the local (one-generator) content of the
seminormal form: for an axial distance `ρ`, write `x = q^{-2ρ}` (so `x⁻¹ = q^{2ρ}`)
and `a_ρ = h/(1 − x)`, `a_{−ρ} = h/(1 − x⁻¹)`, `h = q − q⁻¹`. Then

* `a_ρ + a_{−ρ} = h`, and
* every `2 × 2` block `[[a_ρ, b], [c, a_{−ρ}]]` with `b·c = a_ρ a_{−ρ} + 1` (the
  statement's `b = √(a_ρ a_{−ρ} + 1)` is the case `b = c`) satisfies the Hecke
  relation `M² = h·M + 1`;
* the `1 × 1` entries `q` (same row) and `−q⁻¹` (same column) satisfy it too.

The braid relation, and the claim that these matrices assemble into a
representation of `H_n(q)` on standard Young tableaux of every shape `λ`, are
NOT proved here (no SYT/content infrastructure); that part is Hoefsmit's theorem
[hoefsmit1974].
-/

namespace QOU.MassTheory.Backing.HoefsmitSeminormalForm

open Matrix

variable {R : Type*} [CommRing R]

/-- **Partial `prop:hoefsmit-seminormal-form`**: the `2 × 2` seminormal block and
the `1 × 1` entries satisfy the Hecke relation `σ² = hσ + 1`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hoefsmit-seminormal-form.md
theorem hoefsmit_block_hecke (q qi x xi d d' b c : R) (hq : q * qi = 1) (hx : x * xi = 1)
    (hd : (1 - x) * d = 1) (hd' : (1 - xi) * d' = 1)
    (hbc : b * c = (q - qi) * d * ((q - qi) * d') + 1) :
    (q - qi) * d + (q - qi) * d' = q - qi ∧
    !![(q - qi) * d, b; c, (q - qi) * d'] * !![(q - qi) * d, b; c, (q - qi) * d']
      = (q - qi) • !![(q - qi) * d, b; c, (q - qi) * d'] + 1 ∧
    q * q = (q - qi) * q + 1 ∧ (-qi) * (-qi) = (q - qi) * (-qi) + 1 := by
  have hsum : d + d' = 1 := by grind
  refine ⟨by grind, ?_, by grind, by grind⟩
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two] <;> grind

end QOU.MassTheory.Backing.HoefsmitSeminormalForm
