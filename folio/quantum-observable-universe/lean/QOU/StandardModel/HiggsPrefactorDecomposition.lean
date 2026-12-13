/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import QOU.StandardModel.HiggsPlancherelAndSpectralTrace

/-!
# The prefactor `1/6` of `6 m_H = [3]_q v`: what is forced and what is a premise

Issue #14072 (thread "Derive Higgs prefactor and weak-scale integer").

`HiggsPlancherelAndCriticalityClass.six_mHPl_eq` states `6 m_H = [3]_q v`. This file splits the
`6` into `2 · 3` and records, sorry-free, what each factor rests on.

1. **The `3` is the arithmetic mean on `V₁`.** `[3]_q = q² + 1 + q⁻²` is the trace of the pivotal
   element on the spin-one module, whose eigenvalues are `q², 1, q⁻²`; `[3]_q / 3` is their
   arithmetic mean. Named choice N18 (the trace is linear on the Grothendieck ring) selects the
   arithmetic mean among power means, exactly as it selects `[2]_q / 2` on the doublet for the
   electroweak tree. So the `3` is forced **once the Higgs mass is read on `V₁`**
   (`six_mH_iff_half_mean`).
2. **The channel `V₁` is not the corpus's Higgs representation.** N12/N42 put the Higgs scalar in
   the doublet `V` (spin `1/2`). On `V` the same rule gives `4 m_H = [2]_q v`, and the two
   readings differ for every `q` with `[2]_q ≠ 2`:
   `2 [3]_q - 3 [2]_q = (2 [2]_q + 1) ([2]_q - 2)` (`two_qDim3_sub_three_qDim2`,
   `spinOne_ne_doublet_reading`). Choosing `V₁` (the adjoint part of `V ⊗ V*`) is a premise.
3. **The `2` is the classical point.** At `q = 1` the relation is `2 m_H = v`, i.e. `8 λ = 1`
   (`classical_point_forces_lambda_eighth`). Read as Bogomol'nyi criticality `m_H = m_W` with
   `2 m_W = g v`, it forces `g = 1` (`bogomolnyi_reading_forces_unit_coupling`); the weak coupling
   is not `1` (comparison only, not used here), so that reading does not supply the `2`.
   No proved result in the corpus fixes it: it is a premise.

`HiggsPrefactorPremises` carries the two premises (channel and classical point) as fields with
the N18 mean, and `higgsPrefactorPremises_six_mH` shows they give exactly
`HiggsPlancherelAndCriticalityClass.six_mHPl_eq`. No global instance; the integer witness at the
classical point is a theorem, not an instance.

Ring-first (§7c): everything is over `[CommRing R]`, with `[IsDomain R] [CharZero R]` only where a
factor `3` or `v` is cancelled.

-- Ref: [leitner2026] appendix-standard-model/higgs-plancherel-and-spectral-quartic
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsPrefactorDecomposition

open QOU.StandardModel.HiggsPlancherelAndSpectralTrace (qDimSpin1 qDimSpinHalf)

section CommRingCore

variable {R : Type*} [CommRing R]

/-- `[3]_q` is the sum of the pivotal eigenvalues `q², 1, q⁻²` on `V₁`. -/
theorem qDimSpin1_eq_pivotal_trace (q q_inv : R) :
    qDimSpin1 q q_inv = q ^ 2 + 1 + q_inv ^ 2 := rfl

/-- **Spin one against the doublet.** `2 [3]_q - 3 [2]_q = (2 [2]_q + 1)([2]_q - 2)`. -/
theorem two_qDim3_sub_three_qDim2 (q q_inv : R) (hq : q * q_inv = 1) :
    2 * qDimSpin1 q q_inv - 3 * qDimSpinHalf q q_inv =
      (2 * qDimSpinHalf q q_inv + 1) * (qDimSpinHalf q q_inv - 2) := by
  unfold qDimSpin1 qDimSpinHalf
  linear_combination (-4 : R) * hq

/-- `[2]_q - 2 = q_inv · (q - 1)²`: the doublet mean differs from `1` exactly off `q = 1`. -/
theorem qDim2_sub_two (q q_inv : R) (hq : q * q_inv = 1) :
    qDimSpinHalf q q_inv - 2 = q_inv * (q - 1) ^ 2 := by
  unfold qDimSpinHalf
  linear_combination (2 - q) * hq

/-- The `N18` reading on `V₁` gives the shipped relation: if `3 μ = [3]_q` and `2 m = μ v`,
then `6 m = [3]_q v`. -/
theorem six_mH_of_half_mean (q q_inv v m μ : R)
    (hμ : 3 * μ = qDimSpin1 q q_inv) (hm : 2 * m = μ * v) :
    6 * m = qDimSpin1 q q_inv * v := by
  linear_combination 3 * hm + v * hμ

end CommRingCore

section DomainCore

variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R]

/-- Conversely, over a characteristic-zero domain, `6 m = [3]_q v` with `3 μ = [3]_q` is
`2 m = μ v`: the `6` is `2 · 3` with the `3` the `V₁` mean. -/
theorem six_mH_iff_half_mean (q q_inv v m μ : R) (hμ : 3 * μ = qDimSpin1 q q_inv) :
    6 * m = qDimSpin1 q q_inv * v ↔ 2 * m = μ * v := by
  constructor
  · intro h
    have h3 : (3 : R) * (2 * m - μ * v) = 0 := by linear_combination h - v * hμ
    rcases mul_eq_zero.mp h3 with h0 | h0
    · exact absurd h0 (by norm_num)
    · linear_combination h0
  · exact six_mH_of_half_mean q q_inv v m μ hμ

