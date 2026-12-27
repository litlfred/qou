import QOU.Transcendental.MathlibExt.KhesinClosed.Families.SpeedJn

/-!
# Families of curves that start at the points of the manifold: `jn_apart`

One step towards `fam_orbit`; see `Families.lean`.

Archimedean step: T1 jn_apart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {P : Type*}
variable {m : M} {a b : P → M → ℝ → M}

omit [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] in
lemma jn_apart {c c' e : ℝ → M} (h : Apart c e) (h' : Apart c' e) : Apart (jn c c') e :=
  fun s hs t ht => (jn_mem (A := {x | x ≠ e t}) (fun s hs => h s hs t ht)
    (fun s hs => h' s hs t ht) s hs)

end

end MathlibExt.KhesinClosed
