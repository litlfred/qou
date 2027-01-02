import QOU.Transcendental.MathlibExt.StateAxis.BentCorner
import QOU.Transcendental.MathlibExt.StateAxis.SteepLimit
import QOU.Transcendental.MathlibExt.StateAxis.PhaseReal
import QOU.Transcendental.MathlibExt.StateAxis.ArcStrict

/-!
# The value on the ray b² = it for the real critical point

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_limit
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- **The leading term along `b² = it`, `t → 0+`.** With `r = −1 + ic` the real critical point of the exponent and `a < 0` the second derivative
there, `G(−b⁻¹, b) e^{−upper(r)/t} → (1 + i)/4 · √2 · √(2π/(−a))`. -/
theorem bent_limit {G : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) {c : ℝ} (c0 : 0.257 < c) (c1 : c < 0.2745)
    (crit : upperDer 2 (-1) (-1 + c * I) = 0) {a : ℝ} (ha : a < 0) (h2 : HasDerivAt (upperDer 2 (-1)) a (-1 + c * I)) {b : ℝ → ℂ}
    (hb : ∀ t, 0 < t → 0 < (b t).re ∧ b t ^ 2 = t * I) :
    Tendsto (fun t : ℝ => G (-(b t)⁻¹) (b t) * exp (-(upper 2 (-1) (-1 + c * I) / t : ℝ))) (𝓝[>] 0)
      (𝓝 ((1 + I) / 4 * (√2 : ℝ) * (√(2 * Real.pi / -a) : ℝ))) := by
  have pi := Real.pi_pos
  obtain ⟨M, hM⟩ : ∃ M, M = upper 2 (-1) (-1 + c * I) := ⟨_, rfl⟩
  obtain ⟨η₀, η0, fall, lim⟩ := steep_limit (A := 2) (D := 1) rfl (-1) (r := -1 + c * I) (by simp; linarith) (by simp) ha h2 crit hb
  obtain ⟨s₀, hs⟩ : ∃ s₀, s₀ = min (η₀ / 2) (c / 4) := ⟨_, rfl⟩
  have s0 : 0 < s₀ := by rw [hs]; exact lt_min (by positivity) (by linarith)
  have s1 : s₀ ≤ c / 4 := hs ▸ min_le_right _ _
  have s2 : 2 * s₀ ≤ η₀ := by have : s₀ ≤ η₀ / 2 := hs ▸ min_le_left _ _; linarith
  have sn : ∀ v : ℝ, 0 < v → v < 1 → 0 < Real.sin (Real.pi * v) := fun v h1 h2 =>
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith)
  -- the four points
  have m1 : upper 2 (-1) (-1 + c * I + s₀ * (1 - I)) < M := by
    rw [hM]
    refine arc_strict 2 (-1) s0 (by simp [sq]) (by rw [crit, mul_zero]; simp) fun s h1 h2 => ⟨by simp; linarith, fun h => ?_⟩
    have re : (-1 + c * I + s * (1 - I)).re = s - 1 := by simp; ring
    rw [re, mul_sub, mul_one, Real.sin_sub_pi, show ((1 - I) ^ 2 : ℂ).im = (-2 : ℝ) by simp [sq]; norm_num]
    linarith [sn s h (by linarith)]
  have m2 : upper 2 (-1) (-1 + c * I + s₀ * (-1 - I)) < M := by
    rw [hM]
    refine arc_strict 2 (-1) s0 (by simp [sq]) (by rw [crit, mul_zero]; simp) fun s h1 h2 => ⟨by simp; linarith, fun h => ?_⟩
    have re : (-1 + c * I + s * (-1 - I)).re = -(s + 1) := by simp
    rw [re, mul_neg, mul_add, mul_one, Real.sin_neg, Real.sin_add_pi, neg_neg, show ((-1 - I) ^ 2 : ℂ).im = (2 : ℝ) by simp [sq]; norm_num]
    linarith [sn s h (by linarith)]
  have hz : ∀ x : ℝ, |x| = 2 * s₀ → upper 2 (-1) (-1 + c * I + (x : ℂ)) < M := fun x hx => by
    have := fall x (by rw [hx]; exact s2)
    rw [sub_re, (phase_deriv 2 (-1) (by simp; linarith)).2.2, (phase_deriv 2 (-1) (by simp; linarith)).2.2, ← hM, ← sq_abs, hx] at this
    have : 0 < -a / 4 * (2 * s₀) ^ 2 := by have : 0 < -a / 4 := by linarith
                                           positivity
    linarith
  have m3 := hz (2 * s₀) (abs_of_pos (by positivity))
  have m4 := hz (-(2 * s₀)) (by rw [abs_neg, abs_of_pos (by positivity)])
  obtain ⟨M', hM'⟩ : ∃ M', M' = max (max (upper 2 (-1) (-1 + c * I + s₀ * (1 - I))) (upper 2 (-1) (-1 + c * I + s₀ * (-1 - I))))
    (max (upper 2 (-1) (-1 + c * I + ((2 * s₀ : ℝ) : ℂ))) (upper 2 (-1) (-1 + c * I + ((-(2 * s₀) : ℝ) : ℂ)))) := ⟨_, rfl⟩
  have lt : M' < M := by rw [hM']; exact max_lt (max_lt m1 m2) (max_lt m3 m4)
  obtain ⟨C, C0, hC⟩ := bent_corner hG c0 c1 crit (M := M') s0 s1 (hM' ▸ (le_max_left _ _).trans (le_max_left _ _))
    (hM' ▸ (le_max_right _ _).trans (le_max_left _ _)) (hM' ▸ (le_max_left _ _).trans (le_max_right _ _))
    (hM' ▸ (le_max_right _ _).trans (le_max_right _ _))
  have L := (lim (2 * s₀) (by positivity) s2).const_mul ((1 + I) / 4 * (√2 : ℝ))
  have re : ∀ t : ℝ, 0 < t → (b t).re = √t / √2 := fun t ht => by
    obtain ⟨b1, b2⟩ := hb t ht
    rw [← Real.sqrt_div ht.le]
    rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by positivity) b1.le]
    linarith [(axis_root ht b2).2]
  -- the difference is exponentially small
  have small : Tendsto (fun t : ℝ => G (-(b t)⁻¹) (b t) * exp (-(M / t : ℝ)) -
      (1 + I) / 4 * (√2 : ℝ) * (((√t)⁻¹ : ℂ) * (exp (-(phase 2 (-1) (-1 + c * I) / t + Real.pi * I * ((2 : ℕ) / 2 + (-1 : ℝ)))) *
        ∫ x in (-(2 * s₀))..(2 * s₀), powKernel 2 1 (b t) (((-1 : ℝ) : ℂ) / b t) ((1 + b t ^ 2 + (-1 + c * I + x)) / (2 * b t)))))
      (𝓝[>] 0) (𝓝 0) := by
    have z : Tendsto (fun t : ℝ => C * √2 / (M - M') * √t) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous fun t : ℝ => C * √2 / (M - M') * √t := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    refine squeeze_zero_norm' ?_ z
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (show (0 : ℝ) < (2 * Real.pi)⁻¹ by positivity))] with t ht h'
    have ht : 0 < t := ht
    have t1 : 2 * Real.pi * t ≤ 1 := by
      have := mul_le_mul_of_nonneg_left (mem_Iic.1 h') (by positivity : 0 ≤ 2 * Real.pi)
      rwa [mul_inv_cancel₀ (by positivity)] at this
    obtain ⟨b1, b2⟩ := hb t ht
    have k := hC t (b t) ht t1 b1 b2
    have q : 0 < √t := Real.sqrt_pos.2 ht
    have q2 : (0 : ℝ) < √2 := by positivity
    have qc : (√t : ℂ) ≠ 0 := by exact_mod_cast q.ne'
    have q2c : (√2 : ℂ) ≠ 0 := by exact_mod_cast q2.ne'
    generalize (∫ x in (-(2 * s₀))..(2 * s₀), powKernel 2 1 (b t) (((-1 : ℝ) : ℂ) / b t) ((1 + b t ^ 2 + (-1 + c * I + x)) / (2 * b t))) = J at k ⊢
    rw [phase_real, ← hM]
    have e : exp (-(((M : ℝ) : ℂ) / t + Real.pi * I * ((2 : ℕ) / 2 + (-1 : ℝ)))) = exp (-(M / t : ℝ)) := by
      congr 1; push_cast; ring
    rw [e, show G (-(b t)⁻¹) (b t) * exp (-(M / t : ℝ)) - (1 + I) / 4 * (√2 : ℝ) * (((√t)⁻¹ : ℂ) * (exp (-(M / t : ℝ)) * J)) =
      (G (-(b t)⁻¹) (b t) - (1 + I) / (4 * (b t).re) * J) * exp (-(M / t : ℝ)) by
        rw [re t ht]; push_cast; field_simp, norm_mul, ← ofReal_neg, ← ofReal_exp, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
    refine (mul_le_mul_of_nonneg_right k (Real.exp_pos _).le).trans ?_
    have ex : Real.exp (M' / t) * Real.exp (-(M / t)) ≤ t / (M - M') := by
      rw [← Real.exp_add, show M' / t + -(M / t) = -((M - M') / t) by ring, Real.exp_neg]
      have p : 0 < (M - M') / t := div_pos (by linarith) ht
      refine (inv_anti₀ p (by linarith [Real.add_one_le_exp ((M - M') / t)])).trans (le_of_eq ?_)
      rw [inv_div]
    calc C * ((b t).re⁻¹ * Real.exp (M' / t)) * Real.exp (-(M / t)) = C * (b t).re⁻¹ * (Real.exp (M' / t) * Real.exp (-(M / t))) := by ring
      _ ≤ C * (b t).re⁻¹ * (t / (M - M')) := by gcongr
      _ = C * √2 / (M - M') * √t := by
        rw [re t ht]; nth_rw 2 [← Real.sq_sqrt ht.le]; field_simp
  rw [← hM]
  have := small.add L
  rw [zero_add] at this
  refine this.congr fun t => ?_
  ring

end Complex.StateAxis
