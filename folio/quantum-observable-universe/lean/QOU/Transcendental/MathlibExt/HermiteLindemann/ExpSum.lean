/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.AddMonoidAlgebraInvariant
import Mathlib.NumberTheory.Transcendental.Lindemann.AnalyticalPart
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.Topology.Algebra.Order.Floor

/-!
# A symmetric integer combination of exponentials does not vanish

Let a group `G` act on a domain `L` with a ring homomorphism `φ : L → ℂ`, so that the integral invariants are the integers. An invariant
`E ∈ ℤ[L]` with `E(0) ≠ 0` and algebraic exponents has `∑ E(β) e^{φ(β)} ≠ 0`.

For every large prime `p` there are an integer `n` prime to `p` and an integer polynomial `g` such that
`n e^β - p g(β)` has size at most `Cᵖ/(p-1)!` for every exponent `β ≠ 0` of `E`. If the sum vanished,
then so would `n E(0) + ∑ E(β) n e^β`, the sum over `β ≠ 0`. The symmetric sum `bᴰ ∑ E(β) g(β)` is an
integer, so the integer `bᴰ n E(0) + p (…)`, which is not divisible by `p`, would be smaller than `1`.

Archimedean step: T3 `sum_exp_ne_zero`

-- Ref: [lindemann1882]
-/

set_option autoImplicit false

namespace Complex.HermiteLindemann

open Polynomial Finset Filter Topology

