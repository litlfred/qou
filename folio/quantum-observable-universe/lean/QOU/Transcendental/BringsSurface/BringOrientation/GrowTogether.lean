/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetup
import QOU.Transcendental.MathlibExt.FormPrimitive.Increments
import QOU.Transcendental.MathlibExt.LocallyInjective

/-!
# Two integrals along a curve that grow together

Along an injective curve let the integral of the form of `x₁` be real, and let the ratio of a linear
form `Σ aⱼ xⱼ` to `x₁` have a positive real part. Then the integral of the form of `x₁` and the real
part of the integral of the form with the coefficients `a` both increase or both decrease.

**Why.** Near a point of the curve the increment of the second integral is the ratio at this point
times the increment of the first one, up to a smaller error, and the first integral is injective
there.

Archimedean step: T3 `BringSetup.grow_together`
-/

set_option autoImplicit false

open Filter Topology Set MathlibExt.BringResidueForm

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers MathlibExt.FormPrimitive

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

theorem BringSetup.grow_together {f : ℝ → X.X} (hf : Continuous f) (hinj : InjOn f (Icc 0 1))
    {G G₁ : ℝ → ℂ} {a : Fin 5 → ℂ} (h : IsPrimAlong (form B.F B.r a) f G)
    (h₁ : IsPrimAlong (form B.F B.r (Pi.single 1 1)) f G₁) (hre : ∀ u ∈ Icc (0 : ℝ) 1, (G₁ u).im =
        0)
    (hx : ∀ u ∈ Ico (0 : ℝ) 1, B.F (f u) (f u) 1 ≠ 0)
    (hpos : ∀ u ∈ Ico (0 : ℝ) 1, 0 < ((∑ j, a j * B.F (f u) (f u) j) / B.F (f u) (f u) 1).re) :
    0 < ((G₁ 1).re - (G₁ 0).re) * ((G 1).re - (G 0).re) := by
  have hcont : ∀ {ω : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {G : ℝ → ℂ}, IsPrimAlong ω f G →
      Continuous G := fun {ω G} hG => continuous_iff_continuousAt.2 fun u => by
    obtain ⟨W, hW, e⟩ := hG u
    refine ContinuousAt.congr ?_ (e.mono fun _ h => h.symm)
    exact ContinuousAt.comp (g := W) hW.self_of_nhds.continuousAt hf.continuousAt
  refine MathlibExt.LocallyInjective.mul_pos_of_locally (M := fun u => (G₁ u).re) (N := fun u =>
      (G u).re)
    (Complex.continuous_re.comp (hcont h₁)).continuousOn
    (Complex.continuous_re.comp (hcont h)).continuousOn fun c hc => ?_
  obtain ⟨W, hW, e⟩ := h c
  obtain ⟨W₁, hW₁, e₁⟩ := h₁ c
  set ρ := (∑ j, a j * B.F (f c) (f c) j) / B.F (f c) (f c) 1 with hρ
  have hA : form B.F B.r (Pi.single 1 1) (f c) =
      ((B.F (f c) (f c) 1 * B.r (f c)) • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) := by
    show (((∑ i, (Pi.single 1 1 : Fin 5 → ℂ) i * _) * _) • _ : ℂ →L[ℂ] ℂ) = _
    simp only [Pi.single_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
        ite_true]
  have hB : form B.F B.r a (f c) =
      ((ρ * (B.F (f c) (f c) 1 * B.r (f c))) • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) := by
    rw [hρ, ← mul_assoc, div_mul_cancel₀ _ (hx c hc)]
    rfl
  obtain ⟨h2, U, hU, h3⟩ := hW.increments hW₁ hA (mul_ne_zero (hx c hc) (B.rnz _)) hB
  have hδ : 0 < ρ.re := hpos c hc
  have h4 := h2.def (half_pos hδ)
  rw [nhds_prod_eq] at h4
  obtain ⟨V, hV, h5⟩ := (𝓝 (f c)).basis_sets.prod_self.eventually_iff.1 h4
  refine ⟨_, (e.and (e₁.and (hf.continuousAt.eventually (inter_mem hU hV)))),
      fun x hx' y hy' hxy => ?_⟩
  obtain ⟨⟨x1, x2, x3, x4⟩, x5⟩ := hx'
  obtain ⟨⟨y1, y2, y3, y4⟩, y5⟩ := hy'
  have h6 := h5 (show (f x, f y) ∈ V ×ˢ V from ⟨x4, y4⟩)
  dsimp only at h6
  rw [← x1, ← y1, ← x2, ← y2] at h6
  have hx5 : x ∈ Icc (0 : ℝ) 1 := Ico_subset_Icc_self x5
  have hy5 : y ∈ Icc (0 : ℝ) 1 := Ico_subset_Icc_self y5
  have hne : G₁ x ≠ G₁ y := fun h7 => hxy (hinj hx5 hy5 (h3 x3 y3 (by rw [← x2, ← y2, h7])))
  set d : ℝ := (G₁ x).re - (G₁ y).re with hd
  have hD : G₁ x - G₁ y = (d : ℂ) := Complex.ext (by simp [hd]) (by simp [hre x hx5, hre y hy5])
  have hd0 : d ≠ 0 := fun h7 => hne (sub_eq_zero.1 (by rw [hD, h7, Complex.ofReal_zero]))
  rw [hD, Complex.norm_real, Real.norm_eq_abs] at h6
  have h8 := (Complex.abs_re_le_norm _).trans h6
  have h9 : (G x - G y - ρ * (d : ℂ)).re = ((G x).re - (G y).re) - ρ.re * d := by
    simp [Complex.mul_re]
  rw [h9] at h8
  show 0 < d * ((G x).re - (G y).re)
  have h10 : |d * (((G x).re - (G y).re) - ρ.re * d)| ≤ ρ.re / 2 * d ^ 2 := by
    rw [abs_mul, ← sq_abs d]
    calc |d| * _ ≤ |d| * (ρ.re / 2 * |d|) := mul_le_mul_of_nonneg_left h8 (abs_nonneg d)
      _ = _ := by ring
  have h11 := (abs_le.1 h10).1
  have h12 : 0 < ρ.re / 2 * d ^ 2 := by positivity
  linarith [show d * (((G x).re - (G y).re) - ρ.re * d) =
    d * ((G x).re - (G y).re) - 2 * (ρ.re / 2 * d ^ 2) by ring]

end RiemannSurfaceField
