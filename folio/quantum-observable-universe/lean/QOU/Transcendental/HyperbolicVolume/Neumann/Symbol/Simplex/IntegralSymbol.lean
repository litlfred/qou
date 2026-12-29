import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.CurlCorner
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.ThetaComp
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# The integral of `df ∧ dg` over a triangle

It is the integral of `½ (f dg - g df)` over the boundary.

Archimedean step: T3 integral_symbol_corner
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set

/-- **The integral of `df ∧ dg` over a triangle.** -/
theorem integral_symbol_corner {f g : (Fin 2 → ℝ) → ℂ} {U : Set (Fin 2 → ℝ)} (hU : IsOpen U) (hS : corner ℝ 2 ⊆ U) (hf : ContDiffOn ℝ 2 f U)
    (hg : ContDiffOn ℝ 2 g U) :
    ∫ r in corner ℝ 2, (fderiv ℝ f r (Pi.single 0 1) * fderiv ℝ g r (Pi.single 1 1) - fderiv ℝ f r (Pi.single 1 1) * fderiv ℝ g r (Pi.single 0 1)) =
      (∫ t in (0 : ℝ)..1, theta (fun t => f ![1 - t, t]) (fun t => g ![1 - t, t]) t) - (∫ t in (0 : ℝ)..1, theta (fun t => f ![0, t]) (fun t => g ![0, t]) t) +
        ∫ t in (0 : ℝ)..1, theta (fun t => f ![t, 0]) (fun t => g ![t, 0]) t := by
  let P : Fin 2 → (Fin 2 → ℝ) → ℂ := fun i r => (f r * fderiv ℝ g r (Pi.single i 1) - g r * fderiv ℝ f r (Pi.single i 1)) / 2
  have hd : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 2 k U → ∀ i, ContDiffOn ℝ 1 (fun r => fderiv ℝ k r (Pi.single i 1)) U := fun hk i =>
    (hk.fderiv_of_isOpen hU (m := 1) (by norm_num)).clm_apply contDiffOn_const
  have hP : ∀ i, ContDiffOn ℝ 1 (P i) U := fun i =>
    (((hf.of_le (by norm_num)).mul (hd hg i)).sub ((hg.of_le (by norm_num)).mul (hd hf i))).div_const 2
  have h1 : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 2 k U → ∀ r ∈ U, DifferentiableAt ℝ k r := fun hk r hr =>
    (hk.contDiffAt (hU.mem_nhds hr)).differentiableAt (by norm_num)
  have hsym : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 2 k U → ∀ r ∈ U, fderiv ℝ (fun r => fderiv ℝ k r (Pi.single 1 1)) r (Pi.single 0 1) =
      fderiv ℝ (fun r => fderiv ℝ k r (Pi.single 0 1)) r (Pi.single 1 1) := fun {k} hk r hr => by
    have h2 : DifferentiableAt ℝ (fderiv ℝ k) r :=
      ((hk.contDiffAt (hU.mem_nhds hr)).fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
    have h3 : ∀ v w, fderiv ℝ (fun r => fderiv ℝ k r v) r w = fderiv ℝ (fderiv ℝ k) r w v := fun v w =>
      congrArg (fun T : (Fin 2 → ℝ) →L[ℝ] ℂ => T w) ((ContinuousLinearMap.apply ℝ ℂ v).hasFDerivAt.comp r h2.hasFDerivAt).fderiv
    rw [h3, h3]
    exact (hk.contDiffAt (hU.mem_nhds hr)).isSymmSndFDerivAt (by simp) _ _
  have key := integral_curl_corner hU hS (hP 0) (hP 1)
  have hm : MeasurableSet (corner ℝ 2) := (isCompact_corner 2).isClosed.measurableSet
  have e0 : ∀ r ∈ corner ℝ 2, fderiv ℝ (P 1) r (Pi.single 0 1) - fderiv ℝ (P 0) r (Pi.single 1 1) =
      fderiv ℝ f r (Pi.single 0 1) * fderiv ℝ g r (Pi.single 1 1) - fderiv ℝ f r (Pi.single 1 1) * fderiv ℝ g r (Pi.single 0 1) := fun r hr => by
    have hr' := hS hr
    have h4 : ∀ i j, fderiv ℝ (P i) r (Pi.single j 1) = (fderiv ℝ f r (Pi.single j 1) * fderiv ℝ g r (Pi.single i 1) +
        f r * fderiv ℝ (fun r => fderiv ℝ g r (Pi.single i 1)) r (Pi.single j 1) - (fderiv ℝ g r (Pi.single j 1) * fderiv ℝ f r (Pi.single i 1) +
        g r * fderiv ℝ (fun r => fderiv ℝ f r (Pi.single i 1)) r (Pi.single j 1))) / 2 := fun i j => by
      have hF := (h1 hf r hr').hasFDerivAt
      have hG := (h1 hg r hr').hasFDerivAt
      have hF' := (((hd hf i).contDiffAt (hU.mem_nhds hr')).differentiableAt (by simp)).hasFDerivAt
      have hG' := (((hd hg i).contDiffAt (hU.mem_nhds hr')).differentiableAt one_ne_zero).hasFDerivAt
      refine (congrArg (fun T : (Fin 2 → ℝ) →L[ℝ] ℂ => T (Pi.single j 1)) (((hF.mul hG').sub (hG.mul hF')).mul_const (2 : ℂ)⁻¹).fderiv).trans ?_
      simp
      ring
    rw [h4, h4, hsym hf r hr', hsym hg r hr']
    ring
  rw [setIntegral_congr_fun hm e0] at key
  rw [key]
  have hmem : ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → a + b ≤ 1 → ![a, b] ∈ U := fun a b h0 h1 h2 =>
    hS ⟨fun j => by fin_cases j <;> assumption, by simpa [Fin.sum_univ_two] using h2⟩
  have hs : (![1, 0] : Fin 2 → ℝ) = Pi.single 0 1 ∧ (![0, 1] : Fin 2 → ℝ) = Pi.single 1 1 ∧
      (![-1, 1] : Fin 2 → ℝ) = Pi.single 1 1 - Pi.single 0 1 := by
    refine ⟨?_, ?_, ?_⟩ <;> funext j <;> fin_cases j <;> simp
  have hpath : ∀ (φ : ℝ → Fin 2 → ℝ) (v : Fin 2 → ℝ), (∀ t, HasDerivAt φ v t) → (∀ t ∈ Icc (0 : ℝ) 1, φ t ∈ U) →
      ∫ t in (0 : ℝ)..1, theta (fun t => f (φ t)) (fun t => g (φ t)) t =
        ∫ t in (0 : ℝ)..1, (f (φ t) * fderiv ℝ g (φ t) v - g (φ t) * fderiv ℝ f (φ t) v) / 2 := fun φ v h2 h3 =>
    intervalIntegral.integral_congr fun t ht => by
      rw [uIcc_of_le zero_le_one] at ht
      exact theta_comp (h2 t) (h1 hf _ (h3 t ht)) (h1 hg _ (h3 t ht))
  rw [hpath (fun t => ![1 - t, t]) ![-1, 1] (fun t => hasDerivAt_pi.2 fun j => by
      fin_cases j
      · exact (hasDerivAt_id t).const_sub 1
      · exact hasDerivAt_id t) fun t ht => hmem _ _ (by linarith [ht.2]) ht.1 (by linarith),
    hpath (fun t => ![0, t]) ![0, 1] (fun t => hasDerivAt_pi.2 fun j => by
      fin_cases j
      · exact hasDerivAt_const t _
      · exact hasDerivAt_id t) fun t ht => hmem _ _ le_rfl ht.1 (by linarith [ht.2]),
    hpath (fun t => ![t, 0]) ![1, 0] (fun t => hasDerivAt_pi.2 fun j => by
      fin_cases j
      · exact hasDerivAt_id t
      · exact hasDerivAt_const t _) fun t ht => hmem _ _ ht.1 le_rfl (by linarith [ht.2])]
  rw [hs.1, hs.2.1, hs.2.2]
  congr 2
  refine intervalIntegral.integral_congr fun t _ => ?_
  simp only [P, map_sub]
  ring

end QOU.HyperbolicVolume.Neumann
