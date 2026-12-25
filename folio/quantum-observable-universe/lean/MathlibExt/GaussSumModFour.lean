import MathlibExt.StickelbergerLeadingTerm
import MathlibExt.Stickelberger.Exponents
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
  have key := Nat.add_one_mul_choose_eq (2 * M - 1) (2 ^ f)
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

/-- `(1 + t)^{n} = ∑_{k ≤ n} C(n, k) t^k`. -/
theorem one_add_pow_eq_sum {O : Type*} [CommRing O] (t : O) (n : ℕ) :
    (1 + t) ^ n = ∑ k ∈ range (n + 1), t ^ k * (Nat.choose n k : O) := by
  rw [add_comm, add_pow]
  exact sum_congr rfl fun k _ => by rw [one_pow, mul_one]

/-- `2N - 2 + k` is a multiple of `N ≥ 3`, for `k ≤ 2N - 2`, only for `k = 2` and `k = N + 2`. -/
theorem dvd_two_mul_sub_add_iff {N k : ℕ} (hN : 3 ≤ N) (hk : k ≤ 2 * N - 2) :
    N ∣ 2 * (N - 1) + k ↔ k = 2 ∨ k = N + 2 := by
  constructor
  · rintro ⟨t, ht⟩
    have ht2 : 2 ≤ t := by
      by_contra h
      have : N * t ≤ N * 1 := Nat.mul_le_mul_left N (by omega)
      omega
    have ht3 : t < 4 := by
      by_contra h
      have : N * 4 ≤ N * t := Nat.mul_le_mul_left N (by omega)
      omega
    interval_cases t <;> omega
  · rintro (rfl | rfl)
    · exact ⟨2, by omega⟩
    · exact ⟨3, by omega⟩

/-- A natural number congruent to `(-1)^k` modulo `4`, read in `O`. -/
theorem four_dvd_natCast_sub {O : Type*} [CommRing O] {Z k : ℕ} (h : ((Z : ℕ) : ZMod 4) = (-1) ^ k) :
    (4 : O) ∣ (Z : O) - (-1) ^ k := by
  have h1 : ((Z : ℤ) : ZMod 4) = (((-1) ^ k : ℤ) : ZMod 4) := by push_cast; exact h
  have h2 := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ 4).1 h1
  have h3 := map_dvd (Int.castRingHom O) h2
  simp only [map_sub, map_pow, map_neg, map_one, eq_intCast, Int.cast_natCast] at h3
  push_cast at h3
  rw [← dvd_neg, neg_sub]; exact h3

/-! ### The Teichmüller character modulo four -/

section Local
variable {F : Type*} [CommRing F] [IsDomain F] [Fintype F] {O : Type*} [CommRing O] [IsDomain O]
  {κ : Type*} [CommRing κ] [IsDomain κ] {red : O →+* κ} {ι : F →+* κ} {τ : MulChar F O}

omit [IsDomain O] in
/-- `(τ^{q-2})^{N-b} = τ^b` for `b < N = q - 1`. -/
theorem teich_pow_sub {b : ℕ} (hb : b < Fintype.card F - 1) :
    (τ ^ (Fintype.card F - 1 - 1)) ^ (Fintype.card F - 1 - b) = τ ^ b := by
  have h1 := mulChar_pow_card_sub_one τ
  obtain ⟨c, hc⟩ : ∃ c, Fintype.card F - 1 = b + c + 1 := ⟨Fintype.card F - 1 - b - 1, by omega⟩
  rw [hc] at h1 ⊢
  rw [← pow_mul, show (b + c + 1 - 1) * (b + c + 1 - b) = (b + c + 1) * c + b by
    rw [show b + c + 1 - 1 = b + c by omega, show b + c + 1 - b = c + 1 by omega]; ring,
    pow_add, pow_mul, h1, one_pow, one_mul]

