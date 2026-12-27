import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.FamOff

/-!
# The mean of the kernel over two families of curves: `off_curve`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 off_curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [MeasurableSpace M] {ν : Measure M} {P Q : Type*} {m : M}

lemma off_curve {e : ℝ → M} (he : ContinuousOn e (Icc 0 1)) (hm : ∀ t ∈ Icc (0 : ℝ) 1, e t ≠ m) :
    Off ν m fun (_ : Q) _ => e := by
  refine ⟨(e '' Icc 0 1)ᶜ, (isCompact_Icc.image_of_continuousOn he).isClosed.isOpen_compl.mem_nhds
    fun ⟨t, ht, h⟩ => hm t ht h, 0, ENNReal.zero_ne_top, fun q t ht A _ hAU => ?_⟩
  have h3 : {y : M | e t ∈ A} = ∅ := eq_empty_iff_forall_notMem.2 fun y hy =>
    hAU hy ⟨t, ht, rfl⟩
  rw [h3, measure_empty]; exact zero_le _

end

end MathlibExt.KhesinClosed
