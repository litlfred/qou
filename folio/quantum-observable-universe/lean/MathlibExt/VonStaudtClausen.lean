import Mathlib.NumberTheory.Bernoulli
import Mathlib.NumberTheory.Padics.PadicNorm
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.NumberTheory.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# von Staudt–Clausen at `p` and Kummer's congruence for power sums

Everything here comes from one formula, Faulhaber's `Σ_{a<p} a^k = Σ_i B_i C(k+1,i) p^{k+1-i}/(k+1)`
(Mathlib's `sum_range_pow`), read `p`-adically with `padicNorm`.

* `padicNorm_p_mul_bernoulli_le_one`: `p B_k` is `p`-integral for every `k`.
* `padicNorm_p_mul_bernoulli_sub_sum_le`: `p B_k ≡ Σ_{a<p} a^k (mod p)` for `p ≥ 3`.
* `prime_dvd_sum_pow`: `p ∣ Σ_{a<p} a^k` when `(p − 1) ∤ k` (power sums over `𝔽_p`).
* `padicNorm_bernoulli_le_one`: **von Staudt–Clausen, `p`-part**: `(p − 1) ∤ k ⇒ B_k` is
  `p`-integral.
* `padicNorm_p_mul_bernoulli_sub_sum_le_sq`: `p B_k ≡ Σ_{a<p} a^k (mod p²)` for `p ≥ 5`, `k`
  even.
* `powSum_add_mul_modEq`: `S(k + t(p−1)) ≡ S(k) + t (S(k+p−1) − S(k)) (mod p²)`
  (Fermat's little theorem lifted to `p²`).
* `sq_dvd_powSum_mul`: `p² ∣ S(pk)` when `(p − 1) ∤ k` (multiplication by a residue `c` with
  `c^k ≢ 1` permutes the residues, and `x ≡ y (p) ⇒ x^p ≡ y^p (p²)`).
* `powSum_kummer`: `k S(k') ≡ k' S(k) (mod p²)` for `k' = k + t(p − 1)`.
* `padicNorm_bernoulli_cross_le`: **Kummer's congruence, cross-multiplied**:
  `k B_{k'} ≡ k' B_k (mod p)` for `p ≥ 5`, even `k ≥ 2`, `(p − 1) ∤ k`.

The proofs are elementary (no `p`-adic analysis, no `L`-functions). Reference for the classical
statements: K. Ireland and M. Rosen, *A Classical Introduction to Modern Number Theory*, 2nd ed.,
GTM 84, Chapter 15, §§1–2; L. C. Washington, *Introduction to Cyclotomic Fields*, Thm. 5.10,
Cor. 5.14.

Sorry-free, axiom-free.
-/

open Finset

namespace VonStaudt

variable {p : ℕ} [hp : Fact p.Prime]

lemma padicNorm_pow (q : ℚ) (n : ℕ) : padicNorm p (q ^ n) = padicNorm p q ^ n :=
  IsAbsoluteValue.abv_pow (padicNorm p) q n

lemma padicNorm_p_pow (n : ℕ) : padicNorm p ((p : ℚ) ^ n) = ((p : ℚ)⁻¹) ^ n := by
  rw [padicNorm_pow, padicNorm.padicNorm_p_of_prime]

lemma inv_p_pow_le_one (n : ℕ) : ((p : ℚ)⁻¹) ^ n ≤ 1 := by
  have h1 : (1 : ℚ) ≤ p := by exact_mod_cast hp.out.one_lt.le
  exact pow_le_one₀ (inv_nonneg.2 (Nat.cast_nonneg _)) (inv_le_one_of_one_le₀ h1)

/-- `‖p^m/(m+1)‖_p ≤ ‖p^j‖_p` whenever `j ≤ m` and `m + 1 < p^(m+1-j)`: the denominator `m+1`
can absorb at most `m - j` factors of `p`. -/
lemma padicNorm_pow_div_succ_le (m j : ℕ) (hjm : j ≤ m) (hlt : m + 1 < p ^ (m + 1 - j)) :
    padicNorm p ((p : ℚ) ^ m / ((m : ℚ) + 1)) ≤ ((p : ℚ)⁻¹) ^ j := by
  obtain ⟨e, u, hu, hmu⟩ := Nat.exists_eq_pow_mul_and_not_dvd (Nat.succ_ne_zero m) p
    hp.out.one_lt.ne'
  rw [Nat.succ_eq_add_one] at hmu
  have hupos : 0 < u := Nat.pos_of_ne_zero (by rintro rfl; simp at hmu)
  have hpe : p ^ e ≤ m + 1 := by
    rw [hmu]; exact Nat.le_mul_of_pos_right _ hupos
  have hej : e + j ≤ m := by
    have : p ^ e < p ^ (m + 1 - j) := lt_of_le_of_lt hpe hlt
    have := (Nat.pow_lt_pow_iff_right hp.out.one_lt).1 this
    omega
  have hq : (p : ℚ) ^ m / ((m : ℚ) + 1) = (p : ℚ) ^ j * (p : ℚ) ^ (m - e - j) / (u : ℚ) := by
    have hm1 : ((m : ℚ) + 1) = (p : ℚ) ^ e * u := by exact_mod_cast hmu
    have hp0 : (p : ℚ) ≠ 0 := by exact_mod_cast hp.out.ne_zero
    have hu0 : (u : ℚ) ≠ 0 := by exact_mod_cast hupos.ne'
    rw [hm1, show (p : ℚ) ^ m = (p : ℚ) ^ e * ((p : ℚ) ^ j * (p : ℚ) ^ (m - e - j)) by
      rw [← pow_add, ← pow_add]; congr 1; omega]
    exact mul_div_mul_left _ _ (pow_ne_zero _ hp0)
  rw [hq, padicNorm.div, padicNorm.mul, padicNorm_p_pow, padicNorm_p_pow,
    (padicNorm.nat_eq_one_iff u).2 hu, div_one]
  exact mul_le_of_le_one_right (pow_nonneg (inv_nonneg.2 (Nat.cast_nonneg _)) _)
    (inv_p_pow_le_one _)

omit hp in
/-- Faulhaber at `n = p`, solved for `p·B_k`:
`p B_k = Σ_{a<p} a^k − Σ_{i<k} (p B_i) C(k,i) p^{k-i}/(k-i+1)`. -/
lemma p_mul_bernoulli_eq (k : ℕ) :
    (p : ℚ) * bernoulli k = (∑ a ∈ range p, (a : ℚ) ^ k) -
      ∑ i ∈ range k, ((p : ℚ) * bernoulli i) * (k.choose i : ℚ) *
        ((p : ℚ) ^ (k - i) / (((k - i : ℕ) : ℚ) + 1)) := by
  rw [sum_range_pow, sum_range_succ]
  simp only [Nat.choose_succ_self_right, Nat.add_sub_cancel_left, pow_one]
  have hk : (k : ℚ) + 1 ≠ 0 := by positivity
  have hlast : bernoulli k * ((k + 1 : ℕ) : ℚ) * (p : ℚ) / ((k : ℚ) + 1) = (p : ℚ) * bernoulli k := by
    push_cast
    rw [div_eq_mul_inv]
    linear_combination (bernoulli k * (p : ℚ)) * mul_inv_cancel₀ hk
  rw [hlast]
  have hsum : ∑ x ∈ range k, bernoulli x * (((k + 1).choose x : ℕ) : ℚ) * (p : ℚ) ^ (k + 1 - x) /
      ((k : ℚ) + 1) = ∑ i ∈ range k, ((p : ℚ) * bernoulli i) * (k.choose i : ℚ) *
        ((p : ℚ) ^ (k - i) / (((k - i : ℕ) : ℚ) + 1)) := by
    refine sum_congr rfl fun i hi => ?_
    have hik : i < k := mem_range.1 hi
    have hc := Nat.choose_mul_succ_eq k i
    have hc' : (k.choose i : ℚ) * ((k : ℚ) + 1) =
        ((k + 1).choose i : ℚ) * (((k - i : ℕ) : ℚ) + 1) := by
      have : k + 1 - i = (k - i) + 1 := by omega
      rw [this] at hc
      exact_mod_cast hc
    have hki : (((k - i : ℕ) : ℚ) + 1) ≠ 0 := by positivity
    rw [show k + 1 - i = (k - i) + 1 by omega, pow_succ]
    have ea := mul_inv_cancel₀ hk
    have eb := mul_inv_cancel₀ hki
    simp only [div_eq_mul_inv]
    linear_combination (bernoulli i * (p : ℚ) ^ (k - i) * p * (k.choose i : ℚ)
        * ((((k - i : ℕ) : ℚ) + 1))⁻¹) * ea
      + (-(bernoulli i * (p : ℚ) ^ (k - i) * p * ((k + 1).choose i : ℚ)
        * ((k : ℚ) + 1)⁻¹)) * eb
      + (-(bernoulli i * (p : ℚ) ^ (k - i) * p * ((k : ℚ) + 1)⁻¹
        * ((((k - i : ℕ) : ℚ) + 1))⁻¹)) * hc'
  rw [hsum]; ring

lemma padicNorm_natSum_pow_le_one (k : ℕ) : padicNorm p (∑ a ∈ range p, (a : ℚ) ^ k) ≤ 1 := by
  have : (∑ a ∈ range p, (a : ℚ) ^ k) = ((∑ a ∈ range p, a ^ k : ℕ) : ℚ) := by push_cast; rfl
  rw [this]; exact padicNorm.of_nat _

/-- **`p B_k` is `p`-integral** for every `k` and every prime `p` (the `p`-part of the
denominator of `B_k` is at most `p`). Strong induction on Faulhaber's formula at `n = p`. -/
theorem padicNorm_p_mul_bernoulli_le_one (k : ℕ) :
    padicNorm p ((p : ℚ) * bernoulli k) ≤ 1 := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    rw [p_mul_bernoulli_eq, sub_eq_add_neg]
    refine padicNorm.nonarchimedean.trans (max_le (padicNorm_natSum_pow_le_one k) ?_)
    rw [padicNorm.neg]
    refine padicNorm.sum_le' (fun i hi => ?_) zero_le_one
    have hik : i < k := mem_range.1 hi
    rw [padicNorm.mul, padicNorm.mul]
    have h1 := ih i hik
    have h2 : padicNorm p (k.choose i : ℚ) ≤ 1 := padicNorm.of_nat _
    have h3 : padicNorm p ((p : ℚ) ^ (k - i) / (((k - i : ℕ) : ℚ) + 1)) ≤ 1 := by
      simpa using padicNorm_pow_div_succ_le (p := p) (k - i) 0 (Nat.zero_le _)
        (Nat.lt_pow_self hp.out.one_lt)
    calc padicNorm p ((p : ℚ) * bernoulli i) * padicNorm p (k.choose i : ℚ) *
          padicNorm p ((p : ℚ) ^ (k - i) / (((k - i : ℕ) : ℚ) + 1)) ≤ 1 * 1 * 1 := by
          gcongr <;> first | exact padicNorm.nonneg _ | assumption
      _ = 1 := by norm_num

omit hp in
lemma succ_lt_pow_of_three_le (hp3 : 3 ≤ p) {m : ℕ} (hm : 1 ≤ m) : m + 1 < p ^ m := by
  have h1 : m + 1 ≤ 2 ^ m := Nat.lt_two_pow_self
  have h2 : 2 ^ m < p ^ m := Nat.pow_lt_pow_left (by omega) (by omega)
  omega

/-- **Faulhaber modulo `p`:** for `p ≥ 3`, `p B_k ≡ Σ_{a<p} a^k (mod p)`, i.e.
`‖p B_k − Σ_{a<p} a^k‖_p ≤ 1/p`. -/
theorem padicNorm_p_mul_bernoulli_sub_sum_le (hp3 : 3 ≤ p) (k : ℕ) :
    padicNorm p ((p : ℚ) * bernoulli k - ∑ a ∈ range p, (a : ℚ) ^ k) ≤ (p : ℚ)⁻¹ := by
  rw [p_mul_bernoulli_eq, sub_sub_cancel_left, padicNorm.neg]
  refine padicNorm.sum_le' (fun i hi => ?_) (inv_nonneg.2 (Nat.cast_nonneg _))
  have hik : i < k := mem_range.1 hi
  rw [padicNorm.mul, padicNorm.mul]
  have h1 := padicNorm_p_mul_bernoulli_le_one (p := p) i
  have h2 : padicNorm p (k.choose i : ℚ) ≤ 1 := padicNorm.of_nat _
  have h3 : padicNorm p ((p : ℚ) ^ (k - i) / (((k - i : ℕ) : ℚ) + 1)) ≤ (p : ℚ)⁻¹ := by
    simpa using padicNorm_pow_div_succ_le (p := p) (k - i) 1 (by omega)
      (by simpa [show k - i + 1 - 1 = k - i by omega] using
        succ_lt_pow_of_three_le hp3 (m := k - i) (by omega))
  calc padicNorm p ((p : ℚ) * bernoulli i) * padicNorm p (k.choose i : ℚ) *
        padicNorm p ((p : ℚ) ^ (k - i) / (((k - i : ℕ) : ℚ) + 1)) ≤ 1 * 1 * (p : ℚ)⁻¹ := by
        gcongr <;> first | exact padicNorm.nonneg _ | assumption
    _ = (p : ℚ)⁻¹ := by ring

/-- **Power sums over `𝔽_p`:** if `(p − 1) ∤ k` then `p ∣ Σ_{a<p} a^k`. -/
theorem prime_dvd_sum_pow (k : ℕ) (hk : ¬ (p - 1) ∣ k) : p ∣ ∑ a ∈ range p, a ^ k := by
  have hk0 : k ≠ 0 := by rintro rfl; exact hk (dvd_zero _)
  rw [← ZMod.natCast_eq_zero_iff]
  push_cast
  have hbij : ∑ a ∈ range p, (a : ZMod p) ^ k = ∑ x : ZMod p, x ^ k := by
    refine sum_bij' (fun a _ => (a : ZMod p)) (fun x _ => x.val) (fun _ _ => mem_univ _)
      (fun x _ => mem_range.2 (ZMod.val_lt x)) (fun a ha => ?_) (fun x _ => ZMod.natCast_zmod_val x)
      (fun _ _ => rfl)
    exact ZMod.val_cast_of_lt (mem_range.1 ha)
  rw [hbij]
  classical
  let φ : (ZMod p)ˣ ↪ ZMod p := ⟨fun x ↦ x, Units.val_injective⟩
  have hmap : univ.map φ = univ \ {0} := by
    ext x
    simp only [mem_map, mem_univ, Function.Embedding.coeFn_mk, true_and, mem_sdiff,
      mem_singleton, φ]
    exact isUnit_iff_ne_zero
  calc ∑ x : ZMod p, x ^ k = ∑ x ∈ univ \ {(0 : ZMod p)}, x ^ k := by
        rw [← sum_sdiff ({0} : Finset (ZMod p)).subset_univ, sum_singleton, zero_pow hk0, add_zero]
    _ = ∑ x : (ZMod p)ˣ, ((x : ZMod p) ^ k) := by simp [φ, ← hmap, univ.sum_map φ]
    _ = 0 := by rw [FiniteField.sum_pow_units, ZMod.card, if_neg hk]

/-- **von Staudt–Clausen, `p`-part.** If `(p − 1) ∤ k` then `B_k` is `p`-integral:
`‖B_k‖_p ≤ 1`, i.e. `p` does not divide the denominator of `B_k`. -/
theorem padicNorm_bernoulli_le_one (k : ℕ) (hk : ¬ (p - 1) ∣ k) :
    padicNorm p (bernoulli k) ≤ 1 := by
  have hp2 := hp.out.two_le
  have hp3 : 3 ≤ p := by
    rcases Nat.lt_or_ge p 3 with h | h
    · exfalso; apply hk; rw [show p = 2 by omega]; exact one_dvd _
    · exact h
  have hS : padicNorm p (∑ a ∈ range p, (a : ℚ) ^ k) ≤ (p : ℚ)⁻¹ := by
    obtain ⟨t, ht⟩ := prime_dvd_sum_pow k hk
    have : (∑ a ∈ range p, (a : ℚ) ^ k) = (p : ℚ) * (t : ℚ) := by exact_mod_cast ht
    rw [this, padicNorm.mul, padicNorm.padicNorm_p_of_prime]
    exact mul_le_of_le_one_right (inv_nonneg.2 (Nat.cast_nonneg _)) (padicNorm.of_nat _)
  have hpB : padicNorm p ((p : ℚ) * bernoulli k) ≤ (p : ℚ)⁻¹ := by
    rw [show (p : ℚ) * bernoulli k = ((p : ℚ) * bernoulli k - ∑ a ∈ range p, (a : ℚ) ^ k) +
      ∑ a ∈ range p, (a : ℚ) ^ k by ring]
    exact padicNorm.nonarchimedean.trans
      (max_le (padicNorm_p_mul_bernoulli_sub_sum_le hp3 k) hS)
  rw [padicNorm.mul, padicNorm.padicNorm_p_of_prime] at hpB
  have hp0 : (0 : ℚ) < (p : ℚ)⁻¹ := by
    exact inv_pos.2 (by exact_mod_cast hp.out.pos)
  nlinarith [padicNorm.nonneg (p := p) (bernoulli k)]



/-- The integer power sum `S(n) = Σ_{a<p} a^n`. -/
def powSum (p n : ℕ) : ℤ := ∑ a ∈ range p, (a : ℤ) ^ n

omit hp in
/-- `(1 + y)^t ≡ 1 + t y (mod p²)` when `p ∣ y`. -/
lemma one_add_pow_modEq {y : ℤ} (hy : (p : ℤ) ∣ y) (t : ℕ) :
    (1 + y) ^ t ≡ 1 + t * y [ZMOD (p : ℤ) ^ 2] := by
  induction t with
  | zero => simp
  | succ t ih =>
    obtain ⟨z, rfl⟩ := hy
    have : (1 + (p : ℤ) * z) ^ (t + 1) - (1 + ((t + 1 : ℕ) : ℤ) * ((p : ℤ) * z)) =
        ((1 + (p : ℤ) * z) ^ t - (1 + t * ((p : ℤ) * z))) * (1 + (p : ℤ) * z) +
          (p : ℤ) ^ 2 * (t * z ^ 2) := by push_cast; ring
    refine Int.ModEq.symm (Int.modEq_iff_dvd.2 ?_)
    rw [this]
    exact dvd_add (dvd_mul_of_dvd_left (Int.modEq_iff_dvd.1 ih.symm) _) (dvd_mul_right _ _)

/-- Termwise: `a^{k+t(p-1)} ≡ a^k + t(a^{k+p-1} − a^k) (mod p²)` for `a < p`, `k ≥ 1`. -/
lemma pow_add_mul_modEq (k t a : ℕ) (hk : 1 ≤ k) (ha : a < p) :
    (a : ℤ) ^ (k + t * (p - 1)) ≡ (a : ℤ) ^ k + t * ((a : ℤ) ^ (k + (p - 1)) - (a : ℤ) ^ k)
      [ZMOD (p : ℤ) ^ 2] := by
  rcases Nat.eq_zero_or_pos a with rfl | ha0
  · simp [zero_pow (by omega : k + t * (p - 1) ≠ 0), zero_pow (by omega : k ≠ 0),
      zero_pow (by omega : k + (p - 1) ≠ 0)]
  · have hcop : IsCoprime (a : ℤ) p := by
      rw [Int.isCoprime_iff_gcd_eq_one]
      have : Nat.Coprime a p := Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hp.out).2
        (Nat.not_dvd_of_pos_of_lt ha0 ha))
      simpa [Int.gcd_natCast_natCast] using this
    have hferm : (p : ℤ) ∣ (a : ℤ) ^ (p - 1) - 1 :=
      (Int.ModEq.pow_card_sub_one_eq_one hp.out hcop).symm.dvd
    have h := one_add_pow_modEq hferm t
    rw [add_sub_cancel] at h
    have e1 : (a : ℤ) ^ (k + t * (p - 1)) = (a : ℤ) ^ k * ((a : ℤ) ^ (p - 1)) ^ t := by
      rw [← pow_mul, ← pow_add, mul_comm t]
    have e2 : (a : ℤ) ^ k + t * ((a : ℤ) ^ (k + (p - 1)) - (a : ℤ) ^ k) =
        (a : ℤ) ^ k * (1 + t * ((a : ℤ) ^ (p - 1) - 1)) := by rw [pow_add]; ring
    rw [e1, e2]
    exact h.mul_left _