/-- An invariant integer combination of exponentials of algebraic numbers with non-zero constant
coefficient does not vanish. -/
theorem sum_exp_ne_zero {G L : Type*} [Group G] [CommRing L] [IsDomain L] [DecidableEq L]
    [MulSemiringAction G L]
    (φ : L →+* ℂ)
    (hfix : ∀ x : L, IsIntegral ℤ x → (∀ σ : G, σ • x = x) → ∃ t : ℤ, (t : L) = x)
    {E : AddMonoidAlgebra ℤ L} (hE : ∀ (σ : G) (β : L), E.coeff (σ • β) = E.coeff β) (hE0 : E.coeff 0 ≠ 0)
    (halg : ∀ β ∈ E.coeff.support, IsAlgebraic ℤ β) :
    ∑ β ∈ E.coeff.support, (E.coeff β : ℂ) * Complex.exp (φ β) ≠ 0 := by
  intro hsum
  have h0S : (0 : L) ∈ E.coeff.support := Finsupp.mem_support_iff.mpr hE0
  -- a common denominator
  choose! e he0 hei using fun β hβ => (halg β hβ).exists_integral_multiple
  set b : ℤ := ∏ β ∈ E.coeff.support, e β with hb
  have hb0 : b ≠ 0 := prod_ne_zero_iff.mpr he0
  have hbi : ∀ β ∈ E.coeff.support, IsIntegral ℤ ((b : L) * β) := by
    intro β hβ
    obtain ⟨c, hc⟩ := dvd_prod_of_mem e hβ
    have : (b : L) * β = (c : L) * (e β • β) := by
      rw [hb, hc, zsmul_eq_mul]; push_cast; ring
    rw [this]
    exact (isIntegral_algebraMap (R := ℤ) (A := L)).mul (hei β hβ)
  -- an integer polynomial that vanishes at the exponents other than `0`
  have hq : ∀ β ∈ E.coeff.support, β ≠ 0 → ∃ q : ℤ[X], q.coeff 0 ≠ 0 ∧ aeval β q = 0 := fun β hβ h =>
    (halg β hβ).exists_nonzero_coeff_and_aeval_eq_zero (mem_nonZeroDivisors_of_ne_zero h)
  choose! q hq0 hqr using hq
  set S := E.coeff.support.filter (· ≠ 0) with hS
  set f : ℤ[X] := ∏ β ∈ S, q β with hf
  have hf0 : f.eval 0 ≠ 0 := by
    rw [hf, eval_prod, prod_ne_zero_iff]
    intro β hβ
    rw [← coeff_zero_eq_eval_zero]
    exact hq0 β (mem_filter.mp hβ).1 (mem_filter.mp hβ).2
  have hcomp : ∀ (β : L) (g : ℤ[X]), aeval (φ β) g = φ (aeval β g) := fun β g => by
    rw [aeval_def, aeval_def, hom_eval₂]
    congr 1
    exact RingHom.ext_int _ _
  have hroot : ∀ β ∈ S, φ β ∈ f.aroots ℂ := by
    intro β hβ
    rw [mem_aroots]
    refine ⟨fun h => hf0 (by rw [h, eval_zero]), ?_⟩
    rw [hcomp, hf, map_prod, prod_eq_zero hβ (hqr β (mem_filter.mp hβ).1 (mem_filter.mp hβ).2),
      map_zero]
  obtain ⟨c, hc⟩ := LindemannWeierstrass.exp_polynomial_approx f hf0
  -- a large prime
  set W : ℝ := ∑ β ∈ S, |(E.coeff β : ℝ)|
  set K : ℝ := |(b : ℝ)| ^ f.natDegree * |c|
  have hlim : Tendsto (fun m : ℕ => W * K * (K ^ m / m.factorial)) atTop (𝓝 0) := by
    simpa using (FloorSemiring.tendsto_pow_div_factorial_atTop K).const_mul (W * K)
  obtain ⟨m₀, hm₀⟩ := (hlim.eventually (gt_mem_nhds one_pos)).exists_forall_of_atTop
  obtain ⟨p, hple, hp⟩ := Nat.exists_infinite_primes
    (m₀ + (eval 0 f).natAbs + b.natAbs + (E.coeff 0).natAbs + 1)
  obtain ⟨n, hpn, g, hgdeg, hg⟩ := hc p (by omega) hp
  set D := p * f.natDegree
  obtain ⟨t, ht⟩ :=
    AddMonoidAlgebra.exists_int_eq_sum_aeval hfix hE hbi (hgdeg.trans (Nat.sub_le D 1))
  -- the integer, prime to `p`
  set N : ℤ := n * E.coeff 0 * b ^ D + p * (t - b ^ D * E.coeff 0 * g.coeff 0) with hN
  have hpN : ¬ (p : ℤ) ∣ N := by
    intro h
    have hp' : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp
    have hsmall : ∀ z : ℤ, z ≠ 0 → z.natAbs < p → ¬ (p : ℤ) ∣ z := fun z hz hlt hd =>
      absurd (Nat.le_of_dvd (Int.natAbs_pos.mpr hz) (Int.natCast_dvd.mp hd)) (by omega)
    rw [hN, Int.dvd_add_left (dvd_mul_right _ _)] at h
    rcases hp'.dvd_or_dvd h with h | h
    · rcases hp'.dvd_or_dvd h with h | h
      · exact hpn h
      · exact hsmall _ hE0 (by omega) h
    · exact hsmall _ hb0 (by omega) (hp'.dvd_of_dvd_pow h)
  have hN1 : (1 : ℝ) ≤ ‖(N : ℂ)‖ := by
    rw [norm_intCast]
    exact_mod_cast Int.one_le_abs fun h : N = 0 => hpN (by rw [h]; exact dvd_zero _)
  -- it is small
  have hsplit : ∀ u : L → ℂ, ∑ β ∈ E.coeff.support, u β = u 0 + ∑ β ∈ S, u β := fun u => by
    rw [← sum_filter_add_sum_filter_not E.coeff.support (· ≠ 0) u, add_comm]
    congr 1
    rw [sum_eq_single_of_mem 0 (by simpa using h0S)]
    intro β hβ h
    exact absurd h (mem_filter.mp hβ).2
  have hNeq : (N : ℂ) = -∑ β ∈ S, (E.coeff β : ℂ) * ((b : ℂ) ^ D *
      (n • Complex.exp (φ β) - p • aeval (φ β) g)) := by
    have h₁ := hsplit fun β => (E.coeff β : ℂ) * Complex.exp (φ β)
    have h₂ := hsplit fun β => (E.coeff β : ℂ) * aeval (φ β) g
    have h₃ : (t : ℂ) = (b : ℂ) ^ D * ∑ β ∈ E.coeff.support, (E.coeff β : ℂ) * aeval (φ β) g := by
      have := congrArg φ ht
      simpa [map_sum, hcomp] using this
    have h₄ : aeval (0 : ℂ) g = g.coeff 0 := by
      rw [← coeff_zero_eq_aeval_zero']; simp
    rw [hsum, map_zero φ, Complex.exp_zero] at h₁
    rw [map_zero φ, h₄] at h₂
    have hterm : ∀ β ∈ S, (E.coeff β : ℂ) * ((b : ℂ) ^ D *
        (n • Complex.exp (φ β) - p • aeval (φ β) g)) =
        n * (b : ℂ) ^ D * ((E.coeff β : ℂ) * Complex.exp (φ β)) -
          p * (b : ℂ) ^ D * ((E.coeff β : ℂ) * aeval (φ β) g) := by
      intro β _
      simp only [zsmul_eq_mul, nsmul_eq_mul]
      ring
    rw [sum_congr rfl hterm, sum_sub_distrib, ← mul_sum, ← mul_sum, hN]
    push_cast
    linear_combination (-(n : ℂ) * (b : ℂ) ^ D) * h₁ + (p : ℂ) * h₃ + (p : ℂ) * (b : ℂ) ^ D * h₂
  have hbd : ∀ β ∈ S, ‖(E.coeff β : ℂ) * ((b : ℂ) ^ D *
      (n • Complex.exp (φ β) - p • aeval (φ β) g))‖ ≤
      |(E.coeff β : ℝ)| * (K ^ p / (p - 1).factorial) := by
    intro β hβ
    have hcp : c ^ p / (p - 1).factorial ≤ |c| ^ p / (p - 1).factorial :=
      div_le_div_of_nonneg_right ((le_abs_self _).trans (abs_pow c p).le) (Nat.cast_nonneg _)
    have hKp : K ^ p / (p - 1).factorial =
        |(b : ℝ)| ^ D * (|c| ^ p / (p - 1).factorial) := by
      simp only [K, D]
      rw [mul_pow, ← pow_mul, mul_comm f.natDegree p, mul_div_assoc]
    rw [norm_mul, norm_mul, norm_pow, norm_intCast, norm_intCast, hKp]
    have := (hg (hroot β hβ)).trans hcp
    gcongr
  have hlt : ‖(N : ℂ)‖ < 1 := by
    rw [hNeq, norm_neg]
    refine ((norm_sum_le _ _).trans (sum_le_sum hbd)).trans_lt ?_
    rw [← sum_mul]
    have := hm₀ (p - 1) (by omega)
    obtain ⟨m, rfl⟩ : ∃ m, p = m + 1 := ⟨p - 1, by omega⟩
    rw [Nat.add_sub_cancel] at this ⊢
    calc _ = W * K * (K ^ m / m.factorial) := by rw [pow_succ]; ring
      _ < 1 := this
  exact absurd hN1 (not_le.mpr hlt)

end Complex.HermiteLindemann
