/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.RozanskyOhtsuki.Proposition

/-!
# Surgery on the unknot

The coloured Jones polynomial of the unknot, `[α] = sinh (α h) / sinh h`, has all the properties
that the structure `ColouredJones` asks for. So the proposition applies to surgery on the unknot
with any framing other than zero.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Finset PowerSeries MathlibExt MathlibExt.GaussianComparison
open scoped LaurentPolynomial

local notation "𝐓" => (LaurentPolynomial.T : ℤ → ℤ[T;T⁻¹])

theorem T_sub_one_ne_zero : 𝐓 1 - 1 ≠ 0 := by
  intro h
  have := congrArg (LaurentPolynomial.eval₂ (RingHom.id ℤ) (-1 : ℤˣ)) h
  rw [map_sub, LaurentPolynomial.eval₂_T, map_one, map_zero] at this
  norm_num at this

/-- The quantum integer `[2 b + 1]`, as a Laurent polynomial in `q`. -/
theorem exists_qInt (b : ℤ) : ∃ g : ℤ[T;T⁻¹], g * (𝐓 1 - 1) = 𝐓 (b + 1) - 𝐓 (-b) := by
  induction b with
  | zero => exact ⟨1, by simp⟩
  | succ n ih =>
    obtain ⟨g, hg⟩ := ih
    refine ⟨g + 𝐓 (n + 1) + 𝐓 (-(n + 1)), ?_⟩
    rw [add_mul, add_mul, hg, mul_sub, mul_sub, ← LaurentPolynomial.T_add,
      ← LaurentPolynomial.T_add]
    simp only [mul_one]
    rw [show -((n : ℤ) + 1) + 1 = -n by ring]
    ring
  | pred n ih =>
    obtain ⟨g, hg⟩ := ih
    refine ⟨g - 𝐓 (-n) - 𝐓 n, ?_⟩
    rw [sub_mul, sub_mul, hg, mul_sub, mul_sub, ← LaurentPolynomial.T_add,
      ← LaurentPolynomial.T_add]
    simp only [mul_one]
    rw [show -(-(n : ℤ) - 1) = n + 1 by ring, show -(n : ℤ) - 1 + 1 = -n by ring,
      show -(-(n : ℤ)) = n by ring]
    ring

/-- `h / sinh h`. -/
theorem exists_inv_sinh : ∃ w : ℚ⟦X⟧, w * sinhSeries = X ∧ coeff 0 w = 1 := by
  let s : ℚ⟦X⟧ := PowerSeries.mk fun n => coeff (n + 1) sinhSeries
  have h1 : X * s = sinhSeries := by
    ext n
    cases n with
    | zero => rw [coeff_zero_X_mul, sinhSeries, coeff_C_mul, map_sub, coeff_rescale]; simp
    | succ n => rw [coeff_succ_X_mul, coeff_mk]
  have h2 : constantCoeff s = 1 := by
    rw [← coeff_zero_eq_constantCoeff_apply, coeff_mk, sinhSeries, coeff_C_mul, map_sub,
      coeff_rescale, coeff_exp]
    norm_num
  have h3 : s⁻¹ * s = 1 := PowerSeries.inv_mul_cancel s (by rw [h2]; exact one_ne_zero)
  refine ⟨s⁻¹, by rw [← h1]; linear_combination X * h3, ?_⟩
  rw [coeff_zero_eq_constantCoeff_apply, constantCoeff_inv, h2, inv_one]

theorem rescale_exp_add (a b : ℚ) :
    rescale a (exp ℚ) * rescale b (exp ℚ) = rescale (a + b) (exp ℚ) := exp_mul_exp_eq_exp_add a b