/-- **The spin-one and doublet readings differ.** If `6 m = [3]_q v` and `4 m = [2]_q v` with
`v ≠ 0`, then `[2]_q = 2` or `2 [2]_q + 1 = 0`; so for `q` off those two values the corpus's
doublet reading and the shipped spin-one reading cannot both hold. -/
theorem spinOne_ne_doublet_reading (q q_inv v m : R) (hq : q * q_inv = 1) (hv : v ≠ 0)
    (h1 : 6 * m = qDimSpin1 q q_inv * v) (hhalf : 4 * m = qDimSpinHalf q q_inv * v) :
    qDimSpinHalf q q_inv = 2 ∨ 2 * qDimSpinHalf q q_inv + 1 = 0 := by
  have key : (2 * qDimSpinHalf q q_inv + 1) * (qDimSpinHalf q q_inv - 2) * v = 0 := by
    rw [← two_qDim3_sub_three_qDim2 q q_inv hq]
    linear_combination (-2 : R) * h1 + 3 * hhalf
  rcases mul_eq_zero.mp key with h | h
  · rcases mul_eq_zero.mp h with h' | h'
    · exact Or.inr h'
    · exact Or.inl (by linear_combination h')
  · exact absurd h hv

/-- **Classical point.** At `q = q_inv = 1`, `6 m = [3] v` and `m² = 2 λ v²` with `v ≠ 0` force
`2 m = v` and `8 λ = 1`. -/
theorem classical_point_forces_lambda_eighth (v m twoLambda : R) (hv : v ≠ 0)
    (h1 : 6 * m = qDimSpin1 (1 : R) 1 * v) (hlam : m ^ 2 = twoLambda * v ^ 2) :
    2 * m = v ∧ 4 * twoLambda = 1 := by
  have h3 : qDimSpin1 (1 : R) 1 = 3 := by unfold qDimSpin1; norm_num
  rw [h3] at h1
  have h2m : 2 * m = v := by
    have : (3 : R) * (2 * m - v) = 0 := by linear_combination h1
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 (by norm_num)
    · linear_combination h0
  refine ⟨h2m, ?_⟩
  have hv2 : v ^ 2 ≠ 0 := pow_ne_zero 2 hv
  have : (4 * twoLambda - 1) * v ^ 2 = 0 := by
    linear_combination 4 * hlam.symm + (2 * m + v) * h2m
  rcases mul_eq_zero.mp this with h0 | h0
  · linear_combination h0
  · exact absurd h0 hv2

/-- **Bogomol'nyi reading of the classical `2`.** If `2 m_H = v`, `2 m_W = g v` and `m_H = m_W`
with `v ≠ 0`, then `g = 1`. -/
omit [CharZero R] in
theorem bogomolnyi_reading_forces_unit_coupling (v mH mW g : R) (hv : v ≠ 0)
    (hH : 2 * mH = v) (hW : 2 * mW = g * v) (hcrit : mH = mW) : g = 1 := by
  have : (g - 1) * v = 0 := by linear_combination -hW + hH - 2 * hcrit
  rcases mul_eq_zero.mp this with h | h
  · linear_combination h
  · exact absurd h hv

end DomainCore

section PremiseCarrier

/-- **The two premises behind `1/6`** (`§3b-cond`, no global instance). Fields:
* `q_mul_inv`: `q · q⁻¹ = 1`;
* `channel_mean`: the Higgs mass reads the arithmetic (N18) mean `μ` of the pivotal eigenvalues
  on the spin-one module `V₁`, `3 μ = [3]_q` — the channel premise (the corpus puts the scalar in
  the doublet, where the mean would be `[2]_q / 2`);
* `classical_half`: the classical-point premise `2 m_H = μ v`, i.e. `m_H = v/2` at `q = 1`. -/
class HiggsPrefactorPremises {R : Type*} [CommRing R] (q q_inv v mH μ : R) : Prop where
  q_mul_inv : q * q_inv = 1
  channel_mean : 3 * μ = qDimSpin1 q q_inv
  classical_half : 2 * mH = μ * v

/-- The premises give exactly the `six_mHPl_eq` field of `HiggsPlancherelAndCriticalityClass`. -/
theorem higgsPrefactorPremises_six_mH {R : Type*} [CommRing R] (q q_inv v mH μ : R)
    [inst : HiggsPrefactorPremises q q_inv v mH μ] :
    6 * mH = qDimSpin1 q q_inv * v :=
  six_mH_of_half_mean q q_inv v mH μ inst.channel_mean inst.classical_half

/-- Non-vacuity at the classical point `q = 1` over `ℤ` (`μ = 1`, `v = 2`, `m_H = 1`); a
theorem, not an instance. -/
theorem higgsPrefactorPremises_nonvacuous_int : HiggsPrefactorPremises (1 : ℤ) 1 2 1 1 :=
  { q_mul_inv := by norm_num
    channel_mean := by simp [qDimSpin1]
    classical_half := by norm_num }

end PremiseCarrier

end QOU.StandardModel.HiggsPrefactorDecomposition
