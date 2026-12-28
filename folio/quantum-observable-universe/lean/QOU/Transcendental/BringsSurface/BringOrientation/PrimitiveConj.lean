/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetup
import QOU.Transcendental.BringsSurface.BringForms.HasMFDerivAtRatio
import QOU.Transcendental.MathlibExt.FormPrimitive.ConjPrimitive

/-!
# Integrals of the coordinate forms along the mirror image of a map

If `G` is a primitive of a coordinate form along a map `f` to Bring's curve, then the complex
conjugate of `G` is a primitive of the same form along the mirror image of `f`.

**Why.** The form is a coordinate times the residue of the coordinates, and the residue is a
rational expression with real coefficients in the coordinates and their derivatives.

Archimedean step: T2 `BringSetup.isPrimAlong_conj`
-/

set_option autoImplicit false

open Filter Topology MathlibExt.BringResidueForm Equiv ComplexConjugate

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers MathlibExt.FormPrimitive

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

theorem BringSetup.kappa_kappa (x : X.X) : B.S.kappa (B.S.kappa x) = x := by
  obtain ⟨c, -, h1⟩ := B.S.kappa_spec x
  obtain ⟨d, -, h2⟩ := B.S.kappa_spec (B.S.kappa x)
  refine B.model.inj _ _ (d * conj c) (h2.trans ?_)
  rw [h1]
  funext i
  simp only [conjugate, Pi.smul_apply, smul_eq_mul, map_mul, Complex.conj_conj]
  ring

/-- The derivative of a ratio of two coordinates. -/
theorem BringSetup.hasMFDerivAt_coord (π : Perm (Fin 5)) {x : X.X} (h : B.F x x (π 0) ≠ 0) :
    HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) (fun x => B.F x x (π 1) / B.F x x (π 0)) x
      (((Perm.sign π : ℤ) * (van (B.F x x ∘ π) * B.r x) / B.F x x (π 0) ^ 2) •
        ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) := by
  have h1 := hasMFDerivAt_ratio B.emb (LinearMap.proj (π 1)) (LinearMap.proj (π 0)) (p := x) h
  rw [← B.res x π]
  convert h1 using 3
  simp only [minor, Function.comp_apply, LinearMap.proj_apply]
  ring