theorem atExp_T (n : ℤ) : atExp (𝐓 n) = rescale (2 * (n : ℚ)) (exp ℚ) := by
  have h1 : ∀ n : ℕ, atExp (𝐓 n) = rescale (2 * (n : ℚ)) (exp ℚ) := by
    intro n
    rw [atExp, LaurentPolynomial.eval₂_T_n]
    change (rescale 2 (exp ℚ)) ^ n = _
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, ih, rescale_exp_add]; push_cast; congr 2; ring
  obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg
  · exact_mod_cast h1 m
  · have h2 : atExp (𝐓 (-m)) * atExp (𝐓 m) = 1 := by
      rw [← map_mul, ← LaurentPolynomial.T_add, neg_add_cancel, LaurentPolynomial.T_zero, map_one]
    have h3 : rescale (2 * ((-m : ℤ) : ℚ)) (exp ℚ) * rescale (2 * (m : ℚ)) (exp ℚ) = 1 := by
      rw [rescale_exp_add]; push_cast
      rw [show 2 * -(m : ℚ) + 2 * m = 0 by ring, rescale_zero]; simp
    rw [h1] at h2
    linear_combination rescale (2 * ((-m : ℤ) : ℚ)) (exp ℚ) * h2 - atExp (𝐓 (-m)) * h3

/-- The coefficients of `sinh (a h)`. -/
theorem coeff_sinh (a : ℚ) (n : ℕ) :
    coeff n (C (1 / 2 : ℚ) * (rescale a (exp ℚ) - rescale (-a) (exp ℚ))) =
      if Odd n then a ^ n * ((n.factorial : ℕ) : ℚ)⁻¹ else 0 := by
  rw [coeff_C_mul, map_sub, coeff_rescale, coeff_rescale, coeff_exp, neg_pow]
  split_ifs with h
  · rw [h.neg_one_pow]; simp; ring
  · rw [(Nat.not_odd_iff_even.1 h).neg_one_pow]; simp

/-- The expansion of `[2 b + 1]` at `q = e^{2h}`. -/
theorem coeff_atExp_qInt {g : ℤ[T;T⁻¹]} {b : ℤ} (hg : g * (𝐓 1 - 1) = 𝐓 (b + 1) - 𝐓 (-b))
    {w : ℚ⟦X⟧} (hw : w * sinhSeries = X) (n : ℕ) :
    coeff n (atExp g) = ∑ m ∈ range (n + 1), (if 2 * m ≤ n then ((2 * m + 1).factorial : ℚ)⁻¹ *
      coeff (n - 2 * m) w else 0) * (2 * (b : ℚ) + 1) ^ (2 * m + 1) := by
  set a : ℚ := 2 * b + 1 with ha
  set S : ℚ⟦X⟧ := C (1 / 2 : ℚ) * (rescale a (exp ℚ) - rescale (-a) (exp ℚ)) with hS
  have h1 := congrArg atExp hg
  rw [map_mul, map_sub, map_sub, map_one, atExp_T, atExp_T, atExp_T] at h1
  have h2 : rescale (2 * ((1 : ℤ) : ℚ)) (exp ℚ) * rescale (-1) (exp ℚ) = exp ℚ := by
    rw [rescale_exp_add]; push_cast
    rw [show (2 : ℚ) * 1 + -1 = 1 by norm_num, rescale_one]; rfl
  have h3 : rescale (2 * ((b + 1 : ℤ) : ℚ)) (exp ℚ) * rescale (-1) (exp ℚ) = rescale a (exp ℚ) := by
    rw [rescale_exp_add]; push_cast; congr 2; rw [ha]; ring
  have h4 : rescale (2 * ((-b : ℤ) : ℚ)) (exp ℚ) * rescale (-1) (exp ℚ) = rescale (-a) (exp ℚ) := by
    rw [rescale_exp_add]; push_cast; congr 2; rw [ha]; ring
  have h5 : atExp g * sinhSeries = S := by
    rw [sinhSeries, hS]
    linear_combination C (1 / 2 : ℚ) * (rescale (-1) (exp ℚ) * h1 - atExp g * h2 + h3 - h4)
  have h6 : X * atExp g = S * w := by linear_combination w * h5 - atExp g * hw
  rw [← coeff_succ_X_mul, h6, coeff_mul,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => coeff i S * coeff j w)]
  simp_rw [hS, coeff_sinh, ite_mul, zero_mul]
  rw [← sum_filter, ← sum_filter]
  refine sum_nbij' (fun j => j / 2) (fun m => 2 * m + 1) ?_ ?_ ?_ ?_ ?_
  · intro j hj
    obtain ⟨h7, k, rfl⟩ := mem_filter.1 hj
    have := mem_range.1 h7
    simp only [mem_filter, mem_range]; omega
  · intro m hm
    have := (mem_filter.1 hm).2
    exact mem_filter.2 ⟨mem_range.2 (show 2 * m + 1 < n + 2 by omega), m, rfl⟩
  · intro j hj
    obtain ⟨-, k, rfl⟩ := mem_filter.1 hj
    simp only; omega
  · intro m _; simp only; omega
  · intro j hj
    obtain ⟨-, k, rfl⟩ := mem_filter.1 hj
    beta_reduce
    rw [show (2 * k + 1) / 2 = k by omega, show n + 1 - (2 * k + 1) = n - 2 * k by omega]
    ring

