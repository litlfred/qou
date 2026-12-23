import MathlibExt.StickelbergerLeadingTerm
import MathlibExt.HasseDavenportSign
import Mathlib.Data.Nat.Choose.Lucas
import Mathlib.Data.ZMod.Basic

/-!
# Gauss sums modulo four in characteristic two

Let `F` have `q = 2^f` elements, `f ≥ 2`, and let `τ` be an inverse Teichmüller character in a
ring `O` (`Stickelberger.InverseTeichmuller`) in which every element of the kernel of the
reduction is divisible by `2`. For `ψ` fixed by Frobenius and `n < q - 1`:
`g(τ^n) = g(τ)^{s(n)} w` with `w ≡ -(-1)^{R(n)} (mod 4)` (`gaussSum_pow_eq_mul_modFour`), where
`s(n)` is the binary digit sum and `R(n)` the number of cyclic runs of `1`s
(`HasseDavenportSign.R`).

The Teichmüller lift of `1 + y²` is `(1 + ω(y))²` modulo `4` (`teich_one_add_sq`), so the Jacobi
sum `J(τ, τ^b)` is a binomial sum modulo `4`; Lucas's theorem evaluates it
(`jacobiSum_modFour`).
-/

set_option autoImplicit false
open Finset

namespace Stickelberger

/-! ### Binomial coefficients modulo four -/

/-- `C(2^f + s, 2^f)` is odd for `s < 2^f` (Lucas). -/
theorem choose_two_pow_add_odd {f s : ℕ} (hs : s < 2 ^ f) : (Nat.choose (2 ^ f + s) (2 ^ f)) % 2 = 1 := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have h := Choose.choose_modEq_choose_mul_prod_range_choose (n := 2 ^ f + s) (k := 2 ^ f) (p := 2) f
  have h1 : (2 ^ f + s) / 2 ^ f = 1 := by
    rw [Nat.add_div_left _ (Nat.pow_pos (by norm_num)), Nat.div_eq_of_lt hs]
  have h2 : 2 ^ f / 2 ^ f = 1 := Nat.div_self (Nat.pow_pos (by norm_num))
  have h3 : ∀ i ∈ range f, Nat.choose ((2 ^ f + s) / 2 ^ i % 2) (2 ^ f / 2 ^ i % 2) = 1 := by
    intro i hi
    have hi' := mem_range.1 hi
    rw [Nat.pow_div hi'.le (by norm_num), Nat.mod_eq_zero_of_dvd (dvd_pow_self 2 (by omega)),
      Nat.choose_zero_right]
  rw [h1, h2, prod_congr rfl h3, prod_const_one, Nat.choose_self] at h
  have := h.eq
  push_cast at this
  omega

/-- `C(2M, 2^f + 1) ≡ 2 (mod 4)` for `M` odd and `2^f + 1 ≤ 2M ≤ 2^{f+1}`. -/
theorem choose_mod_four {f M : ℕ} (hf : 1 ≤ f) (hM : M % 2 = 1) (h1 : 2 ^ f + 1 ≤ 2 * M)
    (h2 : 2 * M ≤ 2 ^ (f + 1)) : Nat.choose (2 * M) (2 ^ f + 1) % 4 = 2 := by
  set X := Nat.choose (2 * M) (2 ^ f + 1)
  obtain ⟨s, hs⟩ : ∃ s, 2 * M - 1 = 2 ^ f + s := ⟨2 * M - 1 - 2 ^ f, by omega⟩
  have hs' : s < 2 ^ f := by rw [pow_succ] at h2; omega
  have hD := choose_two_pow_add_odd hs'
  have key := Nat.succ_mul_choose_eq (2 * M - 1) (2 ^ f)
  rw [show (2 * M - 1).succ = 2 * M by omega, hs] at key
  rw [← hs] at key
  change 2 * M * Nat.choose (2 * M - 1) (2 ^ f) = X * (2 ^ f + 1) at key
  rw [hs] at key
  set D := Nat.choose (2 ^ f + s) (2 ^ f)
  have hQ : (2 ^ f + 1) % 2 = 1 := by
    have : 2 ^ f % 2 = 0 := Nat.mod_eq_zero_of_dvd (dvd_pow_self 2 (by omega))
    omega
  have hX2 : 2 ∣ X := by
    have : 2 ∣ X * (2 ^ f + 1) := ⟨M * D, by rw [← key]; ring⟩
    exact (Nat.Coprime.dvd_mul_right (Nat.coprime_two_left.2 (Nat.odd_iff.2 hQ))).1 this
  obtain ⟨Y, hY⟩ := hX2
  have hYQ : Y * (2 ^ f + 1) = M * D := by
    have : 2 * (Y * (2 ^ f + 1)) = 2 * (M * D) := by rw [← mul_assoc, ← hY, ← key]; ring
    omega
  have hodd : Odd (Y * (2 ^ f + 1)) := by
    rw [hYQ]; exact Nat.odd_mul.2 ⟨Nat.odd_iff.2 hM, Nat.odd_iff.2 hD⟩
  have hY1 := Nat.odd_iff.1 (Nat.odd_mul.1 hodd).1
  omega

