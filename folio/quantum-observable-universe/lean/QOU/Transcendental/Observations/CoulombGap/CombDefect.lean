import QOU.Transcendental.Observations.CoulombGap.SDefect

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# CoulombGap: `comb_defect`

One archimedean statement of `QOU.Transcendental.Observations.CoulombGap`.

Archimedean step: T3 comb_defect
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombGap

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- `∑ a_n S_n`. -/
noncomputable def comb (ℓ : ℕ) (β κ : ℝ) {q : ℝ} (hq : 0 < q) (F : Finset ℕ) (a : ℕ → ℂ) :
    formSpace ℓ β κ := ∑ n ∈ F, a n • lagState ℓ β κ hq n

theorem comb_defect (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (F : Finset ℕ) (a a' : ℕ → ℂ) :
    ⟪comb ℓ β κ hq F a',
        comb ℓ β κ hq F a - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) (comb ℓ β κ hq F a)⟫
      = ∑ n ∈ F, (starRingEnd ℂ) (a' n) * a n * ((defect ℓ β q n * radWt ℓ hq n : ℝ) : ℂ) := by
  have e : comb ℓ β κ hq F a - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) (comb ℓ β κ hq F a)
      = ∑ n ∈ F, a n • (lagState ℓ β κ hq n
          - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) (lagState ℓ β κ hq n)) := by
    simp only [comb, map_sum, map_smul, Finset.smul_sum, smul_sub, Finset.sum_sub_distrib]
    congr 1
    exact Finset.sum_congr rfl fun n _ => smul_comm _ _ _
  rw [e, comb, sum_inner]
  refine Finset.sum_congr rfl fun m hm => ?_
  rw [inner_smul_left, inner_sum]
  simp only [inner_smul_right, S_defect hκ hq, mul_ite, mul_zero]
  rw [Finset.sum_ite_eq F m, if_pos hm]
  ring

end QOU.Transcendental.Observations.CoulombGap
