import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula

/-!
# The linking number on the 3-sphere as the integral of the kernel `coneK`: `ae_reg_pair`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq`.

Archimedean step: T2 `ae_reg_pair`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.S3

local infixl:74 " ⨯₃ " => crossProduct

section Vertex

variable {a b : ℝ} {γ η : ℝ → S3} {p : S3}

/-- Almost every pair of parameters is regular. -/
lemma ae_reg_pair {x y : ℝ → E4} (hx : Closed4 a x) (hy : Closed4 b y) :
    ∃ B : ℝ, ∀ᵐ c ∂volume.restrict (Ioc 0 a ×ˢ Ioc 0 b), (c.1 ∈ Icc 0 a ∧ c.2 ∈ Icc 0 b) ∧
      (HasDerivAt x (deriv x c.1) c.1 ∧ HasDerivAt y (deriv y c.2) c.2) ∧ ‖deriv x c.1‖ ≤ B ∧ ‖deriv y c.2‖ ≤ B := by
  obtain ⟨B₁, r1⟩ := hx.ae_reg
  obtain ⟨B₂, r2⟩ := hy.ae_reg
  refine ⟨max B₁ B₂, ?_⟩
  rw [Measure.volume_eq_prod, ← Measure.prod_restrict]
  filter_upwards [Measure.quasiMeasurePreserving_fst.ae r1, Measure.quasiMeasurePreserving_snd.ae r2,
    Measure.quasiMeasurePreserving_fst.ae (ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := a))),
    Measure.quasiMeasurePreserving_snd.ae (ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := b)))] with c h1 h2 h3 h4
  exact ⟨⟨Ioc_subset_Icc_self h3, Ioc_subset_Icc_self h4⟩, ⟨h1.1, h2.1⟩, h1.2.trans (le_max_left _ _), h2.2.trans (le_max_right _ _)⟩

end Vertex

end QOU.FluidDynamics.S3
