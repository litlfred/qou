/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.PadicPolylog.InvPow
import Mathlib.FieldTheory.Perfect
import Mathlib.NumberTheory.Multiplicity
import Mathlib.RingTheory.WittVector.Complete
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
import Mathlib.RingTheory.WittVector.Teichmuller

/-!
# Finite polylogarithms and the Witt vectors

`finitePolylog p n x = ∑_{a=1}^{p-1} x^a a^{-n}`. The rest are facts on the Witt vectors `W` of a
perfect commutative ring `k` of characteristic `p`: a Witt vector is a unit when its reduction is
one, the inverses `a^{-n}` and their reductions, that `1 - z^{p^m}` is a unit when `1 - z` is, and
that for odd `p` a root of unity `α` of `W` satisfies `α^{p^r} = α` for some `r ≥ 1`. For `p = 2`
the last fact fails for `α = -1`. Over a perfect field a norm-decreasing map `W → R` detects
divisibility by `p^m`.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset WittVector

variable {p : ℕ} [hp : Fact p.Prime] {k : Type*} [CommRing k] [CharP k p]

/-- The finite polylogarithm `li_n(x) = ∑_{a=1}^{p-1} x^a a^{-n}`, over any commutative ring. In a
ring of characteristic `p` the numbers `1, …, p - 1` are units. -/
noncomputable def finitePolylog (p : ℕ) {k : Type*} [CommRing k] (n : ℕ) (x : k) : k :=
  ∑ a ∈ Ico 1 p, x ^ a * Ring.inverse (a : k) ^ n

/-- The inverse powers `a^{-n}` in the Witt vectors, zero when `p ∣ a`. -/
noncomputable def wittInvPow (p : ℕ) [Fact p.Prime] (k : Type*) [CommRing k] (n a : ℕ) :
    WittVector p k :=
  if p ∣ a then 0 else Ring.inverse (a : WittVector p k) ^ n

theorem map_ringInverse {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) {x : A}
    (hx : IsUnit x) : f (Ring.inverse x) = Ring.inverse (f x) := by
  have h1 : f (Ring.inverse x) * f x = 1 := by
    rw [← map_mul, Ring.inverse_mul_cancel x hx, map_one]
  calc f (Ring.inverse x) = f (Ring.inverse x) * (f x * Ring.inverse (f x)) := by
        rw [Ring.mul_inverse_cancel _ (hx.map f), mul_one]
    _ = _ := by rw [← mul_assoc, h1, one_mul]

variable {R : Type*} [NormedCommRing R] [NormOneClass R] [NormedAlgebra ℚ_[p] R]

theorem norm_p_pow_mul (m : ℕ) (x : R) : ‖(p : R) ^ m * x‖ = (p : ℝ) ^ (-m : ℤ) * ‖x‖ := by
  have : (p : R) ^ m * x = ((p : ℚ_[p]) ^ m) • x := by
    rw [Algebra.smul_def, map_pow, map_natCast]
  rw [this, norm_smul, Padic.norm_p_pow]

variable [PerfectRing k p]

theorem dvd_sub_of_constantCoeff_eq {x y : WittVector p k}
    (h : constantCoeff x = constantCoeff y) : (p : WittVector p k) ∣ x - y := by
  rw [← Ideal.mem_span_singleton, WittVector.mem_span_p_iff_coeff_zero_eq_zero]
  change constantCoeff (x - y) = 0
  rw [map_sub, h, sub_self]

/-- A Witt vector over a perfect ring is a unit when its reduction is one. -/
theorem isUnit_of_isUnit_constantCoeff {x : WittVector p k} (hx : IsUnit (constantCoeff x)) :
    IsUnit x := by
  set y : WittVector p k := teichmuller p (Ring.inverse (constantCoeff x)) with hy
  have hy0 : constantCoeff y = Ring.inverse (constantCoeff x) := teichmuller_coeff_zero p _
  obtain ⟨c, hc⟩ := dvd_sub_of_constantCoeff_eq (x := x * y) (y := 1)
    (by rw [map_mul, hy0, Ring.mul_inverse_cancel _ hx, map_one])
  have h1 : (p : WittVector p k) ∈ Ideal.jacobson (⊥ : Ideal (WittVector p k)) :=
    IsAdicComplete.le_jacobson_bot _ (Ideal.mem_span_singleton_self _)
  have h2 := (Ideal.mem_jacobson_bot.1 h1) c
  have h3 : x * y = p * c + 1 := by linear_combination hc
  exact isUnit_of_mul_isUnit_left (h3 ▸ h2)

