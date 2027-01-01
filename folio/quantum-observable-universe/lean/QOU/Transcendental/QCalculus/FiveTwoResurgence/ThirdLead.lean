import QOU.Transcendental.QCalculus.FiveTwoResurgence.Quad
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdAxis
import QOU.Transcendental.MathlibExt.StateAxis.RaysAgree
import QOU.Transcendental.QCalculus.FiveTwoResurgence.StNorm

/-!
# The leading coefficient at the real critical point

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 third_lead
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FigureEightResurgence (csq csq_spec) in
/-- **The leading coefficient at the real saddle point.** If the power series with coefficients `b` is asymptotic to the normalised integral at
`ζ = −1/b`, then `b₀ = −i √(p/(2p + 3))` with the plastic number `p`. So `b₀² (3 − 2ξ) = ξ` for the real root `ξ = −p` of `ξ³ = ξ − 1`, and `b₀ ≠ 0`. The limit on the imaginary axis and the limit on the
real axis agree, since the function is bounded in the quadrant between them. -/
theorem third_lead {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {r : ℝ} (hr : 0 < r)
    {b : ℕ → ℂ} (as : ∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
      ‖lf G (-1) (I * thirdExpo c) (-(t : ℂ)) - ∑ n ∈ Finset.range N, b n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) :
    b 0 = -I * (√(p / (2 * p + 3)) : ℝ) ∧ b 0 ^ 2 * (3 + 2 * p) = -p ∧ b 0 ≠ 0 := by
  have p1 := h.p1
  obtain ⟨g, hg⟩ : ∃ g : ℂ → ℂ, ∀ σ, g σ = st G (-1) (csq σ) * exp (-(I * thirdExpo c) / σ) := ⟨_, fun _ => rfl⟩
  have gl : ∀ t : ℂ, lf G (-1) (I * thirdExpo c) (-t) = g t := fun t => by
    rw [lf, hg, neg_neg, div_neg, neg_div]
  obtain ⟨C₁, hC⟩ := as 1
  have lA : Tendsto (fun t : ℝ => g t) (𝓝[>] 0) (𝓝 (b 0)) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    have t0 : Tendsto (fun t : ℝ => C₁ * t ^ 1) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous fun t : ℝ => C₁ * t ^ 1 := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    refine squeeze_zero' (Eventually.of_forall fun t => norm_nonneg _) ?_ t0
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (half_pos hr))] with t h1 h2
    simpa [gl] using hC t ⟨h1, h2⟩
  have lB : Tendsto (fun t : ℝ => g (t * I)) (𝓝[>] 0) (𝓝 (-I * (√(p / (2 * p + 3)) : ℝ))) := by
    simpa only [hg] using third_axis h hG
  -- both sides are bounded near `0`
  obtain ⟨C, hCd⟩ : ∃ C, C = max ‖b 0‖ ‖(-I * (√(p / (2 * p + 3)) : ℝ) : ℂ)‖ + 1 := ⟨_, rfl⟩
  have ev : ∀ᶠ t : ℝ in 𝓝[>] 0, ‖g t‖ ≤ C ∧ ‖g (t * I)‖ ≤ C := by
    have k1 := lA.norm.eventually (gt_mem_nhds (show ‖b 0‖ < C by rw [hCd]; linarith [le_max_left ‖b 0‖ ‖(-I * (√(p / (2 * p + 3)) : ℝ) : ℂ)‖]))
    have k2 := lB.norm.eventually (gt_mem_nhds (show ‖(-I * (√(p / (2 * p + 3)) : ℝ) : ℂ)‖ < C by
      rw [hCd]; linarith [le_max_right ‖b 0‖ ‖(-I * (√(p / (2 * p + 3)) : ℝ) : ℂ)‖]))
    exact (k1.and k2).mono fun t h => ⟨h.1.le, h.2.le⟩
  obtain ⟨t₀, t0, ht⟩ := mem_nhdsGT_iff_exists_Ioc_subset.1 ev
  have t0 : 0 < t₀ := t0
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = min t₀ (1 / 2) := ⟨_, rfl⟩
  have ρ0 : 0 < ρ := by rw [hρ]; positivity
  have ρt : ρ ≤ t₀ := hρ ▸ min_le_left _ _
  have ρ1 : ρ ≤ 1 / 2 := hρ ▸ min_le_right _ _
  have ng : ∀ (σ b : ℂ), 0 ≤ σ.re → σ ≠ 0 → 0 < b.re → b ^ 2 = σ → ‖g σ‖ = ‖st G (-1) b‖ * Real.exp ((-(I * thirdExpo c) / σ).re) :=
    fun σ b h1 h2 h3 h4 => by
      rw [hg, norm_mul, norm_exp, (csq_spec h2 h1).2.2.2.2.2.2.2.2 b h3 h4]
  obtain ⟨C', bd⟩ := quad (A := 2) (D := 1) rfl two_ne_zero one_ne_zero hG hG' (m := -1) (by norm_num) (-(I * thirdExpo c)) (r := ρ) (C := C)
    (N := 0) ρ0 (by linarith)
    (fun t h1 h2 => by
      have k := (ht ⟨h1, h2.trans ρt⟩).1
      rw [ng t (√t : ℝ) (by simpa using h1.le) (by exact_mod_cast h1.ne') (by simpa using Real.sqrt_pos.2 h1)
        (by rw [← ofReal_pow, Real.sq_sqrt h1.le]), div_ofReal_re] at k
      rwa [pow_zero, one_mul])
    (fun t b h1 h2 h3 h4 => by
      have k := (ht ⟨h1, h2.trans ρt⟩).2
      rw [ng (t * I) b (by simp) (by simp [h1.ne']) h3 h4] at k
      have e : (-(I * thirdExpo c) / (t * I)).re = (-(I * thirdExpo c)).im / t := by
        have tc : (t : ℂ) ≠ 0 := by exact_mod_cast h1.ne'
        rw [show -(I * thirdExpo c) / (t * I) = ((-thirdExpo c / t : ℝ) : ℂ) by push_cast; field_simp [I_ne_zero], ofReal_re]
        simp
      rw [e] at k
      rwa [pow_zero, one_mul])
  have key := Complex.StateAxis.rays_agree (g := g) (r := ρ / 4) (C := C') (by positivity) (fun σ s0 s1 s2 s3 => ⟨?_, ?_⟩) lA lB
  · refine ⟨key, ?_, ?_⟩ <;> rw [key]
    · have q : (√(p / (2 * p + 3)) : ℝ) ^ 2 * (3 + 2 * p) = p := by
        rw [Real.sq_sqrt (by positivity)]; field_simp; ring
      have qc := congrArg (fun x : ℝ => (x : ℂ)) q
      push_cast at qc
      linear_combination ((√(p / (2 * p + 3)) : ℝ) : ℂ) ^ 2 * (3 + 2 * p) * I_sq - qc
    have : 0 < √(p / (2 * p + 3)) := Real.sqrt_pos.2 (by positivity)
    exact mul_ne_zero (neg_ne_zero.2 I_ne_zero) (by exact_mod_cast this.ne')
  · rw [show g = _ from funext hg]
    obtain ⟨-, sq, pos, -, -, an, -⟩ := csq_spec s0 s1
    have small : ‖csq σ‖ < 1 := by
      have : ‖csq σ‖ ^ 2 < 1 := by rw [← norm_pow, sq]; linarith
      exact lt_of_pow_lt_pow_left₀ 2 zero_le_one (by rwa [one_pow])
    have h1 : DifferentiableAt ℂ (fun σ => st G (-1) (csq σ)) σ :=
      ((st_conj (A := 2) (D := 1) rfl two_ne_zero one_ne_zero hG hG' (-1) pos small).1.fun_comp an).differentiableAt
    exact h1.mul ((differentiableAt_const _).div differentiableAt_id s0).cexp
  · have := bd σ s0 s1 s2 s3
    rwa [pow_zero, one_mul, ← hg] at this

end QOU.QCalculus.FiveTwoResurgence
