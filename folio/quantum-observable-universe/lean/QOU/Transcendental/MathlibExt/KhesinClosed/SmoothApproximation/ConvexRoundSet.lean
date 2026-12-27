import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces
import Mathlib.Geometry.Manifold.PartitionOfUnity

/-!
# Smooth approximation of a map of the plane into a compact manifold: `convex_roundSet`

One step towards `exists_smooth_near`; see `SmoothApproximation.lean`.

Archimedean step: T1 convex_roundSet
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- The vectors `v` such that the ball around `c` through `v` is mapped into a small ball. -/
def roundSet (k : OpenPartialHomeomorph M R3) (c : R3) (x : M) (e : ℝ) : Set R3 :=
  {v | ∀ w : R3, ‖w - c‖ ≤ ‖v - c‖ → dist (k.symm w) x < e}

lemma convex_roundSet (k : OpenPartialHomeomorph M R3) (c : R3) (x : M) (e : ℝ) :
    Convex ℝ (roundSet k c x e) := by
  intro v hv v' hv' a b ha hb hab w hw
  have h1 : a • v + b • v' - c = a • (v - c) + b • (v' - c) := by
    have : c = (a + b) • c := by rw [hab, one_smul]
    conv_lhs => rw [this]
    simp only [smul_sub, add_smul]; abel
  have h2 : ‖w - c‖ ≤ a * ‖v - c‖ + b * ‖v' - c‖ := by
    refine hw.trans ?_
    rw [h1]
    refine (norm_add_le _ _).trans ?_
    rw [norm_smul, norm_smul, Real.norm_of_nonneg ha, Real.norm_of_nonneg hb]
  rcases le_total ‖v - c‖ ‖v' - c‖ with h | h
  · refine hv' w (h2.trans ?_)
    calc a * ‖v - c‖ + b * ‖v' - c‖ ≤ a * ‖v' - c‖ + b * ‖v' - c‖ := by gcongr
      _ = ‖v' - c‖ := by rw [← add_mul, hab, one_mul]
  · refine hv w (h2.trans ?_)
    calc a * ‖v - c‖ + b * ‖v' - c‖ ≤ a * ‖v - c‖ + b * ‖v - c‖ := by gcongr
      _ = ‖v - c‖ := by rw [← add_mul, hab, one_mul]

end MathlibExt.KhesinClosed
