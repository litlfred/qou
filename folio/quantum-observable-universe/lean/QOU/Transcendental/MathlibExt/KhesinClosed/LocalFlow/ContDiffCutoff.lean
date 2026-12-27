import QOU.Transcendental.MathlibExt.KhesinClosed.DivCurl
import QOU.Transcendental.MathlibExt.KhesinClosed.MeasureOfCompacts
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# Liouville's theorem near a point: `contDiff_cutoff`

One step towards `exists_local_flow`; see `LocalFlow.lean`.

Archimedean step: T2 contDiff_cutoff
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- A function that is cut off inside the open set where it is of class `C¹`. -/
lemma contDiff_cutoff {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {χ : V3 → ℝ}
    (hχ : ContDiff ℝ 1 χ) {W : Set V3} (hW : IsOpen W) (hs : tsupport χ ⊆ W) {f : V3 → F}
    (hf : ContDiffOn ℝ 1 f W) : ContDiff ℝ 1 fun x => χ x • f x := by
  rw [contDiff_iff_contDiffAt]
  intro x
  by_cases hx : x ∈ W
  · exact hχ.contDiffAt.smul (hf.contDiffAt (hW.mem_nhds hx))
  · have h1 : ∀ᶠ y in 𝓝 x, χ y • f y = 0 := by
      filter_upwards [(isClosed_tsupport χ).isOpen_compl.mem_nhds fun h => hx (hs h)] with y hy
      rw [image_eq_zero_of_notMem_tsupport hy, zero_smul]
    exact (contDiffAt_const (c := (0 : F))).congr_of_eventuallyEq h1

end MathlibExt.KhesinClosed
