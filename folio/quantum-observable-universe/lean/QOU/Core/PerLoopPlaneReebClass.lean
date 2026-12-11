import Mathlib.Tactic

/-!
# The Reeb-plane hypothesis class and its agreement with the fibre-line hypothesis

Moved out of `QOU.Transcendental.MassTheory.PerLoopPlaneReeb` by the per-theorem strangler
(names and namespace unchanged): the hypothesis class `PerLoopPlaneReeb` (two real equations,
no instance) and the real-field fact that it meets the fibre-line weights only at `q = 1`.
-/

namespace QOU.Archimedean
namespace PerLoopPlane

/-- **Hypothesis (no instance).** The per-loop plane is a Reeb plane: its angular axis is the
Reeb circle, which carries weight `1` in the corpus q-Laplacian, and its radial axis is not
rescaled. -/
class PerLoopPlaneReeb (wAngle wRadial : ℝ) : Prop where
  angle_is_reeb_weight : wAngle = 1
  radial_unrescaled : wRadial = 1

/-- The two hypotheses agree only at `q = 1` (for `q > 0`). -/
theorem reeb_fibreLine_agree_iff {q : ℝ} (hq : 0 < q) :
    PerLoopPlaneReeb 1 (q⁻¹ ^ 2) ↔ q = 1 := by
  constructor
  · intro h
    have h2 := h.radial_unrescaled
    have : q ^ 2 = 1 := by
      have hq0 : q ≠ 0 := hq.ne'
      field_simp at h2; linarith
    nlinarith [sq_nonneg (q - 1), sq_nonneg (q + 1)]
  · rintro rfl; exact ⟨rfl, by norm_num⟩

end PerLoopPlane
end QOU.Archimedean