noncomputable section

/-- The coloured Jones polynomial `[α] = sin (π α / K) / sin (π / K)` of the unknot. -/
def unknot : ColouredJones Unit where
  J β := (exists_qInt (β ())).choose
  D m n := if 2 * m () ≤ n then ((2 * m () + 1).factorial : ℚ)⁻¹ *
    coeff (n - 2 * m ()) exists_inv_sinh.choose else 0
  bound m n h i := by
    by_contra hcon
    refine h (if_neg fun h' => hcon ?_)
    simp only [univ_unique, sum_singleton]
    have : i = default := Subsingleton.elim _ _
    subst this
    change m () + m () ≤ n
    omega
  norm := by
    simp only [Pi.zero_apply, mul_zero, le_refl, if_true, Nat.sub_self,
      exists_inv_sinh.choose_spec.2]
    norm_num
  expansion β n := by
    rw [coeff_atExp_qInt (exists_qInt (β ())).choose_spec exists_inv_sinh.choose_spec.1]
    refine sum_nbij' (fun x _ => x) (fun m => m ()) ?_ ?_ ?_ ?_ ?_
    · intro x hx; exact Fintype.mem_piFinset.2 fun _ => hx
    · intro m hm; exact Fintype.mem_piFinset.1 hm ()
    · intro x _; rfl
    · intro m _; rfl
    · intro x _; simp only [univ_unique, prod_singleton]
  odd β i := by
    have : i = () := rfl
    subst this
    refine mul_right_cancel₀ T_sub_one_ne_zero ?_
    rw [neg_mul, (exists_qInt _).choose_spec, (exists_qInt _).choose_spec, Function.update_self]
    rw [show -β () - 1 + 1 = -β () by ring, show -(-β () - 1) = β () + 1 by ring, neg_sub]
  periodic K hK h2 β i := by
    have : i = () := rfl
    subst this
    refine ⟨𝐓 (β () + 1) + 𝐓 (-β () - K), mul_right_cancel₀ T_sub_one_ne_zero ?_⟩
    have h1 : Polynomial.toLaurent (Polynomial.cyclotomic K ℤ) * (𝐓 1 - 1) = 𝐓 K - 1 := by
      have : Fact K.Prime := ⟨hK⟩
      have := congrArg Polynomial.toLaurent (Polynomial.cyclotomic_prime_mul_X_sub_one ℤ K)
      simpa using this
    rw [sub_mul, (exists_qInt _).choose_spec, (exists_qInt _).choose_spec, Function.update_self,
      mul_assoc, h1, mul_sub, add_mul, ← LaurentPolynomial.T_add, ← LaurentPolynomial.T_add,
      show β () + 1 + (K : ℤ) = β () + K + 1 by ring, show -β () - (K : ℤ) + K = -β () by ring,
      show -(β () + (K : ℤ)) = -β () - K by ring]
    ring

end

/-- The proposition for the manifolds given by surgery on the unknot. All hypotheses are met. -/
theorem unknot_surgery {f : ℤ} (hf : f ≠ 0) : ∃ lam S₀ S : ℕ → ℚ,
    IsOhtsuki unknot (fun _ => f) lam ∧ LoopCorrections unknot (fun _ => f) S₀ S ∧
      sinhSeries * QuantumDilog.ev expSubOne (PowerSeries.mk lam) = X * expSeries S := by
  obtain ⟨⟨lam, h1, -⟩, S₀, S, h2⟩ :=
    exists_ohtsuki_and_loop_corrections unknot (f := fun _ => f) fun _ => hf
  exact ⟨lam, S₀, S, h1, h2, (ohtsuki_eq_loop_corrections (fun _ => hf) h1 h2).2.1⟩

end BraidKnotOctonion.RozanskyOhtsuki
