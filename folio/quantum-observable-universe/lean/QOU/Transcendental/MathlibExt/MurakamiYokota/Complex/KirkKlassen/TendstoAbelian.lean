/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.HasDerivAt
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.IsShapesOfReal
import QOU.Transcendental.MassTheory.ComplexDilogReflectionExt.CLiTwoExtReflection

/-!
# The Chern–Simons function at the abelian representation

Archimedean step: T3 `tendsto_chernSimonsCS`
-/

set_option autoImplicit false

open Complex Filter Topology QOU.MathlibExt

namespace MathlibExt.MurakamiYokota

/-- **At `cosh u₁ = 3/2`**, where `φ = 0` and the representation becomes abelian, the limit of
`2 CS_u - πiu` is `0`. -/
theorem tendsto_chernSimonsCS {u₁ : ℝ} (h0 : 0 < u₁) (h1 : Real.cosh u₁ = 3 / 2) :
    Tendsto (fun x : ℝ => 2 * chernSimonsCS x - Real.pi * I * x) (𝓝[<] u₁) (𝓝 0) := by
  have hlt : ∀ᶠ x in 𝓝[<] u₁, Real.cosh x < 3 / 2 := by
    filter_upwards [Ioo_mem_nhdsLT h0] with x hx
    rw [← h1, Real.cosh_lt_cosh, abs_of_pos hx.1, abs_of_pos h0]
    exact hx.2
  have hφ : Tendsto (fun x : ℝ => phiC x) (𝓝[<] u₁) (𝓝 0) := by
    have hc : ContinuousAt (fun x : ℝ => -(Real.arccos (Real.cosh x - 1 / 2) : ℂ) * I) u₁ := by
      have := Real.continuous_arccos.comp (Real.continuous_cosh.sub (continuous_const (y := 1 / 2)))
      exact ((continuous_ofReal.comp this).neg.mul continuous_const).continuousAt
    have h2 := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Iio u₁))
    rw [h1, show (3 / 2 - 1 / 2 : ℝ) = 1 by norm_num, Real.arccos_one, ofReal_zero, neg_zero,
      zero_mul] at h2
    exact h2.congr' (hlt.mono fun x hx => (isShapes_ofReal hx).1.symm)
  have hx : Tendsto (fun x : ℝ => (x : ℂ)) (𝓝[<] u₁) (𝓝 (u₁ : ℂ)) :=
    (continuous_ofReal.tendsto u₁).mono_left nhdsWithin_le_nhds
  set r := Real.exp (-u₁) with hr
  have r0 : 0 < r := Real.exp_pos _
  have r1 : r < 1 := by rw [hr, Real.exp_lt_one_iff]; linarith
  have hz : Tendsto (fun x : ℝ => shapeOne x) (𝓝[<] u₁) (𝓝 (r : ℂ)) := by
    have := (continuous_exp.tendsto _).comp (hx.neg.sub hφ)
    rwa [sub_zero, ← ofReal_neg, ← ofReal_exp] at this
  have hw : Tendsto (fun x : ℝ => shapeTwo x) (𝓝[<] u₁) (𝓝 (1 - r : ℂ)) := by
    have := ((continuous_exp.tendsto _).comp (hφ.sub hx)).const_sub 1
    rwa [zero_sub, ← ofReal_neg, ← ofReal_exp] at this
  have s0 : (r : ℂ) ∈ slitPlane := Or.inl r0
  have s1 : (1 - r : ℂ) ∈ slitPlane := Or.inl (by simpa using r1)
  have hL : ∀ {z : ℂ}, 1 - z ∈ slitPlane → ContinuousAt cLiTwoExt z := fun h => by
    obtain ⟨D, hD, -⟩ := exists_hasDerivAt_cLiTwoExt h
    exact hD.continuousAt
  have hz' := hz.const_sub 1
  have hw' : Tendsto (fun x : ℝ => 1 - shapeTwo x) (𝓝[<] u₁) (𝓝 (r : ℂ)) := by
    simpa using hw.const_sub 1
  have T := ((((hz.clog s0).mul (hz'.clog s1)).add
    (((hL s1).tendsto.comp hz).const_mul 2)).add ((hw.clog s1).mul (hw'.clog s0))).add
    (((hL (by simpa using s0)).tendsto.comp hw).const_mul 2) |>.sub_const (Real.pi ^ 2 / 3 : ℂ)
  have hrefl := QOU.Archimedean.cLiTwoExt_reflection (z := (r : ℂ)) (Or.inr ⟨r0, r1⟩)
  have e : log (r : ℂ) * log (1 - r) + 2 * cLiTwoExt r + log (1 - r) * log (r : ℂ) +
      2 * cLiTwoExt (1 - r) - Real.pi ^ 2 / 3 = 0 := by linear_combination 2 * hrefl
  rw [e] at T
  refine T.congr' (hlt.mono fun x hx => ?_)
  obtain ⟨-, -, a1, a2, a3, a4, a5⟩ := isShapes_ofReal hx
  have hs := sum_dilog a1 a2 a3 a4 a5
  show log (shapeOne x) * log (1 - shapeOne x) + 2 * cLiTwoExt (shapeOne x) +
    log (shapeTwo x) * log (1 - shapeTwo x) + 2 * cLiTwoExt (shapeTwo x) - Real.pi ^ 2 / 3 =
      2 * chernSimonsCS x - Real.pi * I * x
  rw [chernSimonsCS, chernSimonsS, longitudeC]
  linear_combination 2 * hs + Real.pi * I * a5

end MathlibExt.MurakamiYokota
