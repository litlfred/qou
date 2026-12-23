import QOU.Transcendental.WeilRH.PowerSums
import Mathlib.Algebra.BigOperators.Field

/-!
# One-sided growth of power sums bounds the moduli

If the real parts of the power sums `∑ βᵢ ^ r` are eventually at most `ρ ^ r`, for every `ρ > 1`,
then every `|βᵢ| ≤ 1`. Only an upper bound on the real part is assumed: at the times when the
terms of largest modulus are all close to the positive real axis, the real part is as large as
the sum of their moduli.

`norm_le_of_powerSum_re_le` applies this to `(αᵢ / s) ^ m`: it is enough to control the power
sums along the multiples of one `m > 0`. (Along `a + m ℕ` with `a` not divisible by `m` the
statement is false: `α` and `-α` cancel at every odd exponent.)
-/

set_option autoImplicit false

open Filter

namespace RiemannRoch

variable {ι : Type*} [Fintype ι]

/-- **Subexponential one-sided growth.** -/
theorem norm_le_one_of_powerSum_re_le (β : ι → ℂ)
    (h : ∀ ρ : ℝ, 1 < ρ → ∀ᶠ r : ℕ in atTop, (∑ i, β i ^ r).re ≤ ρ ^ r) (i₀ : ι) :
    ‖β i₀‖ ≤ 1 := by
  by_contra hcon
  push_neg at hcon
  have hne : (Finset.univ : Finset ι).Nonempty := ⟨i₀, Finset.mem_univ _⟩
  set ρ := Finset.univ.sup' hne fun i => ‖β i‖ with hρ
  have hle : ∀ i, ‖β i‖ ≤ ρ := fun i => Finset.le_sup' (fun i => ‖β i‖) (Finset.mem_univ i)
  have hρ1 : 1 < ρ := lt_of_lt_of_le hcon (hle i₀)
  have hρ0 : 0 < ρ := by linarith
  have hρC : (ρ : ℂ) ≠ 0 := by exact_mod_cast hρ0.ne'
  obtain ⟨i₁, -, hi₁⟩ := Finset.exists_mem_eq_sup' hne fun i => ‖β i‖
  set T := Finset.univ.filter fun i => ‖β i‖ = ρ with hT
  have hTne : T.Nonempty := ⟨i₁, by simp [hT, ← hi₁, hρ]⟩
  set S := Finset.univ.filter fun i => ¬ ‖β i‖ = ρ with hS
  have hsmall : Tendsto (fun d : ℕ => ∑ i ∈ S, (‖β i‖ / ρ) ^ d) atTop (nhds 0) := by
    rw [show (0 : ℝ) = ∑ i ∈ S, (0 : ℝ) by simp]
    refine tendsto_finset_sum _ fun i hi => ?_
    refine tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) ?_
    rw [div_lt_one hρ0]
    exact lt_of_le_of_ne (hle i) (Finset.mem_filter.1 hi).2
  -- a rate strictly between `1` and `ρ`
  set μ := (1 + ρ) / 2 with hμ
  have hμ1 : 1 < μ := by linarith
  have hμρ : Tendsto (fun d : ℕ => (μ / ρ) ^ d) atTop (nhds 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) (by rw [div_lt_one hρ0]; linarith)
  obtain ⟨R, hR⟩ := eventually_atTop.1 ((h μ hμ1).and
    ((hsmall.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / 4 by norm_num))).and
      (hμρ.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / 4 by norm_num)))))
  let γ : T → ℂ := fun i => β i / ρ
  have hγ : ∀ i, ‖γ i‖ = 1 := by
    intro i
    have := (Finset.mem_filter.1 i.2).2
    simp [γ, this, abs_of_pos hρ0, div_self hρ0.ne']
  obtain ⟨d, hdR, hd⟩ := exists_pow_near_one γ hγ (ε := 1 / 2) (by norm_num) R
  obtain ⟨hup, hrest, hrate⟩ := hR d hdR
  have hsplit : ∑ i, β i ^ d = ((ρ ^ d : ℝ) : ℂ) * (∑ i ∈ T, (β i / ρ) ^ d +
      ∑ i ∈ S, (β i / ρ) ^ d) := by
    have hterm : ∀ i, ((ρ ^ d : ℝ) : ℂ) * (β i / ρ) ^ d = β i ^ d := fun i => by
      rw [Complex.ofReal_pow, div_pow, mul_div_cancel₀ _ (pow_ne_zero _ hρC)]
    rw [mul_add, Finset.mul_sum, Finset.mul_sum]
    simp_rw [hterm]
    rw [hT, hS, Finset.sum_filter_add_sum_filter_not]
  have hmain : (1 : ℝ) / 2 ≤ (∑ i ∈ T, (β i / ρ) ^ d).re := by
    have h1 : ∀ i ∈ T, (1 : ℝ) / 2 ≤ ((β i / ρ) ^ d).re := by
      intro i hi
      have h2 := Complex.abs_re_le_norm ((β i / ρ) ^ d - 1)
      rw [Complex.sub_re, Complex.one_re] at h2
      linarith [(abs_lt.1 (lt_of_le_of_lt h2 (hd ⟨i, hi⟩))).1]
    have hTc : (1 : ℝ) ≤ T.card := by exact_mod_cast hTne.card_pos
    rw [Complex.re_sum]
    calc (1 : ℝ) / 2 ≤ ∑ i ∈ T, (1 : ℝ) / 2 := by
          rw [Finset.sum_const, nsmul_eq_mul]; linarith
      _ ≤ _ := Finset.sum_le_sum h1
  have hrem : -(1 / 4 : ℝ) < (∑ i ∈ S, (β i / ρ) ^ d).re := by
    have h1 : ‖∑ i ∈ S, (β i / ρ) ^ d‖ < 1 / 4 := by
      refine lt_of_le_of_lt (norm_sum_le _ _) (lt_of_le_of_lt (le_of_eq ?_) hrest)
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [norm_pow, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ0]
    exact (abs_lt.1 (lt_of_le_of_lt (Complex.abs_re_le_norm _) h1)).1
  rw [hsplit, Complex.re_ofReal_mul, Complex.add_re] at hup
  have hpos : 0 < ρ ^ d := by positivity
  rw [div_pow, div_lt_iff₀ hpos] at hrate
  nlinarith

/-- **Power sums along the multiples of `m`.** If, for every `ρ > 1`, eventually
`Re ∑ αᵢ ^ (m r) ≤ ρ ^ r s ^ (m r)`, then every `|αᵢ| ≤ s`. -/
theorem norm_le_of_powerSum_re_le {s : ℝ} (hs : 0 < s) (α : ι → ℂ) {m : ℕ} (hm : m ≠ 0)
    (h : ∀ ρ : ℝ, 1 < ρ → ∀ᶠ r : ℕ in atTop, (∑ i, α i ^ (m * r)).re ≤ ρ ^ r * s ^ (m * r))
    (i : ι) : ‖α i‖ ≤ s := by
  have key := norm_le_one_of_powerSum_re_le (fun i => (α i / s) ^ m) (fun ρ hρ => by
    filter_upwards [h ρ hρ] with r hr
    have e : ∑ i, ((α i / (s : ℂ)) ^ m) ^ r =
        (∑ i, α i ^ (m * r)) / ((s ^ (m * r) : ℝ) : ℂ) := by
      rw [Finset.sum_div]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← pow_mul, div_pow, Complex.ofReal_pow]
    rw [e, Complex.div_ofReal_re, div_le_iff₀ (by positivity)]
    exact hr) i
  rw [norm_pow, pow_le_one_iff_of_nonneg (norm_nonneg _) hm, norm_div, Complex.norm_real,
    Real.norm_eq_abs, abs_of_pos hs, div_le_one hs] at key
  exact key