theorem isUnit_natCast_witt {a : ℕ} (ha : ¬p ∣ a) : IsUnit (a : WittVector p k) := by
  refine isUnit_of_isUnit_constantCoeff ?_
  rw [map_natCast]
  exact (CharP.isUnit_natCast_iff hp.out).2 ha

theorem constantCoeff_sum_wittInvPow (n : ℕ) (z : WittVector p k) :
    constantCoeff (∑ a ∈ range p, wittInvPow p k n a * z ^ a) =
      finitePolylog p n (constantCoeff z) := by
  rw [map_sum, finitePolylog, range_eq_Ico, sum_eq_sum_Ico_succ_bot hp.out.pos]
  rw [wittInvPow, if_pos (dvd_zero p), zero_mul, map_zero, zero_add]
  refine sum_congr rfl fun a ha => ?_
  rw [mem_Ico] at ha
  have hd : ¬p ∣ a := Nat.not_dvd_of_pos_of_lt (by omega) ha.2
  rw [wittInvPow, if_neg hd, map_mul, map_pow, map_pow,
    map_ringInverse _ (isUnit_natCast_witt hd), map_natCast, mul_comm]

theorem constantCoeff_one_sub_pow (z : WittVector p k) (m : ℕ) :
    constantCoeff (1 - z ^ p ^ m) = (1 - constantCoeff z) ^ p ^ m := by
  haveI := ExpChar.prime (R := k) hp.out
  rw [map_sub, map_one, map_pow, sub_pow_expChar_pow, one_pow]

theorem isUnit_one_sub_pow {z : WittVector p k} (hz : IsUnit (1 - z)) (m : ℕ) :
    IsUnit (1 - z ^ p ^ m) := by
  refine isUnit_of_isUnit_constantCoeff ?_
  have h := hz.map (constantCoeff (p := p) (R := k))
  rw [map_sub, map_one] at h
  rw [constantCoeff_one_sub_pow]
  exact h.pow _

theorem map_wittInvPow (ι : WittVector p k →+* R) (n a : ℕ) :
    ι (wittInvPow p k n a) = coeff p R (invPow p n a) := by
  rw [coeff_invPow_natCast, wittInvPow]
  split_ifs with h
  · exact map_zero ι
  · rw [map_pow, ← inv_pow, map_pow]
    congr 1
    have h1 := congrArg ι (Ring.inverse_mul_cancel _ (isUnit_natCast_witt (k := k) h))
    rw [map_mul, map_natCast, map_one] at h1
    have h2 : (a : R) * algebraMap ℚ_[p] R (a : ℚ_[p])⁻¹ = 1 := by
      rw [← map_natCast (algebraMap ℚ_[p] R) a, ← map_mul, mul_inv_cancel₀, map_one]
      exact_mod_cast fun h0 : a = 0 => h (h0 ▸ dvd_zero p)
    calc ι (Ring.inverse (a : WittVector p k))
        = ι (Ring.inverse (a : WittVector p k)) * ((a : R) * algebraMap ℚ_[p] R (a : ℚ_[p])⁻¹) := by
          rw [h2, mul_one]
      _ = _ := by rw [← mul_assoc, h1, one_mul]

/-- For odd `p` a root of unity in the Witt vectors that is `1` modulo `p` is `1`. -/
theorem eq_one_of_pow_p_eq_one (hp2 : p ≠ 2) {β : WittVector p k} (h1 : constantCoeff β = 1)
    (h : β ^ p = 1) : β = 1 := by
  obtain ⟨c, hc⟩ := dvd_sub_of_constantCoeff_eq (x := β) (y := 1) (by rw [h1, map_one])
  have hβ : β = 1 + p * c := by linear_combination hc
  obtain ⟨d, hd⟩ := odd_sq_dvd_geom_sum₂_sub (R := WittVector p k) (a := 1) (b := c)
    (hp.out.odd_of_ne_two hp2)
  rw [← hβ] at hd
  simp only [one_pow, mul_one] at hd
  have hg := geom_sum_mul β p
  rw [h, sub_self] at hg
  have hu : IsUnit (1 + (p : WittVector p k) * d) := by
    refine isUnit_of_isUnit_constantCoeff ?_
    rw [map_add, map_mul, map_natCast, CharP.cast_eq_zero, zero_mul, add_zero, map_one]
    exact isUnit_one
  have h2 : ((1 + (p : WittVector p k) * d) * (β - 1)) * p = 0 := by
    linear_combination hg - (β - 1) * hd
  exact sub_eq_zero.1 ((hu.mul_right_eq_zero).1 (eq_zero_of_p_mul_eq_zero _ h2))