theorem BringSetup.isPrimAlong_conj {Z : Type*} [TopologicalSpace Z] {f : Z → X.X}
    {G : Z → ℂ} {j : Fin 5} (h : IsPrimAlong (form B.F B.r (Pi.single j 1)) f G) :
    IsPrimAlong (form B.F B.r (Pi.single j 1)) (fun z => B.S.kappa (f z)) fun z => conj (G z) := by
  have hκ := (B.model.continuous_symmetries B.S).2
  intro z
  obtain ⟨W, hW, e⟩ := h z
  refine ⟨fun x => conj (W (B.S.kappa x)), ?_, ?_⟩
  · have h1 : ∀ᶠ x in 𝓝 (B.S.kappa (f z)), HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) W (B.S.kappa x)
        (form B.F B.r (Pi.single j 1) (B.S.kappa x)) := by
      refine (hκ.continuousAt (x := B.S.kappa (f z))).eventually (p := fun y =>
        HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) W y (form B.F B.r (Pi.single j 1) y)) ?_
      rw [B.kappa_kappa]
      exact hW
    filter_upwards [h1] with x hx
    -- a ratio of two coordinates with nonzero derivative
    obtain ⟨π, hb, hd⟩ : ∃ π : Perm (Fin 5), B.F (B.S.kappa x) (B.S.kappa x) (π 0) ≠ 0 ∧
        minor (B.F (B.S.kappa x) (B.S.kappa x) ∘ π) (tangent B.F (B.S.kappa x) ∘ π) ≠ 0 := by
      obtain ⟨i, k, hk, hm⟩ := B.emb.immersion (B.S.kappa x)
      have hik : i ≠ k := by
        rintro rfl
        exact hm (by ring)
      obtain ⟨π, h0, h2⟩ := (by decide +kernel :
        ∀ i k : Fin 5, i ≠ k → ∃ π : Perm (Fin 5), π 0 = k ∧ π 1 = i) i k hik
      refine ⟨π, by rw [h0]; exact hk, fun h3 => hm ?_⟩
      simp only [minor, Function.comp_apply, h0, h2] at h3
      rw [← h3]
      unfold tangent
      ring
    have hd' := hd
    rw [B.res] at hd'
    have hV : van (B.F (B.S.kappa x) (B.S.kappa x) ∘ π) ≠ 0 :=
      left_ne_zero_of_mul (right_ne_zero_of_mul hd')
    have hs : ((Perm.sign π : ℤ) : ℂ) ≠ 0 := left_ne_zero_of_mul hd'
    have hr := B.rnz (B.S.kappa x)
    obtain ⟨c, hc, hc'⟩ := B.S.kappa_spec x
    have hv : ∀ i, B.F (B.S.kappa x) (B.S.kappa x) i = c * conj (B.F x x i) := fun i =>
        congrFun hc' i
    have hx0 : B.F x x (π 0) ≠ 0 := fun h => hb (by rw [hv, h, map_zero, mul_zero])
    have hvan : van (B.F (B.S.kappa x) (B.S.kappa x) ∘ π) = c ^ 3 * conj (van (B.F x x ∘ π)) := by
      simp only [van, Function.comp_apply, hv, map_mul, map_sub]
      ring
    have hu : van (B.F x x ∘ π) ≠ 0 := fun h => hV (by rw [hvan, h, map_zero, mul_zero])
    have h2 := hasMFDerivAt_conj_comp (A := B.F (B.S.kappa x) (B.S.kappa x) j * B.r (B.S.kappa x))
      hκ.continuousAt (by
        refine hx.congr_mfderiv ?_
        show (((∑ i, (Pi.single j 1 : Fin 5 → ℂ) i * _) * _) • _ : ℂ →L[ℂ] ℂ) = _
        simp only [Pi.single_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
          if_true])
      (B.hasMFDerivAt_coord π hb) (div_ne_zero hd' (pow_ne_zero 2 hb))
      (B.hasMFDerivAt_coord π hx0) (Eventually.of_forall fun y => by
        obtain ⟨d, hd, hd'⟩ := B.S.kappa_spec y
        have hy : ∀ i, B.F (B.S.kappa y) (B.S.kappa y) i = d * conj (B.F y y i) :=
          fun i => congrFun hd' i
        rw [hy, hy, map_div₀, mul_div_mul_left _ _ hd])
    refine h2.congr_mfderiv ?_
    show _ = (((∑ i, (Pi.single j 1 : Fin 5 → ℂ) i * B.F x x i) * B.r x) • _ : ℂ →L[ℂ] ℂ)
    simp only [Pi.single_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
      if_true]
    congr 1
    have hcc : conj c ≠ 0 := (map_ne_zero _).2 hc
    have e1 : B.F (B.S.kappa x) (B.S.kappa x) j * B.r (B.S.kappa x) /
        ((Perm.sign π : ℤ) * (van (B.F (B.S.kappa x) (B.S.kappa x) ∘ π) * B.r (B.S.kappa x)) /
          B.F (B.S.kappa x) (B.S.kappa x) (π 0) ^ 2) =
        conj (B.F x x j * B.F x x (π 0) ^ 2 / ((Perm.sign π : ℤ) * van (B.F x x ∘ π))) := by
      have hu' : conj (van (B.F x x ∘ π)) ≠ 0 := (map_ne_zero _).2 hu
      have hx' : conj (B.F x x (π 0)) ≠ 0 := (map_ne_zero _).2 hx0
      rw [hvan, hv, hv]
      simp only [map_div₀, map_mul, map_pow, map_intCast]
      field_simp
    rw [e1, Complex.conj_conj]
    field_simp
  · filter_upwards [e] with w hw
    rw [hw, B.kappa_kappa]

end RiemannSurfaceField
