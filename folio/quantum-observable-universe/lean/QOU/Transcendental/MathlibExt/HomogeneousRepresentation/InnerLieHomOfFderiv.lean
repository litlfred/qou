import Mathlib.Analysis.SpecialFunctions.Exponential
import QOU.Transcendental.MathlibExt.SmoothVectorsDense
import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.HasDerivAtRep

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 10 of 19: `inner_lieHom_of_fderiv`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.inner_lieHom_of_fderiv`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set SmoothVectors
open scoped ENNReal InnerProductSpace

variable {A Y E : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
variable [MeasurableSpace A] [BorelSpace A] [TopologicalSpace Y] [R1Space Y] [MeasurableSpace Y]
variable [BorelSpace Y] [SecondCountableTopology Y] [MulAction Aˣ Y] [ContinuousSMul Aˣ Y]
variable [MeasurableSMul Aˣ Y] {ν : Measure Y} [IsFiniteMeasure ν] [ν.InnerRegularCompactLTTop]
variable [SMulInvariantMeasure Aˣ Y ν] [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable [CompleteSpace E]

/-- **Integration by parts on `Y`.** Let `F` and `F'` be in `L²(Y)`. Suppose that `F(a y₀) = U(a)` and
`F'(a y₀) = -DU(a)(x a)` for all units `a`, where `U` is differentiable on the units, and that almost
every point of `Y` is in the orbit of `y₀`. Then `⟪F, ρ(x) ψ⟫ = -⟪F', ψ⟫` for every smooth vector `ψ`. -/
theorem inner_lieHom_of_fderiv {y₀ : Y} (hy : ∀ᵐ y ∂ν, ∃ a : Aˣ, a • y₀ = y) {U : A → E}
    (hU : ∀ a : Aˣ, DifferentiableAt ℝ U a) {F F' : Y → E} (hF : MemLp F 2 ν) (hF' : MemLp F' 2 ν)
    (x : A) (hFU : ∀ a : Aˣ, F (a • y₀) = U a)
    (hFU' : ∀ a : Aˣ, F' (a • y₀) = -fderiv ℝ U a (x * a)) (ψ : smoothVectors (rep Aˣ E ν 2)) :
    ⟪hF.toLp F, (lieHom (rep Aˣ E ν 2) x ψ : Lp E 2 ν)⟫_ℝ = -⟪hF'.toLp F', (ψ : Lp E 2 ν)⟫_ℝ := by
  have : Fact ((2 : ℝ≥0∞) ≠ ∞) := ⟨ENNReal.ofNat_ne_top⟩
  let π := rep Aˣ E ν 2
  -- the one-parameter group `exp(t x)` in the units
  have hexp (t : ℝ) : NormedSpace.exp (t • x) * NormedSpace.exp ((-t) • x) = 1 := by
    have hr : ∀ y : A, y ∈ Metric.eball (0 : A) (NormedSpace.expSeries ℝ A).radius := fun y => by
      rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _
    rw [← NormedSpace.exp_add_of_commute_of_mem_ball (𝕂 := ℝ)
      ((Commute.refl x).smul_left t |>.smul_right (-t)) (hr _) (hr _),
      ← add_smul, add_neg_cancel, zero_smul, NormedSpace.exp_zero]
  let c : ℝ → Aˣ := fun t => ⟨NormedSpace.exp (t • x), NormedSpace.exp ((-t) • x), hexp t, by
    simpa using hexp (-t)⟩
  have hd (t : ℝ) := hasDerivAt_exp_smul_const' (𝕂 := ℝ) x t
  have hc₁ : Continuous fun t : ℝ => NormedSpace.exp (t • x) :=
    continuous_iff_continuousAt.mpr fun t => (hd t).continuousAt
  have hc : Continuous c := Units.continuous_iff.mpr ⟨hc₁, hc₁.comp continuous_neg⟩
  have hc0 : c 0 = 1 := Units.ext (by simp [c])
  have h₁ : HasDerivAt (fun s => π (c s) (hF.toLp F)) (hF'.toLp F') 0 := by
    have h := hasDerivAt_rep hc hF hF' ?_ 0
    · rw [hc0, map_one] at h
      exact h
    filter_upwards [hy] with y ⟨a, ha⟩ t
    subst ha
    simp only [smul_smul, hFU, hFU']
    have h₂ : HasDerivAt (fun s : ℝ => (((c s)⁻¹ * a : Aˣ) : A)) (-(x * ((c t)⁻¹ * a : Aˣ))) t := by
      have h₃ := ((hd (-t)).scomp t (hasDerivAt_neg t)).mul_const (a : A)
      simpa [c, mul_assoc, Function.comp_def] using h₃
    have h₃ := (hU ((c t)⁻¹ * a)).hasFDerivAt.comp_hasDerivAt t h₂
    rwa [map_neg] at h₃
  have h₂ : HasDerivAt (fun s => π (c s) ψ.1) (lieHom π x ψ : Lp E 2 ν) 0 := by
    have h₃ : HasFDerivAt (orbit π ψ.1) (fderiv ℝ (orbit π ψ.1) 1)
        (NormedSpace.exp ((0 : ℝ) • x)) := by
      rw [zero_smul, NormedSpace.exp_zero]
      simpa using hasFDerivAt_orbit ψ.2 1
    have h₄ := h₃.comp_hasDerivAt (f := fun s : ℝ => NormedSpace.exp (s • x)) 0 (hd 0)
    rw [zero_smul, NormedSpace.exp_zero, mul_one] at h₄
    rw [coe_lieHom]
    exact h₄.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => (orbit_coe π ψ.1 (c s)).symm)
  have h₃ := h₁.inner ℝ h₂
  simp only [π, continuous_orthogonal_rep.2] at h₃
  have h₄ := h₃.unique (hasDerivAt_const _ _)
  rw [hc0, map_one] at h₄
  change ⟪hF.toLp F, (lieHom π x ψ : Lp E 2 ν)⟫_ℝ + ⟪hF'.toLp F', ψ.1⟫_ℝ = 0 at h₄
  exact eq_neg_of_add_eq_zero_left h₄

end MathlibExt.HomogeneousRepresentation
