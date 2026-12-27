import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.FDeriv.Extend
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Complex.CauchyIntegral
import QOU.MathlibExt.ExtendByZero
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm

/-!
# Finite covers of a compact Riemann surface by coordinate discs: `exists_disc`

One step towards `exists_discCover`; see `DiscCover.lean`.

Archimedean step: T3 exists_disc
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- Finitely many holomorphic coordinates `e i` whose images contain the closed disc of radius 4,
such that the discs of radius `1/2` cover `X`. -/
structure DiscCover (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X] (ι : Type*) where
  e : ι → OpenPartialHomeomorph X ℂ
  md : ∀ i, (e i).MDifferentiable 𝓘(ℂ) 𝓘(ℂ)
  ball : ∀ i, closedBall 0 4 ⊆ (e i).target
  cover : ∀ x, ∃ i, x ∈ (e i).source ∧ ‖e i x‖ < 1 / 2

section existence

variable [IsManifold 𝓘(ℂ) 1 X]

/-- A holomorphic coordinate centred at `p` whose image contains the closed disc of radius 4. -/
theorem exists_disc (p : X) : ∃ e : OpenPartialHomeomorph X ℂ, e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ) ∧
    closedBall 0 4 ⊆ e.target ∧ p ∈ e.source ∧ e p = 0 := by
  set c := chartAt ℂ p with hc
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 c.open_target (c p) (mem_chart_target ℂ p)
  set ρ : ℝ := r / 5 with hρ
  have hρ0 : (ρ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (by positivity)
  let a : ℂ ≃ₜ ℂ := (Homeomorph.subRight (c p)).trans (Homeomorph.mulRight₀ (ρ : ℂ)⁻¹
      (inv_ne_zero hρ0))
  have ha : ∀ z, a z = (z - c p) * (ρ : ℂ)⁻¹ := fun z => rfl
  have ha' : ∀ w, a.symm w = w * ρ + c p := fun w => by
    
    refine a.injective ?_
    rw [a.apply_symm_apply, ha]; field_simp; ring
  have hmd : a.toOpenPartialHomeomorph.MDifferentiable 𝓘(ℂ) 𝓘(ℂ) := by
    constructor
    · intro z _
      refine (mdifferentiableAt_iff_differentiableAt.2 ?_).mdifferentiableWithinAt
      change DifferentiableAt ℂ (fun z => (z - c p) * (ρ : ℂ)⁻¹) z
      fun_prop
    · intro z _
      refine (mdifferentiableAt_iff_differentiableAt.2 ?_).mdifferentiableWithinAt
      have : (a.toOpenPartialHomeomorph.symm : ℂ → ℂ) = fun w => w * ρ + c p := funext ha'
      rw [this]
      fun_prop
  refine ⟨c.trans a.toOpenPartialHomeomorph, (mdifferentiable_chart p).trans hmd, ?_, ?_, ?_⟩
  · intro w hw
    rw [OpenPartialHomeomorph.trans_target]
    refine ⟨mem_univ _, ?_⟩
    change a.symm w ∈ c.target
    refine hb ?_
    rw [ha', mem_ball_iff_norm, add_sub_cancel_right, norm_mul, Complex.norm_real,
      Real.norm_of_nonneg (by positivity)]
    rw [mem_closedBall_zero_iff] at hw
    calc ‖w‖ * ρ ≤ 4 * ρ := by gcongr
      _ < r := by rw [hρ]; linarith
  · rw [OpenPartialHomeomorph.trans_source]
    exact ⟨mem_chart_source ℂ p, mem_univ _⟩
  · change a (c p) = 0
    rw [ha, sub_self, zero_mul]

end existence

end CompactSurface
