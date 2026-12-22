import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.PoincareLemma
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.IntegralCurlDotGrad
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.ExistsCutoff
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.HelicityPushVFPullPot

/-!
# `KhesinHelicityR3`: `helicity_eq_of_curl_eq`

The helicity does not depend on the choice of potential. The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 helicity_eq_of_curl_eq
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory

/-- **Gauge invariance of helicity.** For a compactly supported field `ξ` on `ℝ³` and any two `C¹`
potentials with `curl A = curl A' = ξ`, `H(ξ, A) = H(ξ, A')`. The difference `A − A'` has zero curl,
so it is a gradient `∇f`; cutting `f` off outside a ball that contains the support of `ξ` does not
change `∫ ξ ⬝ᵥ ∇f`, and that integral is zero because `ξ` is a curl. This is the "independent of the
choice of primitive" clause of Khesin's Def. 2.1. -/
theorem helicity_eq_of_curl_eq {ξ A A' : E3 → E3} (hξ : HasCompactSupport ξ)
    (hA : ContDiff ℝ 1 A) (hA' : ContDiff ℝ 1 A') (hcurl : ∀ y, curl A y = ξ y)
    (hcurl' : ∀ y, curl A' y = ξ y) : helicity ξ A = helicity ξ A' := by
  have hAd := hA.differentiable le_rfl
  have hAd' := hA'.differentiable le_rfl
  set B : E3 → E3 := fun y => A y - A' y with hBdef
  have hB : ContDiff ℝ 1 B := hA.sub hA'
  have hcB : ∀ y, curl B y = 0 := fun y => by
    have h1 : curl B y = curl A y - curl A' y := by
      rw [curl_eq_classical (hB.differentiable le_rfl y), curl_eq_classical (hAd y),
        curl_eq_classical (hAd' y), show fderiv ℝ B y = _ from fderiv_fun_sub (hAd y) (hAd' y)]
      ext i; fin_cases i <;> simp <;> ring
    rw [h1, hcurl, hcurl', sub_self]
  set f := radialPrimitive B
  have hf := fderiv_radialPrimitive hB hcB
  have hf2 : ContDiff ℝ 2 f := by
    rw [show (2 : WithTop ℕ∞) = 1 + 1 from rfl, contDiff_succ_iff_fderiv]
    have hfd : fderiv ℝ f
        = fun x => ∑ i, B x i • (ContinuousLinearMap.proj i : E3 →L[ℝ] ℝ) := by
      ext1 x; ext1 h
      rw [(hf x).2 h]
      simp [dotProduct]
    refine ⟨fun x => (hf x).1, by simp, ?_⟩
    rw [hfd]
    exact ContDiff.sum fun i _ => (contDiff_pi.mp hB i).smul contDiff_const
  obtain ⟨R, hR0, hR⟩ := hξ.isCompact.isBounded.subset_ball_lt 0 0
  obtain ⟨χ, hχ, hχs, hχ1⟩ := exists_cutoff hR0
  have hg : ContDiff ℝ 2 fun y => χ y * f y := hχ.mul hf2
  have h0 := integral_curl_dot_grad hA hg hχs.mul_right
  have hpt : ∀ y, curl A y ⬝ᵥ (fun i => fderiv ℝ (fun y => χ y * f y) y (e i)) = ξ y ⬝ᵥ B y := by
    intro y
    rw [hcurl]
    by_cases hy : ξ y = 0
    · simp [hy]
    have hyR : y ∈ Metric.ball (0 : E3) R := hR (subset_closure hy)
    have hev : (fun y => χ y * f y) =ᶠ[nhds y] f :=
      Filter.eventually_of_mem (Metric.isOpen_ball.mem_nhds hyR) fun z hz => by
        simp [hχ1 z hz]
    rw [hev.fderiv_eq]
    congr 1; ext i
    rw [(hf y).2]; simp
  simp_rw [hpt] at h0
  have hξc : Continuous ξ := by
    rw [show ξ = curl A from funext fun y => (hcurl y).symm]
    rw [show curl A = _ from funext fun y => curl_eq_classical (hAd y)]
    have hD : ∀ j k, Continuous fun y => fderiv ℝ A y (e j) k := fun j k =>
      (continuous_apply k).comp ((hA.continuous_fderiv le_rfl).clm_apply continuous_const)
    refine continuous_pi fun i => ?_
    fin_cases i <;> simpa using (hD _ _).sub (hD _ _)
  have hint : ∀ P : E3 → E3, Continuous P → Integrable fun y => ξ y ⬝ᵥ P y := fun P hP => by
    refine (hξc.dotProduct hP).integrable_of_hasCompactSupport ?_
    exact hξ.mono fun y hy h => hy (by simp [h])
  unfold helicity
  rw [← sub_eq_zero, ← integral_sub (hint A hA.continuous) (hint A' hA'.continuous), ← h0]
  simp only [hBdef, ← dotProduct_sub, Pi.sub_def]

end QOU.FluidDynamics.KhesinHelicityR3
