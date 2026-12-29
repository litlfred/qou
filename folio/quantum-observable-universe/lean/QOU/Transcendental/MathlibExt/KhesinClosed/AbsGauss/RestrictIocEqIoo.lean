import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.RestrictIccEqIoo

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `restrict_Ioc_eq_Ioo`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 restrict_Ioc_eq_Ioo
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]

omit [TopologicalSpace M] in
lemma restrict_Ioc_eq_Ioo (a b : ℝ) :
    (volume : Measure ℝ).restrict (Ioc a b) = volume.restrict (Ioo a b) :=
  (Measure.restrict_congr_set Ioo_ae_eq_Ioc).symm

end

end MathlibExt.KhesinClosed
