import Mathlib.Tactic

/-!
# Form C two-loop structure: the algebraic part

Split out of `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` (per-theorem drain, issue
#11909): the θ-graph Symanzik identity and the closed-path counting of the q-walk. Both are
algebraic (a ring identity; list products and zpow). Names and namespace are unchanged.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

/-- The θ (sunset) graph: loop matrix `[[t₁+t₃, t₃], [t₃, t₂+t₃]]`, first Symanzik
polynomial `t₁t₂ + t₁t₃ + t₂t₃` (sum over spanning trees). -/
theorem theta_symanzik (t₁ t₂ t₃ : ℝ) :
    (t₁ + t₃) * (t₂ + t₃) - t₃ ^ 2 = t₁ * t₂ + t₁ * t₃ + t₂ * t₃ := by ring

/-! ## §3 (ii) The q-walk enters closed loops only through its rate -/

/-- Weight of one step: `q` up (`true`), `q⁻¹` down (`false`). -/
noncomputable def stepWeight (q : ℝ) (b : Bool) : ℝ := if b then q else q⁻¹

/-- Displacement of one step. -/
def stepDisp (b : Bool) : ℤ := if b then 1 else -1

/-- Weight of a path. -/
noncomputable def pathWeight (q : ℝ) (l : List Bool) : ℝ := (l.map (stepWeight q)).prod

/-- Displacement of a path. -/
def displacement (l : List Bool) : ℤ := (l.map stepDisp).sum

/-- **A path's weight is `q` to its displacement.** -/
theorem pathWeight_eq_zpow {q : ℝ} (hq : q ≠ 0) (l : List Bool) :
    pathWeight q l = q ^ displacement l := by
  induction l with
  | nil => simp [pathWeight, displacement]
  | cons b l ih =>
    have e1 : pathWeight q (b :: l) = stepWeight q b * pathWeight q l := by
      simp [pathWeight]
    have e2 : displacement (b :: l) = stepDisp b + displacement l := by
      simp [displacement]
    rw [e1, e2, ih, zpow_add₀ hq]
    cases b <;> simp [stepWeight, stepDisp]

/-- **Closed paths have weight `1`.** -/
theorem closedPath_weight_one {q : ℝ} (hq : q ≠ 0) {l : List Bool}
    (hl : displacement l = 0) : pathWeight q l = 1 := by
  rw [pathWeight_eq_zpow hq, hl, zpow_zero]

/-- **A sum over closed paths is a `q`-free count.** -/
theorem closedPaths_sum_card {q : ℝ} (hq : q ≠ 0) (S : Finset (List Bool))
    (hS : ∀ l ∈ S, displacement l = 0) :
    ∑ l ∈ S, pathWeight q l = S.card := by
  rw [Finset.sum_congr rfl (fun l hl => closedPath_weight_one hq (hS l hl))]
  simp

/-- The one-step total rate is `[2]_q = q + q⁻¹`. -/
theorem oneStep_rate (q : ℝ) : stepWeight q true + stepWeight q false = q + q⁻¹ := by
  simp [stepWeight]

end FormCTwoLoopStructure
end QOU.Archimedean