omit [IsDomain O] in
/-- The sum of the trivial character is `q - 1`. -/
theorem sum_one_mulChar : ∑ y : F, (1 : MulChar F O) y = ((Fintype.card F - 1 : ℕ) : O) := by
  obtain ⟨_, rfl⟩ := exists_field F
  have h := Fintype.sum_eq_single (f := fun y : F => (1 : MulChar F O) y - 1) (0 : F)
    fun x hx => by simp only [MulChar.one_apply (Ne.isUnit hx), sub_self]
  simp only [MulChar.map_nonunit (1 : MulChar F O) (not_isUnit_zero (M₀ := F)), sum_sub_distrib, sum_const,
    card_univ, nsmul_eq_mul, mul_one] at h
  rw [Nat.cast_sub Fintype.card_pos, Nat.cast_one]
  linear_combination h

omit [IsDomain O] in
/-- The Jacobi sum `J(τ, τ^b)` through the Teichmüller character `ω = τ^{q-2}`, after the
substitution `x = y²`. -/
theorem jacobiSum_eq_teich [CharP F 2] (hq : 2 < Fintype.card F - 1 + 1) {b : ℕ} (hb : b < Fintype.card F - 1) :
    jacobiSum τ (τ ^ b) = ∑ y : F, ((τ ^ (Fintype.card F - 1 - 1)) y) ^ (2 * (Fintype.card F - 1 - 1)) *
      ((τ ^ (Fintype.card F - 1 - 1)) (1 + y ^ 2)) ^ (Fintype.card F - 1 - b) := by
  obtain ⟨_, rfl⟩ := exists_field F
  set ω := τ ^ (Fintype.card F - 1 - 1)
  have h1 : ω ^ (Fintype.card F - 1 - 1) = τ := by
    have := teich_pow_sub (τ := τ) (b := 1) (by omega)
    rwa [pow_one, show Fintype.card F - 1 - 1 = Fintype.card F - 1 - 1 from rfl] at this
  have hb' := teich_pow_sub (τ := τ) hb
  have e : ∀ x : F, τ x * (τ ^ b) (1 - x) =
      (ω x) ^ (Fintype.card F - 1 - 1) * (ω (1 - x)) ^ (Fintype.card F - 1 - b) := fun x => by
    rw [show τ x = (ω ^ (Fintype.card F - 1 - 1)) x by rw [h1],
      show (τ ^ b) (1 - x) = (ω ^ (Fintype.card F - 1 - b)) (1 - x) by rw [hb'],
      MulChar.pow_apply' ω (by omega) x, MulChar.pow_apply' ω (by omega) (1 - x)]
  rw [jacobiSum]
  simp only [e]
  let fr : F ≃+* F := frobeniusEquiv F 2
  refine (Fintype.sum_equiv fr.toEquiv _ _ fun y => ?_).symm
  have h2 : fr.toEquiv y = y ^ 2 := rfl
  rw [h2, map_pow, ← pow_mul, mul_comm 2, CharTwo.sub_eq_add]

namespace InverseTeichmuller
variable (H : InverseTeichmuller red ι τ)
include H

omit [IsDomain O] in
/-- `ω = τ^{q-2}` reduces to the identity: it is the Teichmüller character. -/
theorem red_teich (hq : 2 < Fintype.card F - 1 + 1) (z : F) :
    red ((τ ^ (Fintype.card F - 1 - 1)) z) = ι z := by
  rw [H.red_pow _ (by omega) (by omega), show Fintype.card F - 1 - (Fintype.card F - 1 - 1) = 1 by
    omega, pow_one]

omit [IsDomain O] in
/-- **The Teichmüller lift of `1 + y²` modulo `4`.** If the kernel of `red` lies in `2O`, then
`ω(1 + y²) ≡ (1 + ω(y))² (mod 4)` in characteristic `2`. -/
theorem teich_one_add_sq [CharP F 2] (hq : 2 < Fintype.card F - 1 + 1)
    (H2 : ∀ x : O, red x = 0 → ∃ y, x = 2 * y) (y : F) :
    ∃ r : O, (τ ^ (Fintype.card F - 1 - 1)) (1 + y ^ 2) =
      (1 + (τ ^ (Fintype.card F - 1 - 1)) y) ^ 2 + 4 * r := by
  have hred : red ((τ ^ (Fintype.card F - 1 - 1)) (1 + y) -
      (1 + (τ ^ (Fintype.card F - 1 - 1)) y)) = 0 := by
    rw [map_sub, map_add red, map_one red, H.red_teich hq, H.red_teich hq, map_add ι, map_one ι,
      sub_self]
  obtain ⟨s, hs⟩ := H2 _ hred
  have hsq : (1 + y) ^ 2 = 1 + y ^ 2 := by rw [add_pow_char, one_pow]
  refine ⟨s * (τ ^ (Fintype.card F - 1 - 1)) (1 + y) - s ^ 2, ?_⟩
  have h1 : 1 + (τ ^ (Fintype.card F - 1 - 1)) y =
      (τ ^ (Fintype.card F - 1 - 1)) (1 + y) - 2 * s := by rw [← hs]; ring
  rw [← hsq, map_pow, h1]
  ring

/-- Power sums of the Teichmüller character: `∑_y ω(y)^e = q - 1` if `q - 1 ∣ e`, else `0`
(`e > 0`). -/
theorem sum_teich_pow (hq : 2 < Fintype.card F - 1 + 1) {e : ℕ} (he : 0 < e) :
    ∑ y : F, ((τ ^ (Fintype.card F - 1 - 1)) y) ^ e =
      if Fintype.card F - 1 ∣ e then ((Fintype.card F - 1 : ℕ) : O) else 0 := by
  obtain ⟨_, rfl⟩ := exists_field F
  simp only [← MulChar.pow_apply' _ he.ne']
  set ω := τ ^ (Fintype.card F - 1 - 1)
  have hN := mulChar_pow_card_sub_one ω
  split_ifs with hd
  · obtain ⟨t, rfl⟩ := hd
    rw [pow_mul, hN, one_pow, sum_one_mulChar]
  · refine MulChar.sum_eq_zero_of_ne_one (χ := ω ^ e) fun h1 => ?_
    have hr0 : e % (Fintype.card F - 1) ≠ 0 := fun h => hd (Nat.dvd_of_mod_eq_zero h)
    have hrN := Nat.mod_lt e (show 0 < Fintype.card F - 1 by omega)
    have h2 : ω ^ (e % (Fintype.card F - 1)) = 1 := by rw [← pow_eq_pow_mod e hN, h1]
    have h3 := teich_pow_sub (τ := τ) (b := Fintype.card F - 1 - e % (Fintype.card F - 1)) (by omega)
    rw [show Fintype.card F - 1 - (Fintype.card F - 1 - e % (Fintype.card F - 1)) =
      e % (Fintype.card F - 1) by omega, h2] at h3
    exact H.pow_ne_one _ (by omega) (by omega) h3.symm

/-- The binomial sum behind the Jacobi sum. -/
theorem sum_teich_binom (hq : 3 ≤ Fintype.card F - 1) {M : ℕ} (hM1 : 1 ≤ M)
    (hM : M ≤ Fintype.card F - 1 - 1) :
    ∑ y : F, ((τ ^ (Fintype.card F - 1 - 1)) y) ^ (2 * (Fintype.card F - 1 - 1)) *
        (1 + (τ ^ (Fintype.card F - 1 - 1)) y) ^ (2 * M) =
      (((Fintype.card F - 1) * (Nat.choose (2 * M) 2 +
        if Fintype.card F - 1 + 2 ≤ 2 * M then Nat.choose (2 * M) (Fintype.card F - 1 + 2)
          else 0) : ℕ) : O) := by
  set N := Fintype.card F - 1 with hN
  set ω := τ ^ (N - 1)
  simp only [one_add_pow_eq_sum, mul_sum]
  rw [sum_comm]
  have hS : ∀ k ∈ range (2 * M + 1), ∑ y : F, (ω y) ^ (2 * (N - 1)) * ((ω y) ^ k *
      (Nat.choose (2 * M) k : O)) = (Nat.choose (2 * M) k : O) *
        ((if k = 2 then (N : O) else 0) + (if k = N + 2 then (N : O) else 0)) := fun k hk => by
    have hk' := mem_range.1 hk
    have e : ∀ y : F, (ω y) ^ (2 * (N - 1)) * ((ω y) ^ k * (Nat.choose (2 * M) k : O)) =
        (Nat.choose (2 * M) k : O) * (ω y) ^ (2 * (N - 1) + k) := fun y => by ring
    simp only [e]
    rw [← mul_sum, H.sum_teich_pow (by omega) (by omega)]
    congr 1
    have hd : Fintype.card F - 1 ∣ 2 * (N - 1) + k ↔ k = 2 ∨ k = N + 2 :=
      dvd_two_mul_sub_add_iff hq (by omega)
    by_cases h2 : k = 2
    · rw [if_pos (hd.2 (Or.inl h2)), if_pos h2, if_neg (by omega), add_zero]
    · by_cases h3 : k = N + 2
      · rw [if_pos (hd.2 (Or.inr h3)), if_neg h2, if_pos h3, zero_add]
      · rw [if_neg (fun h => by rcases hd.1 h with h | h <;> contradiction), if_neg h2, if_neg h3,
          add_zero]
  rw [sum_congr rfl hS]
  simp only [mul_add, mul_ite, mul_zero, sum_add_distrib, sum_ite_eq', mem_range]
  rw [if_pos (by omega)]
  push_cast
  split_ifs <;> first | (exfalso; omega) | ring

/-- **The Jacobi sum `J(τ, τ^{2m})` modulo `4`**: `≡ (-1)^{m + [2m < 2^{f-1}]}`. -/
theorem jacobiSum_modFour [CharP F 2] {f : ℕ} (hf : Fintype.card F = 2 ^ f) (hf2 : 2 ≤ f)
    (H2 : ∀ x : O, red x = 0 → ∃ y, x = 2 * y) {m : ℕ} (hm : 1 ≤ m)
    (hb : 2 * m + 1 < Fintype.card F - 1) :
    (4 : O) ∣ jacobiSum τ (τ ^ (2 * m)) - (-1) ^ (m + if 2 * m < 2 ^ (f - 1) then 1 else 0) := by
  have h4 : 4 ≤ 2 ^ f := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf2
  have hq : 2 < Fintype.card F - 1 + 1 := by omega
  rw [jacobiSum_eq_teich hq (by omega)]
  set N := Fintype.card F - 1 with hN
  set ω := τ ^ (N - 1)
  have hAB : ∀ y : F, (4 : O) ∣ (ω y) ^ (2 * (N - 1)) * (ω (1 + y ^ 2)) ^ (N - 2 * m) -
      (ω y) ^ (2 * (N - 1)) * (1 + ω y) ^ (2 * (N - 2 * m)) := fun y => by
    obtain ⟨r, hr⟩ := H.teich_one_add_sq hq H2 y
    rw [← mul_sub]
    refine dvd_mul_of_dvd_right ?_ _
    rw [hr, pow_mul]
    exact (dvd_mul_right 4 r).trans (by
      have := sub_dvd_pow_sub_pow ((1 + ω y) ^ 2 + 4 * r) ((1 + ω y) ^ 2) (N - 2 * m)
      rwa [add_sub_cancel_left] at this)
  have hsum := H.sum_teich_binom (by omega) (M := N - 2 * m) (by omega) (by omega)
  have hZ := jacobi_int_modFour (f := f) (m := m) hf2 (by omega)
  rw [← hf] at hZ
  have hZ' := four_dvd_natCast_sub (O := O) hZ
  rw [← hsum] at hZ'
  have := dvd_add (Finset.dvd_sum (s := univ) fun y _ => hAB y) hZ'
  convert this using 1
  rw [sum_sub_distrib]; ring

/-- **Gauss sums modulo four in characteristic two.** For `ψ` primitive and fixed by Frobenius and
`n < q - 1`: `g(τ^n) = g(τ)^{s(n)} w` with `w` a unit and `w ≡ -(-1)^{R(n)} (mod 4)`. -/
theorem gaussSum_pow_eq_mul_modFour [CharP F 2] {f : ℕ} (hf : Fintype.card F = 2 ^ f)
    (hf2 : 2 ≤ f) (H2 : ∀ x : O, red x = 0 → ∃ y, x = 2 * y) {ψ : AddChar F O}
    (hψ : ψ.IsPrimitive) (hfrob : ∀ x, ψ (x ^ 2) = ψ x) (n : ℕ) (hn : n < Fintype.card F - 1) :
    ∃ w : O, IsUnit w ∧ gaussSum (τ ^ n) ψ = gaussSum τ ψ ^ (Nat.digits 2 n).sum * w ∧
      (4 : O) ∣ w + (((HasseDavenportSign.R f n).negOnePow : ℤ) : O) := by
  obtain ⟨_, rfl⟩ := exists_field F
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  haveI : CharP κ 2 := (RingHom.charP_iff_charP ι 2).1 inferInstance
  have h4 : 4 ≤ 2 ^ f := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf2
  have hred4 : red 4 = 0 := by
    rw [show (4 : O) = 2 * 2 by norm_num, map_mul, map_ofNat, CharTwo.two_eq_zero, zero_mul]
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.eq_zero_or_pos n with rfl | h0
    · refine ⟨-1, isUnit_one.neg, ?_, ?_⟩
      · rw [pow_zero, Nat.digits_zero, List.sum_nil, pow_zero, one_mul]
        have h2 := AddChar.sum_eq_zero_of_ne_one (ψ := ψ) (by
          intro h; exact hψ one_ne_zero (by rw [AddChar.mulShift_one, h]))
        have h3 : ∑ x : F, ((1 : MulChar F O) x * ψ x - ψ x) = -1 := by
          rw [Fintype.sum_eq_single (0 : F) fun x hx => by
              rw [MulChar.one_apply (Ne.isUnit hx), one_mul, sub_self],
            MulChar.map_nonunit _ not_isUnit_zero, zero_mul, AddChar.map_zero_eq_one, zero_sub]
        rwa [sum_sub_distrib, h2, sub_zero] at h3
      · rw [HasseDavenportSign.R_zero, Int.negOnePow_zero]; simp
    · rcases Nat.even_or_odd n with ⟨k, rfl⟩ | ⟨m, rfl⟩
      · -- `n = 2k`
        have hk : 0 < k := by omega
        obtain ⟨w, hw, h1, h2⟩ := ih k (by omega) (by omega)
        have hdig : Nat.digits 2 (k + k) = 0 :: Nat.digits 2 k := by
          rw [Nat.digits_def' (by norm_num) h0, show (k + k) % 2 = 0 by omega,
            show (k + k) / 2 = k by omega]
        refine ⟨w, hw, ?_, ?_⟩
        · rw [hdig, List.sum_cons, zero_add, show k + k = k * 2 by ring, pow_mul,
            gaussSum_pow_char_of_frob 2 (τ ^ k) hfrob, h1]
        · rw [show k + k = 2 * k by ring, HasseDavenportSign.R_double]; exact h2
      · -- `n = b + 1` with `b = 2 m` even
        rcases Nat.eq_zero_or_pos m with rfl | hm
        · refine ⟨1, isUnit_one, ?_, ?_⟩
          · rw [show 2 * 0 + 1 = 1 from rfl, Nat.digits_of_lt 2 1 one_ne_zero (by norm_num)]; simp
          · have hR := HasseDavenportSign.R_succ (f := f) (b := 0) hf2 (by norm_num)
              (by rw [← hf]; omega)
            rw [HasseDavenportSign.R_zero, if_neg (by
              have := Nat.one_le_two_pow (n := f - 1); omega)] at hR
            rw [show 2 * 0 + 1 = 0 + 1 from rfl, hR]
            norm_num
        have hb : 2 * m + 1 < Fintype.card F - 1 := hn
        obtain ⟨w, hw, h1, h2⟩ := ih (2 * m) (by omega) (by omega)
        have hJ4 := H.jacobiSum_modFour hf hf2 H2 hm hb
        set J := jacobiSum τ (τ ^ (2 * m))
        set k := m + if 2 * m < 2 ^ (f - 1) then 1 else 0
        obtain ⟨s, hs⟩ := hJ4
        have hJ : J = (-1) ^ k + 4 * s := by rw [← hs]; ring
        have hJu : IsUnit J := H.isUnit_of_red_ne_zero _ (by
          rw [hJ, map_add, map_mul, hred4, zero_mul, add_zero, map_pow, map_neg, map_one]
          exact pow_ne_zero _ (neg_ne_zero.2 one_ne_zero))
        have hgs := jacobiSum_mul_nontrivial (χ := τ) (φ := τ ^ (2 * m))
          (by rw [← pow_succ']; exact H.pow_ne_one _ hb (Nat.succ_ne_zero _)) ψ
        rw [← pow_succ'] at hgs
        have hdig : (Nat.digits 2 (2 * m + 1)).sum = (Nat.digits 2 (2 * m)).sum + 1 := by
          rw [Nat.digits_def' (show 1 < 2 by norm_num) (show 0 < 2 * m + 1 by omega),
            Nat.digits_def' (show 1 < 2 by norm_num) (show 0 < 2 * m by omega),
            show (2 * m + 1) % 2 = 1 by omega, show (2 * m + 1) / 2 = m by omega,
            show 2 * m % 2 = 0 by omega, show 2 * m / 2 = m by omega, List.sum_cons, List.sum_cons]
          ring
        refine ⟨w * ↑hJu.unit⁻¹, hw.mul (Units.isUnit _), ?_, ?_⟩
        · have : gaussSum (τ ^ (2 * m + 1)) ψ = gaussSum τ ψ * gaussSum (τ ^ (2 * m)) ψ *
              ↑hJu.unit⁻¹ := by
            rw [← hgs, mul_assoc, IsUnit.mul_val_inv, mul_one]
          rw [this, h1, hdig, pow_succ]
          ring
        · -- the signs
          have hR := HasseDavenportSign.R_succ (f := f) (b := 2 * m) hf2 (by omega)
            (by rw [← hf]; exact hb)
          have hsgn : (HasseDavenportSign.R f (2 * m + 1)).negOnePow =
              (HasseDavenportSign.R f (2 * m)).negOnePow * ((k : ℕ) : ℤ).negOnePow := by
            rw [← Int.negOnePow_add, Int.negOnePow_eq_iff, hR, Int.even_iff]
            simp only [k]
            split_ifs <;> push_cast <;> omega
          set σ : O := (-1) ^ k
          have hσ2 : σ * σ = 1 := by simp only [σ]; rw [← pow_add, ← two_mul, pow_mul]; simp
          have hk' : ((((k : ℕ) : ℤ).negOnePow : ℤ) : O) = σ := by
            rw [Int.cast_negOnePow_natCast]
          have hinv : (4 : O) ∣ (↑hJu.unit⁻¹ : O) - σ := by
            have huJ : (↑hJu.unit⁻¹ : O) * J = 1 := IsUnit.val_inv_mul hJu
            generalize (↑hJu.unit⁻¹ : O) = u at huJ ⊢
            have e : u - σ = u * σ * (σ - J) := by
              linear_combination (-u) * hσ2 + σ * huJ
            rw [e, hJ, show σ - (σ + 4 * s) = 4 * -s by ring]
            exact dvd_mul_of_dvd_right (dvd_mul_right 4 _) _
          rw [hsgn, Units.val_mul, Int.cast_mul, hk']
          obtain ⟨t1, ht1⟩ := h2
          obtain ⟨t2, ht2⟩ := hinv
          refine ⟨t1 * ↑hJu.unit⁻¹ - (((HasseDavenportSign.R f (2 * m)).negOnePow : ℤ) : O) * t2, ?_⟩
          linear_combination (↑hJu.unit⁻¹ : O) * ht1 -
            (((HasseDavenportSign.R f (2 * m)).negOnePow : ℤ) : O) * ht2

end InverseTeichmuller
end Local

end Stickelberger
