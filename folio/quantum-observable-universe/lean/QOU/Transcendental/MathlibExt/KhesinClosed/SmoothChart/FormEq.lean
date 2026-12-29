import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart.CompSymm

/-!
# Charts onto `ℝ³`, and their orientation: `form_eq`

One step towards `chartDensity_ne_zero`; see `SmoothChart.lean`.

Archimedean step: T2 form_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ KhesinCorrected.E3 H)
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {I} {k : OpenPartialHomeomorph M R3}

/-- The density of `μ` in the chart `k`. -/
noncomputable def chartDensity (μ : ThreeForm I M) (k : OpenPartialHomeomorph M R3) (z : R3) : ℝ :=
  μ (k.symm z) ![mfderiv 𝓘(ℝ, R3) I k.symm z (Pi.single 0 1),
    mfderiv 𝓘(ℝ, R3) I k.symm z (Pi.single 1 1), mfderiv 𝓘(ℝ, R3) I k.symm z (Pi.single 2 1)]

/-- The form `μ` in the chart. -/
lemma form_eq (hk : SmoothChart I k) (μ : ThreeForm I M) {x : M} (hx : x ∈ k.source)
    (a b c : TangentSpace I x) :
    μ x ![a, b, c] = det3 (mfderiv I 𝓘(ℝ, R3) k x a) (mfderiv I 𝓘(ℝ, R3) k x b)
      (mfderiv I 𝓘(ℝ, R3) k x c) * chartDensity μ k (k x) := by
  have key : ∀ y (hy : y = k.symm (k x)) (a b c : KhesinCorrected.E3),
      (μ y : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) ![a, b, c] =
        (μ (k.symm (k x)) : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) ![a, b, c] := by
    rintro y rfl a b c; rfl
  have h1 := key x (k.left_inv hx).symm a b c
  have h2 := alternating_eq_det (V := KhesinCorrected.E3) (μ (k.symm (k x)))
    (mfderiv 𝓘(ℝ, R3) I k.symm (k x)) (mfderiv I 𝓘(ℝ, R3) k x a) (mfderiv I 𝓘(ℝ, R3) k x b)
    (mfderiv I 𝓘(ℝ, R3) k x c)
  have h3 := hk.symm_comp hx a
  have h4 := hk.symm_comp hx b
  have h5 := hk.symm_comp hx c
  refine h1.trans (Eq.trans ?_ h2)
  refine congrArg _ ?_
  exact congrArg₂ (fun u w => Matrix.vecCons u w) h3.symm
    (congrArg₂ (fun u w => Matrix.vecCons u w) h4.symm
      (congrArg₂ (fun u w => Matrix.vecCons u w) h5.symm rfl))

end MathlibExt.KhesinClosed