/-- A bounded factor is subexponential. -/
theorem eventually_const_le_pow (C : ℝ) {ρ : ℝ} (hρ : 1 < ρ) : ∀ᶠ r : ℕ in atTop, C ≤ ρ ^ r :=
  (tendsto_pow_atTop_atTop_of_one_lt hρ).eventually_ge_atTop C

omit [Fintype ι] in
/-- If `|αᵢ| ≤ √q` for all `i` and `αᵢ α_{σ i} = q` for a map `σ`, then `|αᵢ| = √q`. -/
theorem norm_eq_sqrt_of_pairing {q : ℝ} (hq : 0 < q) (α : ι → ℂ) (σ : ι → ι)
    (hσ : ∀ i, α i * α (σ i) = q) (h : ∀ i, ‖α i‖ ≤ √q) (i : ι) : ‖α i‖ = √q := by
  have hs : 0 < √q := Real.sqrt_pos.2 hq
  refine le_antisymm (h i) ?_
  have h1 : ‖α i‖ * ‖α (σ i)‖ = √q * √q := by
    rw [← norm_mul, hσ, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hq,
      Real.mul_self_sqrt hq.le]
  by_contra hlt
  push_neg at hlt
  have := mul_le_mul_of_nonneg_left (h (σ i)) (norm_nonneg (α i))
  have := mul_lt_mul_of_pos_right hlt hs
  linarith

end RiemannRoch
