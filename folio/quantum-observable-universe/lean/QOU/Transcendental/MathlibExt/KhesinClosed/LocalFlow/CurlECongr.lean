import QOU.Transcendental.MathlibExt.KhesinClosed.LocalFlow.ContDiffCutoff

/-!
# Liouville's theorem near a point: `curlE_congr`

One step towards `exists_local_flow`; see `LocalFlow.lean`.

Archimedean step: T2 curlE_congr
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

lemma curlE_congr {a b : V3 → V3} {x : V3} (h : a =ᶠ[𝓝 x] b) : curlE a x = curlE b x := by
  simp only [curlE, pd, h.fderiv_eq]

end MathlibExt.KhesinClosed
