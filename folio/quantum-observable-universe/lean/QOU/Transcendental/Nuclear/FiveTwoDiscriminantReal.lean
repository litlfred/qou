/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.FiveTwoDiscriminant
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.Complex.Basic

/-!
# Unit-Circle Root of the GGM `5₂` Deformed Discriminant (Archimedean Companion)

Applies the intermediate value theorem to `Q` on `(-2, -1)` and lifts the root `u` to the unit
circle via `onCircle u = ⟨u / 2, √(1 - u² / 4)⟩`, proving `exists_unit_circle_disc_zero`
(`epic qou-dk7p`).
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.FiveTwoDiscriminant

theorem Q_continuous : Continuous Q := by
  unfold Q; fun_prop

/-- **`Q` has a real root in `(−2,−1)`.** -/
theorem exists_root_Q : ∃ u : ℝ, u ∈ Set.Ioo (-2 : ℝ) (-1) ∧ Q u = 0 := by
  have hmem : (0 : ℝ) ∈ Set.Ioo (Q (-1)) (Q (-2)) := by
    rw [Q_neg_one, Q_neg_two]; constructor <;> norm_num
  obtain ⟨u, hu, hqu⟩ :=
    intermediate_value_Ioo' (by norm_num : (-2 : ℝ) ≤ -1) Q_continuous.continuousOn hmem
  exact ⟨u, hu, hqu⟩

/-- The unit-circle point with `x + 1/x = u`. -/
noncomputable def onCircle (u : ℝ) : ℂ := ⟨u / 2, Real.sqrt (1 - u ^ 2 / 4)⟩

theorem normSq_onCircle {u : ℝ} (h2 : -2 ≤ u) (h2' : u ≤ 2) :
    Complex.normSq (onCircle u) = 1 := by
  have hnn : (0 : ℝ) ≤ 1 - u ^ 2 / 4 := by nlinarith
  simp only [onCircle, Complex.normSq_mk]
  rw [Real.mul_self_sqrt hnn]
  ring

theorem norm_onCircle {u : ℝ} (h2 : -2 ≤ u) (h2' : u ≤ 2) : ‖onCircle u‖ = 1 := by
  have h := normSq_onCircle h2 h2'
  have : ‖onCircle u‖ ^ 2 = 1 := by
    rw [← Complex.normSq_eq_norm_sq]
    exact h
  nlinarith [norm_nonneg (onCircle u), this]

theorem onCircle_ne_zero {u : ℝ} (h2 : -2 ≤ u) (h2' : u ≤ 2) : onCircle u ≠ 0 := by
  intro h
  have := norm_onCircle h2 h2'
  rw [h] at this
  simp at this

/-- `x + 1/x = u` at the circle point. -/
theorem onCircle_add_inv {u : ℝ} (h2 : -2 ≤ u) (h2' : u ≤ 2) :
    onCircle u + 1 / onCircle u = (u : ℂ) := by
  have hne := onCircle_ne_zero h2 h2'
  have hsq : onCircle u * (starRingEnd ℂ) (onCircle u) = 1 := by
    rw [Complex.mul_conj]
    exact_mod_cast congrArg (fun r : ℝ => (r : ℂ)) (normSq_onCircle h2 h2')
  have hinv : 1 / onCircle u = (starRingEnd ℂ) (onCircle u) := by
    field_simp
    linear_combination -hsq
  rw [hinv]
  simp only [onCircle, Complex.ext_iff, Complex.add_re, Complex.add_im, Complex.conj_re,
    Complex.conj_im, Complex.ofReal_re, Complex.ofReal_im]
  constructor <;> ring

/-- **The refutation.** There is a point of the unit circle at which the GGM
curve's discriminant vanishes. -/
theorem exists_unit_circle_disc_zero : ∃ x : ℂ, ‖x‖ = 1 ∧ disc x = 0 := by
  obtain ⟨u, hu, hqu⟩ := exists_root_Q
  have h2 : (-2 : ℝ) ≤ u := le_of_lt hu.1
  have h2' : u ≤ 2 := by linarith [hu.2]
  refine ⟨onCircle u, norm_onCircle h2 h2', ?_⟩
  rw [disc_eq_Q (onCircle_ne_zero h2 h2'), onCircle_add_inv h2 h2', Qc_ofReal, hqu]
  simp

end QOU.QBeta.FiveTwoDiscriminant
