import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.SubdivideLastFacts

/-!
# `PLDeltaMove`, step 8 of 12: `deltaPsi_reparam`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 deltaPsi_reparam
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}
namespace Polygon
variable (P : Polygon ℝ E)

end Polygon

/-! ### The reparametrization of the Δ-move -/

/-- The unit map: the first `n` pieces are squeezed to `n` of `n + 2`, the closing piece is
stretched over the last two. -/
noncomputable def deltaPsi (n : ℕ) (s : ℝ) : ℝ :=
  max ((n + 1) * s) (2 * (n + 1) * s - n) / (n + 2)

lemma deltaPsi_reparam (n : ℕ) :
    OrientedReparam (fun t => t + (deltaPsi n (Int.fract t) - Int.fract t)) := by
  have hn : (0 : ℝ) < n + 2 := by positivity
  apply OrientedReparam.ofUnit
  · unfold deltaPsi
    exact ((continuous_const.mul continuous_id).max
      ((continuous_const.mul continuous_id).sub continuous_const)).div_const _
  · intro s t hst
    unfold deltaPsi
    apply div_lt_div_of_pos_right _ hn
    have h1 : (n + 1 : ℝ) * s < (n + 1) * t := by
      have : (0 : ℝ) < n + 1 := by positivity
      nlinarith
    exact max_lt (lt_max_of_lt_left h1) (lt_max_of_lt_right (by linarith))
  · unfold deltaPsi
    rw [max_eq_left (by simp)]
    simp
  · unfold deltaPsi
    rw [max_eq_right (by linarith), div_eq_one_iff_eq hn.ne']
    ring
end QOU.MathlibExt.PL