theorem four_eq_zero : (4 : ZMod 4) = 0 := rfl

theorem neg_one_pow_zmod4 (k : ℕ) : ((-1 : ZMod 4) ^ k) = 1 + 2 * k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, ih]; push_cast
    linear_combination (-1 - (k : ZMod 4)) * four_eq_zero

/-- The integer behind `J(τ, τ^{2m})` modulo `4`. -/
theorem jacobi_int_modFour {f m : ℕ} (hf : 2 ≤ f) (hb : 2 * m + 1 < 2 ^ f - 1) :
    (((2 ^ f - 1) * (Nat.choose (2 * (2 ^ f - 1 - 2 * m)) 2 +
        if 2 ^ f - 1 + 2 ≤ 2 * (2 ^ f - 1 - 2 * m) then
          Nat.choose (2 * (2 ^ f - 1 - 2 * m)) (2 ^ f - 1 + 2) else 0) : ℕ) : ZMod 4) =
      (-1) ^ (m + if 2 * m < 2 ^ (f - 1) then 1 else 0) := by
  obtain ⟨e, rfl⟩ : ∃ e, f = e + 2 := ⟨f - 2, by omega⟩
  have hP : 2 ^ (e + 2) = 4 * 2 ^ e := by rw [pow_add]; ring
  have hP1 : 2 ^ (e + 2 - 1) = 2 * 2 ^ e := by rw [show e + 2 - 1 = e + 1 by omega, pow_succ]; ring
  have hPpos : 0 < 2 ^ e := Nat.pow_pos (by norm_num)
  rw [hP1, neg_one_pow_zmod4]
  set P := 2 ^ e
  set N := 2 ^ (e + 2) - 1
  set M := N - 2 * m
  have hN : N + 1 = 4 * P := by omega
  have hM : M + 2 * m + 1 = 4 * P := by omega
  have hMo : M % 2 = 1 := by omega
  have hC2 : Nat.choose (2 * M) 2 = M * (2 * M - 1) := by
    rw [Nat.choose_two_right, show 2 * M * (2 * M - 1) = 2 * (M * (2 * M - 1)) by ring,
      Nat.mul_div_cancel_left _ (by norm_num)]
  have cN : (N : ZMod 4) = -1 := by
    have : ((N + 1 : ℕ) : ZMod 4) = ((4 * P : ℕ) : ZMod 4) := by rw [hN]
    push_cast at this
    rw [show (4 : ZMod 4) = 0 from rfl, zero_mul] at this
    linear_combination this
  have cM : (M : ZMod 4) = -1 - 2 * m := by
    have : ((M + 2 * m + 1 : ℕ) : ZMod 4) = ((4 * P : ℕ) : ZMod 4) := by rw [hM]
    push_cast at this
    rw [show (4 : ZMod 4) = 0 from rfl, zero_mul] at this
    linear_combination this
  have cM2 : ((2 * M - 1 : ℕ) : ZMod 4) = 1 := by
    rw [Nat.cast_sub (by omega)]; push_cast; rw [cM]
    linear_combination (-1 - (m : ZMod 4)) * four_eq_zero
  rw [Nat.cast_mul, Nat.cast_add, hC2, Nat.cast_mul, cN, cM, cM2]
  split_ifs with h1 h2 h2
  · -- the second binomial coefficient is `≡ 2`
    have hc := choose_mod_four (f := e + 2) (M := M) (by omega) hMo (by omega) (by omega)
    have hc' : ((Nat.choose (2 * M) (2 ^ (e + 2) + 1) : ℕ) : ZMod 4) = 2 := by
      rw [← ZMod.natCast_mod, hc]; rfl
    rw [show N + 2 = 2 ^ (e + 2) + 1 by omega, hc']
    push_cast
    linear_combination (-1 : ZMod 4) * four_eq_zero
  · exfalso; omega
  · exfalso; omega
  · push_cast
    ring

end Stickelberger
