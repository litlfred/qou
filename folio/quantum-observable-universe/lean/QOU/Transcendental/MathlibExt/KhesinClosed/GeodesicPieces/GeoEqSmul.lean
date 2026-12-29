import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy
import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean

/-!
# Short pieces of shortest geodesics: `geoEq_smul`

One step towards `exists_stay`; see `GeodesicPieces.lean`.

Archimedean step: T2 geoEq_smul
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma geoEq_smul {g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ} {x p a : R3} (h : GeoEq g x p a) (r : ℝ) :
    GeoEq g x (r • p) (r ^ 2 • a) := fun z => by
  have := h z
  simp only [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul] at this ⊢
  rw [this]; ring

end

end MathlibExt.KhesinClosed
