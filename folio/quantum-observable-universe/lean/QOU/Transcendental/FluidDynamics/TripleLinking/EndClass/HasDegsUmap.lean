import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs

/-!
# The end of a lift determines the degrees of the loop: `umap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `umap`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma HasDegs.umap {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : HasDegs G p) : Continuous G ∧ IsPer G ∧ ∀ x, IsUI (G x) := by
  obtain ⟨g, -, H, cH, pH, uH, H0, -⟩ := h
  exact ⟨(cH.comp (continuous_const.prodMk continuous_id : Continuous fun x : E3 => ((0 : ℝ), x))).congr H0, by simpa only [H0] using pH 0,
    fun x => by rw [← H0]; exact uH _⟩

end QOU.TripleLinking