/-- For a perfect field `k`, a norm-decreasing map on the Witt vectors detects divisibility by
powers of `p`. For a perfect ring this can fail: take a map that factors through a quotient of `k`.
-/
theorem dvd_of_norm_map_le (hk : IsField k) (ι : WittVector p k →+* R) (hι : ∀ w, ‖ι w‖ ≤ 1)
    {w : WittVector p k}
    {m : ℕ} (h : ‖ι w‖ ≤ (p : ℝ) ^ (-m : ℤ)) : (p : WittVector p k) ^ m ∣ w := by
  letI := hk.toField
  by_cases hw : w = 0
  · rw [hw]; exact dvd_zero _
  obtain ⟨r, b, rfl⟩ := WittVector.exists_eq_pow_p_mul' w hw
  have hb : 1 ≤ ‖ι b‖ := by
    have h1 : ι b * ι (↑b⁻¹ : WittVector p k) = 1 := by rw [← map_mul, Units.mul_inv, map_one]
    have h2 := norm_mul_le (ι b) (ι (↑b⁻¹ : WittVector p k))
    rw [h1, norm_one] at h2
    exact h2.trans (mul_le_of_le_one_right (norm_nonneg _) (hι _))
  rw [map_mul, map_pow, map_natCast, norm_p_pow_mul] at h
  have h3 : (p : ℝ) ^ (-r : ℤ) ≤ (p : ℝ) ^ (-m : ℤ) :=
    (le_mul_of_one_le_right (zpow_nonneg (Nat.cast_nonneg p) _) hb).trans h
  have h4 := (zpow_le_zpow_iff_right₀ (by exact_mod_cast hp.out.one_lt)).1 h3
  exact (pow_dvd_pow _ (by omega)).mul_right _

/-- For odd `p`, a root of unity in the Witt vectors is fixed by a power `x ↦ x^{p^r}`. -/
theorem exists_pow_eq_self (hp2 : p ≠ 2) {α : WittVector p k} {N : ℕ} (hN : N ≠ 0) (h : α ^ N = 1) :
    ∃ r, 1 ≤ r ∧ α ^ p ^ r = α := by
  obtain ⟨s, m, hm, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd hN p hp.out.ne_one
  have key : ∀ s : ℕ, α ^ (p ^ s * m) = 1 → α ^ m = 1 := by
    intro s
    induction s with
    | zero => intro h; simpa using h
    | succ s ih =>
      intro h
      refine ih (eq_one_of_pow_p_eq_one hp2 ?_ ?_)
      · have hc : (constantCoeff (α ^ (p ^ s * m)) : k) ^ p = 1 := by
          rw [← map_pow, ← pow_mul, show p ^ s * m * p = p ^ (s + 1) * m by ring, h, map_one]
        haveI := ExpChar.prime (R := k) hp.out
        refine injective_frobenius k p ?_
        rw [frobenius_def, hc, map_one]
      · rw [← pow_mul, show p ^ s * m * p = p ^ (s + 1) * m by ring, h]
  have hα := key s h
  have hcop : Nat.Coprime p m := (Nat.Prime.coprime_iff_not_dvd hp.out).2 hm
  have hm0 : 0 < m := Nat.pos_of_ne_zero fun h0 => hm (h0 ▸ dvd_zero p)
  refine ⟨m.totient, Nat.totient_pos.2 hm0, ?_⟩
  have h1 := Nat.ModEq.pow_totient hcop
  have h2 : m ∣ p ^ m.totient - 1 := (Nat.modEq_iff_dvd' (Nat.one_le_pow _ _ hp.out.pos)).1 h1.symm
  obtain ⟨c, hc⟩ := h2
  have h3 : p ^ m.totient = m * c + 1 := by
    have := Nat.one_le_pow m.totient p hp.out.pos
    omega
  rw [h3, pow_succ, pow_mul, hα, one_pow, one_mul]

end MathlibExt.PadicPolylog
