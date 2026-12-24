import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.AbsTermNonneg
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.NormCFactRoot
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RacahTermRoot
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactPos
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RootPowSub
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.SixJSqEq

/-!
# The regular part of the 6j-symbol

Archimedean step: T3 exists_regular

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

/-- The regular part of the square of the `6j`-symbol. -/
theorem exists_regular {n : ℕ} (hn : 3 ≤ n) {c : Fin 6 → ℕ}
    (hc : ∀ i, Admissible (c ∘ triple i)) (h1 : ∀ i, n ≤ halfSum (c ∘ triple i) + 1)
    (h1' : ∀ i, halfSum (c ∘ triple i) + 1 < 2 * n)
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n)
    (h3 : ∀ i j, excess (c ∘ triple i) j < n) {q₀ : ℂ} (hslit : q₀ ∈ Complex.slitPlane)
    (hroot : q₀ ^ (1 / 2 : ℂ) = root n) :
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g q₀ ∧ ‖g q₀‖ * ((n : ℝ)⁻¹) ^ 2 = absSixJ n c ∧ ∀ᶠ q in 𝓝 q₀,
      (q ^ (1 / 2 : ℂ)) ^ n - ((q ^ (1 / 2 : ℂ)) ^ n)⁻¹ ≠ 0 → sixJSq (q ^ (1 / 2 : ℂ)) c =
        g q * (((q ^ (1 / 2 : ℂ)) ^ n - ((q ^ (1 / 2 : ℂ)) ^ n)⁻¹)⁻¹) ^ 2 := by
  have hn0 : 0 < n := by omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn0
  have hsin : 0 < Real.sin (Real.pi / n) := by
    refine Real.sin_pos_of_pos_of_lt_pi (by positivity) ?_
    rw [div_lt_iff₀ hnR]
    have : (3 : ℝ) ≤ n := by exact_mod_cast hn
    nlinarith [Real.pi_pos]
  have hd : ‖root n - (root n)⁻¹‖ = 2 * Real.sin (Real.pi / n) := by
    have := root_pow_sub n 1
    rw [pow_one, Nat.cast_one, mul_one] at this
    rw [this, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg]
    positivity
  let ρ : ℂ → ℂ := fun q => q ^ (1 / 2 : ℂ)
  have hρq : ρ q₀ = root n := hroot
  have hρ : AnalyticAt ℂ ρ q₀ := AnalyticAt.cpow analyticAt_id analyticAt_const hslit
  have hρ0 : ρ q₀ ≠ 0 := by
    rw [hρq]
    exact Complex.exp_ne_zero _
  have hF : ∀ k, AnalyticAt ℂ (fun q => cFact n (ρ q) k) q₀ := fun k => by
    unfold cFact dropFactor
    refine Finset.analyticAt_fun_prod _ fun j _ => ?_
    split_ifs
    · exact analyticAt_const
    · exact (hρ.pow _).sub ((hρ.pow _).inv (pow_ne_zero _ hρ0))
  have hFn : ∀ k, k < 2 * n → cFact n (ρ q₀) k ≠ 0 := fun k hk => by
    rw [hρq, ← norm_ne_zero_iff, norm_cFact_root hn0]
    exact (regFact_pos hk).ne'
  have hD : AnalyticAt ℂ (fun q => ρ q - (ρ q)⁻¹) q₀ := hρ.sub (hρ.inv hρ0)
  have hT : ∀ z ∈ racahRange c, AnalyticAt ℂ (fun q => racahTerm n (ρ q) c z) q₀ := by
    intro z hz
    obtain ⟨-, hz1, hz2⟩ := mem_filter.1 hz
    refine (analyticAt_const.mul (hF _)).div ((Finset.analyticAt_fun_prod _ fun i _ => hF _).mul
      (Finset.analyticAt_fun_prod _ fun i _ => hF _)) (mul_ne_zero
        (prod_ne_zero_iff.2 fun i _ => hFn _ ?_) (prod_ne_zero_iff.2 fun i _ => hFn _ ?_))
    · have := h2 i 0
      have := hz2 0
      omega
    · have := h2 0 i
      have := hz1 0
      omega
  let g : ℂ → ℂ := fun q => (ρ q - (ρ q)⁻¹) ^ 2 *
    (∏ i, (∏ j, cFact n (ρ q) (excess (c ∘ triple i) j)) /
      cFact n (ρ q) (halfSum (c ∘ triple i) + 1)) *
        ((Complex.I ^ (∑ i, c i))⁻¹ * ∑ z ∈ racahRange c, racahTerm n (ρ q) c z) ^ 2
  have hg : AnalyticAt ℂ g q₀ :=
    ((hD.pow 2).mul (Finset.analyticAt_fun_prod _ fun i _ =>
      (Finset.analyticAt_fun_prod _ fun j _ => hF _).div (hF _) (hFn _ (h1' i)))).mul
        ((analyticAt_const.mul (Finset.analyticAt_fun_sum _ hT)).pow 2)
  have hD0 : ρ q₀ - (ρ q₀)⁻¹ ≠ 0 := by
    rw [hρq, ← norm_ne_zero_iff, hd]
    positivity
  refine ⟨g, hg, ?_, ?_⟩
  · have hs : ∑ z ∈ racahRange c, racahTerm n (root n) c z =
        (-1) ^ (n + 1) * ((∑ z ∈ racahRange c, absTerm n c z : ℝ) : ℂ) := by
      rw [Complex.ofReal_sum, mul_sum]
      exact sum_congr rfl fun z hz => racahTerm_root hn0 hc h1 h2 hz
    simp only [g, hρq, hs, norm_mul, norm_pow, norm_prod, norm_div, norm_cFact_root hn0, hd,
      norm_inv, Complex.norm_I, one_pow, inv_one, one_mul, norm_neg, norm_one, Complex.norm_real,
      Real.norm_of_nonneg (sum_nonneg fun z _ => absTerm_nonneg n c z), absSixJ]
    ring
  · filter_upwards [hD.continuousAt.eventually_ne hD0] with q hq hu
    exact sixJSq_eq hn0 hc h1 h2 h3 hq hu

end QOU.HyperbolicVolume.TruncatedTetrahedron