/-- **Power sums along `k + t(p−1)` are affine in `t` modulo `p²`.** -/
lemma powSum_add_mul_modEq (k t : ℕ) (hk : 1 ≤ k) :
    powSum p (k + t * (p - 1)) ≡ powSum p k + t * (powSum p (k + (p - 1)) - powSum p k)
      [ZMOD (p : ℤ) ^ 2] := by
  unfold powSum
  rw [mul_sub, Finset.mul_sum, Finset.mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
  refine Int.modEq_iff_dvd.2 ?_
  rw [← sum_sub_distrib]
  refine dvd_sum fun a ha => ?_
  have := pow_add_mul_modEq (p := p) k t a hk (mem_range.1 ha)
  rw [mul_sub] at this
  exact Int.modEq_iff_dvd.1 this

/-- A nonzero residue whose `k`-th power is not `1`, when `(p − 1) ∤ k`. -/
lemma exists_pow_ne_one (k : ℕ) (hk : ¬ (p - 1) ∣ k) :
    ∃ c : ℕ, c < p ∧ (c : ZMod p) ≠ 0 ∧ ((c : ZMod p)) ^ k ≠ 1 := by
  classical
  by_contra! h
  have hsum := FiniteField.sum_pow_units (ZMod p) k
  rw [ZMod.card, if_neg hk] at hsum
  have : ∑ x : (ZMod p)ˣ, ((x : ZMod p) ^ k) = ∑ _x : (ZMod p)ˣ, (1 : ZMod p) := by
    refine sum_congr rfl fun x _ => ?_
    have := h (x : ZMod p).val (ZMod.val_lt _)
    rw [ZMod.natCast_zmod_val] at this
    exact this x.ne_zero
  rw [this, sum_const, card_univ, ZMod.card_units_eq_totient, Nat.totient_prime hp.out,
    nsmul_eq_mul, mul_one, Nat.cast_sub hp.out.one_le, ZMod.natCast_self, Nat.cast_one,
    zero_sub] at hsum
  exact one_ne_zero (neg_eq_zero.1 hsum)

/-- Multiplication by a unit mod `p` permutes `{0, …, p−1}`. -/
lemma sum_range_mul_mod {M : Type*} [AddCommMonoid M] (f : ℕ → M) (c : ℕ)
    (hc : ¬ p ∣ c) : ∑ a ∈ range p, f (c * a % p) = ∑ a ∈ range p, f a := by
  have hinj : Set.InjOn (fun a => c * a % p) (range p : Set ℕ) := by
    intro a ha b hb hab
    simp only [coe_range, Set.mem_Iio] at ha hb
    have h1 : ((c * a : ℕ) : ZMod p) = ((c * b : ℕ) : ZMod p) := by
      rw [ZMod.natCast_eq_natCast_iff']; exact hab
    push_cast at h1
    have hc' : (c : ZMod p) ≠ 0 := by rwa [Ne, ZMod.natCast_eq_zero_iff]
    have h2 := mul_left_cancel₀ hc' h1
    rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] at h2
    exact h2
  have himg : (range p).image (fun a => c * a % p) = range p := by
    apply eq_of_subset_of_card_le
    · intro x hx
      obtain ⟨a, -, rfl⟩ := mem_image.1 hx
      exact mem_range.2 (Nat.mod_lt _ hp.out.pos)
    · rw [card_image_of_injOn hinj]
  conv_rhs => rw [← himg]
  rw [sum_image hinj]

/-- **The `p`-th power trick:** if `(p − 1) ∤ k` then `p² ∣ Σ_{a<p} a^{pk}`. -/
theorem sq_dvd_powSum_mul (k : ℕ) (hk : ¬ (p - 1) ∣ k) : (p : ℤ) ^ 2 ∣ powSum p (p * k) := by
  obtain ⟨c, -, hc0, hck⟩ := exists_pow_ne_one k hk
  have hc : ¬ p ∣ c := by rwa [Ne, ZMod.natCast_eq_zero_iff] at hc0
  have hmain : (p : ℤ) ^ 2 ∣ ((c : ℤ) ^ (p * k) - 1) * powSum p (p * k) := by
    have e1 : ((c : ℤ) ^ (p * k) - 1) * powSum p (p * k) =
        ∑ a ∈ range p, ((((c * a : ℕ) : ℤ) ^ k) ^ p ^ 1 - (((c * a % p : ℕ) : ℤ) ^ k) ^ p ^ 1) := by
      unfold powSum
      rw [sum_sub_distrib, sub_mul, one_mul, Finset.mul_sum,
        sum_range_mul_mod (fun a => ((a : ℤ) ^ k) ^ p ^ 1) c hc]
      congr 1
      · refine sum_congr rfl fun a _ => ?_
        push_cast; rw [← pow_mul, pow_one, mul_comm k p, mul_pow]
      · refine sum_congr rfl fun a _ => ?_
        rw [← pow_mul, pow_one, mul_comm k p]
    rw [e1]
    refine dvd_sum fun a _ => ?_
    have hmod : ((c * a % p : ℕ) : ℤ) ≡ ((c * a : ℕ) : ℤ) [ZMOD p] := by
      rw [Int.natCast_mod]; exact Int.mod_modEq _ _
    have := dvd_sub_pow_of_dvd_sub (R := ℤ) (p := p) ((hmod.pow k).dvd) 1
    simpa using this
  have hnot : ¬ (p : ℤ) ∣ (c : ℤ) ^ (p * k) - 1 := by
    intro h
    have h' := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).2 h
    push_cast at h'
    rw [pow_mul, ZMod.pow_card] at h'
    exact hck (sub_eq_zero.1 h')
  exact Prime.pow_dvd_of_dvd_mul_left (Nat.prime_iff_prime_int.mp hp.out) 2 hnot hmain

/-- **Kummer's congruence for power sums.** If `k ≥ 1`, `(p − 1) ∤ k` and `k' = k + t(p−1)`,
then `k · S(k') ≡ k' · S(k) (mod p²)`. -/
theorem powSum_kummer (k t : ℕ) (hk1 : 1 ≤ k) (hk : ¬ (p - 1) ∣ k) :
    (p : ℤ) ^ 2 ∣ (k : ℤ) * powSum p (k + t * (p - 1)) - ((k + t * (p - 1) : ℕ) : ℤ) * powSum p k := by
  have h1 := Int.modEq_iff_dvd.1 (powSum_add_mul_modEq (p := p) k t hk1)
  have hpk : p * k = k + k * (p - 1) := by
    have := hp.out.one_le
    rcases p with _ | p
    · omega
    · simp [Nat.succ_mul]; ring
  have h2 := Int.modEq_iff_dvd.1 (powSum_add_mul_modEq (p := p) k k hk1)
  rw [← hpk] at h2
  have h3 := sq_dvd_powSum_mul (p := p) k hk
  have h4 : (p : ℤ) ∣ powSum p k := by
    have := prime_dvd_sum_pow (p := p) k hk
    unfold powSum; exact_mod_cast Int.natCast_dvd_natCast.2 this
  obtain ⟨a, ha⟩ := h1
  obtain ⟨b, hb⟩ := h2
  obtain ⟨c, hc⟩ := h3
  obtain ⟨d, hd⟩ := h4
  have hp1 : (((p - 1 : ℕ)) : ℤ) = (p : ℤ) - 1 := by
    rw [Nat.cast_sub hp.out.one_le]; simp
  refine ⟨-(k : ℤ) * a + t * b + t * c - t * d, ?_⟩
  push_cast [hp1] at ha hb ⊢
  linear_combination (-(k : ℤ)) * ha + (t : ℤ) * hb + (t : ℤ) * hc - (t : ℤ) * (p : ℤ) * hd

lemma succ_lt_pow_pred_of_five_le (hp5 : 5 ≤ p) {m : ℕ} (hm : 2 ≤ m) : m + 1 < p ^ (m - 1) := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 2 := ⟨m - 2, by omega⟩
  have h1 : n < p ^ n := Nat.lt_pow_self hp.out.one_lt
  rw [show n + 2 - 1 = n + 1 by omega, pow_succ]
  nlinarith

/-- **Faulhaber modulo `p²`:** for `p ≥ 5` and even `k ≥ 2`,
`‖p B_k − Σ_{a<p} a^k‖_p ≤ p^{-2}`. -/
theorem padicNorm_p_mul_bernoulli_sub_sum_le_sq (hp5 : 5 ≤ p) (k : ℕ) (hk2 : 2 ≤ k)
    (hke : Even k) :
    padicNorm p ((p : ℚ) * bernoulli k - ∑ a ∈ range p, (a : ℚ) ^ k) ≤ ((p : ℚ)⁻¹) ^ 2 := by
  have hnn : (0 : ℚ) ≤ (p : ℚ)⁻¹ := inv_nonneg.2 (Nat.cast_nonneg _)
  have hq1 : padicNorm p ((p : ℚ) ^ 1 / ((1 : ℕ) + 1)) ≤ ((p : ℚ)⁻¹) ^ 1 :=
    padicNorm_pow_div_succ_le (p := p) 1 1 le_rfl (by simp; omega)
  rw [p_mul_bernoulli_eq, sub_sub_cancel_left, padicNorm.neg]
  obtain ⟨k₀, rfl⟩ : ∃ k₀, k = k₀ + 1 := ⟨k - 1, by omega⟩
  rw [sum_range_succ]
  refine padicNorm.nonarchimedean.trans (max_le ?_ ?_)
  · refine padicNorm.sum_le' (fun i hi => ?_) (by positivity)
    have hik : i < k₀ := mem_range.1 hi
    rw [padicNorm.mul, padicNorm.mul]
    have h1 := padicNorm_p_mul_bernoulli_le_one (p := p) i
    have h2 : padicNorm p ((k₀ + 1).choose i : ℚ) ≤ 1 := padicNorm.of_nat _
    have h3 : padicNorm p ((p : ℚ) ^ (k₀ + 1 - i) / (((k₀ + 1 - i : ℕ) : ℚ) + 1)) ≤
        ((p : ℚ)⁻¹) ^ 2 :=
      padicNorm_pow_div_succ_le (p := p) (k₀ + 1 - i) 2 (by omega)
        (by simpa [show k₀ + 1 - i + 1 - 2 = k₀ + 1 - i - 1 by omega] using
          succ_lt_pow_pred_of_five_le hp5 (m := k₀ + 1 - i) (by omega))
    calc _ ≤ 1 * 1 * ((p : ℚ)⁻¹) ^ 2 := by gcongr <;> first | exact padicNorm.nonneg _ | assumption
      _ = _ := by ring
  · rw [show k₀ + 1 - k₀ = 1 by omega]
    rcases Nat.lt_or_ge k₀ 2 with hk0 | hk0
    · -- `k = 2`: the term is `(p B_1) · 2 · p/2` with `p B_1 = −p/2`.
      obtain rfl : k₀ = 1 := by omega
      rw [bernoulli_one, padicNorm.mul, padicNorm.mul]
      have hB : (p : ℚ) * (-1 / 2) = -((p : ℚ) ^ 1 / ((1 : ℕ) + 1)) := by push_cast; ring
      rw [hB, padicNorm.neg]
      calc _ ≤ ((p : ℚ)⁻¹) ^ 1 * 1 * ((p : ℚ)⁻¹) ^ 1 := by
            gcongr <;> first | exact padicNorm.nonneg _ | exact padicNorm.of_nat _ | assumption
        _ = _ := by ring
    · -- `k ≥ 4`: `B_{k-1} = 0`.
      have hodd : Odd k₀ := by
        rcases hke with ⟨r, hr⟩; exact ⟨r - 1, by omega⟩
      rw [bernoulli_eq_bernoulli'_of_ne_one (by omega), bernoulli'_eq_zero_of_odd hodd (by omega)]
      simp

lemma padicNorm_le_inv_of_p_mul {x : ℚ} (h : padicNorm p ((p : ℚ) * x) ≤ ((p : ℚ)⁻¹) ^ 2) :
    padicNorm p x ≤ (p : ℚ)⁻¹ := by
  rw [padicNorm.mul, padicNorm.padicNorm_p_of_prime] at h
  have hp0 : (0 : ℚ) < (p : ℚ)⁻¹ := inv_pos.2 (by exact_mod_cast hp.out.pos)
  nlinarith [padicNorm.nonneg (p := p) x]

/-- **Kummer's congruence for Bernoulli numbers, cross-multiplied.** For a prime `p ≥ 5`, even
`k ≥ 2` with `(p − 1) ∤ k`, and `k' = k + t(p − 1)`: `k B_{k'} ≡ k' B_k (mod p)`. -/
theorem padicNorm_bernoulli_cross_le (hp5 : 5 ≤ p) (k t : ℕ) (hk2 : 2 ≤ k) (hke : Even k)
    (hk : ¬ (p - 1) ∣ k) :
    padicNorm p ((k : ℚ) * bernoulli (k + t * (p - 1)) -
      ((k + t * (p - 1) : ℕ) : ℚ) * bernoulli k) ≤ (p : ℚ)⁻¹ := by
  set k' := k + t * (p - 1) with hk'
  have hk'e : Even k' := by
    have : Even (p - 1) := by
      rcases hp.out.eq_two_or_odd' with h | h
      · omega
      · exact h.tsub_odd odd_one
    exact hke.add (this.mul_left t)
  have hk'2 : 2 ≤ k' := by omega
  apply padicNorm_le_inv_of_p_mul
  have hS : ∀ n, (powSum p n : ℚ) = ∑ a ∈ range p, (a : ℚ) ^ n := by
    intro n; simp [powSum]
  have hX := padicNorm_p_mul_bernoulli_sub_sum_le_sq hp5 k hk2 hke
  have hX' := padicNorm_p_mul_bernoulli_sub_sum_le_sq hp5 k' hk'2 hk'e
  have hY : padicNorm p (((k : ℤ) * powSum p k' - (k' : ℤ) * powSum p k : ℤ) : ℚ) ≤
      ((p : ℚ)⁻¹) ^ 2 := by
    have hkum := powSum_kummer (p := p) k t (by omega) hk
    rw [← hk'] at hkum
    have := (padicNorm.dvd_iff_norm_le (p := p) (n := 2)).1 (by exact_mod_cast hkum)
    simpa [zpow_neg, inv_pow] using this
  rw [show (p : ℚ) * ((k : ℚ) * bernoulli k' - (k' : ℚ) * bernoulli k) =
      ((k : ℚ) * ((p : ℚ) * bernoulli k' - ∑ a ∈ range p, (a : ℚ) ^ k') +
        (-((k' : ℚ) * ((p : ℚ) * bernoulli k - ∑ a ∈ range p, (a : ℚ) ^ k)))) +
      (((k : ℤ) * powSum p k' - (k' : ℤ) * powSum p k : ℤ) : ℚ) by push_cast [hS]; ring]
  refine padicNorm.nonarchimedean.trans (max_le (padicNorm.nonarchimedean.trans (max_le ?_ ?_)) hY)
  · rw [padicNorm.mul]
    calc _ ≤ 1 * ((p : ℚ)⁻¹) ^ 2 := by gcongr <;> first | exact padicNorm.of_nat _ | exact padicNorm.nonneg _ | assumption
      _ = _ := one_mul _
  · rw [padicNorm.neg, padicNorm.mul]
    calc _ ≤ 1 * ((p : ℚ)⁻¹) ^ 2 := by gcongr <;> first | exact padicNorm.of_nat _ | exact padicNorm.nonneg _ | assumption
      _ = _ := one_mul _

/-- `‖y‖_p ≤ 1` means `p` does not divide the denominator of `y`. -/
lemma not_dvd_den_of_padicNorm_le_one {y : ℚ} (h : padicNorm p y ≤ 1) : ¬ (p : ℤ) ∣ (y.den : ℤ) := by
  intro hd
  have hd' : p ∣ y.den := by exact_mod_cast hd
  have hnum : ¬ (p : ℤ) ∣ y.num := by
    intro hn
    have h1 : p ∣ y.num.natAbs := Int.natCast_dvd.1 hn
    have := Nat.dvd_gcd h1 hd'
    rw [y.reduced.gcd_eq_one] at this
    exact hp.out.one_lt.ne' (Nat.dvd_one.1 this)
  have hy : y = (y.num : ℚ) / (y.den : ℚ) := (Rat.num_div_den y).symm
  rw [hy, padicNorm.div, (padicNorm.int_eq_one_iff _).2 hnum] at h
  have hlt : padicNorm p (y.den : ℚ) < 1 := (padicNorm.nat_lt_one_iff _).2 hd'
  have hpos : 0 < padicNorm p (y.den : ℚ) := by
    rcases (padicNorm.nonneg (p := p) (y.den : ℚ)).lt_or_eq with h' | h'
    · exact h'
    · exfalso; have := padicNorm.zero_of_padicNorm_eq_zero h'.symm
      exact y.den_nz (by exact_mod_cast this)
  rw [div_le_iff₀ hpos, one_mul] at h
  linarith

end VonStaudt