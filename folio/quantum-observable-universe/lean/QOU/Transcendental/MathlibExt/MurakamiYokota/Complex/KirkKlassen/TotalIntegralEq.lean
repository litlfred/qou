/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.ChernSimonsForm.CommuteDensity
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.TendstoAbelian

/-!
# The value of the Chern–Simons integral for the figure-eight knot

Archimedean step: T3 `totalIntegral_eq`
-/

set_option autoImplicit false

open Complex Filter Topology MathlibExt.ChernSimonsForm

namespace MathlibExt.MurakamiYokota

/-- **The Chern–Simons integral over the exterior of the figure-eight knot is `2 CS_u - πiu`**, with
`CS_u = S(u) - πiu - uv/4`. Consider a path of flat connections in normal form with real holonomy
`u` of the meridian. At the time `0` it is abelian, with `cosh u = 3/2`; at all other times
`cosh u < 3/2`. The longitude has the eigenvalue `-exp (v/2)`, so its exponent is `v/4πi - 1/2`.
The normalisation is `τ (H²) = -8π²`, as for the trace and `H = 2πi diag (1, -1)`. -/
theorem totalIntegral_eq {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℂ 𝔸] {ι : Type*} [Fintype ι]
    [DecidableEq ι] (τ : 𝔸 →L[ℂ] ℂ) (hτ : ∀ x y, τ (x * y) = τ (y * x)) {M : CubedManifold ι}
    {a : ι → ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸} {H : 𝔸} (hH : τ (H * H) = -8 * Real.pi ^ 2)
    {u : ℝ → ℝ} (hu : Differentiable ℝ u) (h0 : 0 < u 0) (h1 : Real.cosh (u 0) = 3 / 2)
    (hlt : ∀ t ≠ 0, Real.cosh (u t) < 3 / 2)
    (h : NormalPath M a H (fun t => u t / (4 * Real.pi * I))
      (fun t => longitudeC (u t) / (4 * Real.pi * I) - 1 / 2))
    (hc : ∀ c x i j, Commute (a c (0, x) i) (a c (0, x) j))
    {t : ℝ} (ht : t ≠ 0) :
    totalIntegral τ a t = 2 * chernSimonsCS (u t) - Real.pi * I * u t := by
  have hp : (Real.pi : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  set F : ℝ → ℂ := fun r => totalIntegral τ a r - (2 * chernSimonsCS (u r) - Real.pi * I * u r)
    with hF
  have hd : ∀ r ≠ 0, HasDerivAt F 0 r := by
    intro r hr
    obtain ⟨g1, -, g3⟩ := (isShapes_ofReal (hlt r hr)).2.hasDerivAt
    have hur : HasDerivAt (fun r => (u r : ℂ)) ((deriv u r : ℝ) : ℂ) r :=
      (hu r).hasDerivAt.ofReal_comp
    have hv : HasDerivAt (fun r => longitudeC (u r)) (deriv longitudeC (u r) * (deriv u r : ℝ)) r :=
      HasDerivAt.comp (h₂ := longitudeC) (h := fun r => (u r : ℂ)) r g1.hasDerivAt hur
    have hW := hasDerivAt_totalIntegral τ hτ h (hur.div_const (4 * Real.pi * I))
      ((hv.div_const (4 * Real.pi * I)).sub_const (1 / 2))
    refine (hW.sub (((HasDerivAt.comp (h₂ := chernSimonsCS) (h := fun r =>
        (u r : ℂ)) r g3 hur).const_mul 2).sub
      (hur.const_mul (Real.pi * I)))).congr_deriv ?_
    rw [hH]
    have h2 : (4 * Real.pi * I : ℂ) ^ 2 = -(16 * Real.pi ^ 2) := by
      rw [mul_pow, I_sq]
      ring
    have h3 : (1 : ℂ) / (4 * Real.pi * I) = -(I / (4 * Real.pi)) := by
      field_simp
      rw [I_sq, neg_neg]
    set v' := deriv longitudeC (u r) * (deriv u r : ℝ) with hv'
    have h4 : ((deriv u r : ℝ) : ℂ) / (4 * Real.pi * I) * (longitudeC (u r) / (4 * Real.pi * I) -
        1 / 2) -
        u r / (4 * Real.pi * I) * (v' / (4 * Real.pi * I)) =
        ((deriv u r : ℝ) * longitudeC (u r) - u r * v') / (4 * Real.pi * I) ^ 2 -
          (deriv u r : ℝ) / 2 * (1 / (4 * Real.pi * I)) := by ring
    rw [h4, h2, h3]
    field_simp
    rw [hv']
    ring
  have hW0 : Tendsto (totalIntegral τ a) (𝓝[≠] 0) (𝓝 0) := by
    have hs : HasDerivAt (totalIntegral τ a) _ 0 :=
      HasDerivAt.fun_sum fun c _ => hasDerivAt_cubeIntegral τ hτ (h.smooth c) (h.flat c) 0
    have := hs.continuousAt.tendsto
    rw [totalIntegral_eq_zero τ h.flat hc] at this
    exact this.mono_left nhdsWithin_le_nhds
  have hu0 : Tendsto u (𝓝[≠] 0) (𝓝[<] u 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨(hu 0).continuousAt.tendsto.mono_left nhdsWithin_le_nhds, ?_⟩
    filter_upwards [self_mem_nhdsWithin] with r hr
    have := hlt r hr
    rw [← h1, Real.cosh_lt_cosh, abs_of_pos h0] at this
    exact lt_of_abs_lt this
  have hF0 : Tendsto F (𝓝[≠] 0) (𝓝 0) := by
    simpa using hW0.sub ((tendsto_chernSimonsCS h0 h1).comp hu0)
  have side : ∀ s : Set ℝ, IsOpen s → IsPreconnected s → (∀ r ∈ s, r ≠ 0) → t ∈ s →
      (𝓝[s] (0 : ℝ)).NeBot → F t = 0 := by
    intro s hs hs' h2 hts hne
    have hk : ∀ r ∈ s, F r = F t := fun r hr =>
      hs.is_const_of_deriv_eq_zero hs' (fun x hx =>
          (hd x (h2 x hx)).differentiableAt.differentiableWithinAt)
        (fun x hx => (hd x (h2 x hx)).deriv) hr hts
    refine tendsto_nhds_unique ?_ (hF0.mono_left (nhdsWithin_mono _ h2))
    exact tendsto_const_nhds.congr' (by
      filter_upwards [self_mem_nhdsWithin] with r hr using (hk r hr).symm)
  have hFt : F t = 0 := by
    rcases lt_or_gt_of_ne ht with h2 | h2
    · exact side (Set.Iio 0) isOpen_Iio isPreconnected_Iio (fun r hr =>
        (ne_of_lt hr)) h2 inferInstance
    · exact side (Set.Ioi 0) isOpen_Ioi isPreconnected_Ioi (fun r hr =>
        (ne_of_gt hr)) h2 inferInstance
  exact sub_eq_zero.1 hFt

end MathlibExt.MurakamiYokota
