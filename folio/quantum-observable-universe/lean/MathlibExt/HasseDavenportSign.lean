import MathlibExt.HermiteFract
import Mathlib.Algebra.Order.Ring.Abs

/-!
# The sign statistic for Gauss sums in characteristic two

For `N = 2^f - 1` and `0 ≤ a < N`, `R f a = ∑_{i<f} Φ(2^i a / N)` with
`Φ(t) = ⌊t + 3/4⌋ - ⌊t + 1/2⌋`, the indicator of `{t} ∈ [1/4, 1/2)`. In binary, `R f a` counts the
cyclic runs of `1`s of the `f`-digit expansion of `a`. It decides the Gauss sum `g(τ^a)` modulo
`4 g(τ)^{s(a)}`.

* `even_hasseDavenport`: the parity identity behind the Hasse–Davenport product formula,
  `∑_{j<n} R(c + jK) ≡ R(nc) + ∑_{0<j<n} R(jK) (mod 2)` for `nK = N`, `c < K`.
* `R_double`, `R_succ`: the recursion in the last binary digit.
-/

set_option autoImplicit false
open Finset

namespace HasseDavenportSign

/-- `Φ(t) = ⌊t + 3/4⌋ - ⌊t + 1/2⌋`. -/
def Φ (t : ℚ) : ℤ := ⌊t + 3 / 4⌋ - ⌊t + 1 / 2⌋

/-- The sign statistic `R f a = ∑_{i<f} Φ(2^i a / (2^f - 1))`. -/
def R (f a : ℕ) : ℤ := ∑ i ∈ range f, Φ ((2 : ℚ) ^ i * a / (2 ^ f - 1))

theorem Φ_eq_fract (t : ℚ) :
    (Φ t : ℚ) = 1 / 4 - Int.fract (t + 3 / 4) + Int.fract (t + 1 / 2) := by
  rw [Φ, Int.cast_sub, Int.fract, Int.fract]; ring

theorem Φ_add_int (t : ℚ) (k : ℤ) : Φ (t + k) = Φ t := by
  rw [Φ, Φ, show t + k + 3 / 4 = t + 3 / 4 + k by ring, show t + k + 1 / 2 = t + 1 / 2 + k by ring,
    Int.floor_add_intCast, Int.floor_add_intCast]
  ring

theorem Φ_zero : Φ 0 = 0 := by
  rw [Φ, zero_add, zero_add, show ⌊(3 / 4 : ℚ)⌋ = 0 from Int.floor_eq_zero_iff.2 ⟨by norm_num,
    by norm_num⟩, show ⌊(1 / 2 : ℚ)⌋ = 0 from Int.floor_eq_zero_iff.2 ⟨by norm_num, by norm_num⟩,
    sub_zero]

/-- A sum of `Φ` over a coset of `(1/n)ℤ`. -/
theorem sum_Φ {n m : ℕ} (hn : 0 < n) (hm : m.Coprime n) (z : ℚ) :
    (∑ j ∈ range n, (Φ (z + ((j * m : ℕ) : ℚ) / n) : ℚ)) =
      n / 4 - Int.fract (n * z + 3 * n / 4) + Int.fract (n * z + n / 2) := by
  have h1 := HermiteFract.sum_fract_add_mul_div' hn hm (z + 3 / 4)
  have h2 := HermiteFract.sum_fract_add_mul_div' hn hm (z + 1 / 2)
  have e1 : ∀ j : ℕ, z + ((j * m : ℕ) : ℚ) / n + 3 / 4 = z + 3 / 4 + ((j * m : ℕ) : ℚ) / n :=
    fun j => by ring
  have e2 : ∀ j : ℕ, z + ((j * m : ℕ) : ℚ) / n + 1 / 2 = z + 1 / 2 + ((j * m : ℕ) : ℚ) / n :=
    fun j => by ring
  simp only [Φ_eq_fract, e1, e2, sum_add_distrib, sum_sub_distrib, sum_const, card_range,
    nsmul_eq_mul, h1, h2]
  rw [show (n : ℚ) * (z + 3 / 4) = n * z + 3 * n / 4 by ring,
    show (n : ℚ) * (z + 1 / 2) = n * z + n / 2 by ring]
  ring

theorem fract_add_natCast (t : ℚ) (k : ℕ) : Int.fract (t + k) = Int.fract t :=
  Int.fract_add_natCast t k

/-- The defect of one rotation: zero when `n ≡ 1 (mod 4)`, `⌊x + 1/4⌋ - ⌊x + 3/4⌋` when
`n ≡ 3 (mod 4)`. -/
theorem defect_eq {n : ℕ} (hn : n % 2 = 1) (x : ℚ) :
    (n / 4 - Int.fract (x + 3 * n / 4) + Int.fract (x + n / 2) : ℚ) - Φ x -
        (n / 4 - Int.fract (3 * n / 4 : ℚ) + Int.fract (n / 2 : ℚ)) =
      if n % 4 = 1 then 0 else ((⌊x + 1 / 4⌋ - ⌊x + 3 / 4⌋ : ℤ) : ℚ) := by
  have f34 : Int.fract (3 / 4 : ℚ) = 3 / 4 := Int.fract_eq_self.2 ⟨by norm_num, by norm_num⟩
  have f12 : Int.fract (1 / 2 : ℚ) = 1 / 2 := Int.fract_eq_self.2 ⟨by norm_num, by norm_num⟩
  have f14 : Int.fract (1 / 4 : ℚ) = 1 / 4 := Int.fract_eq_self.2 ⟨by norm_num, by norm_num⟩
  rw [Φ_eq_fract]
  split_ifs with h1
  · obtain ⟨k, hk⟩ : ∃ k, n = 4 * k + 1 := ⟨n / 4, by omega⟩
    subst hk
    have a1 : x + 3 * ((4 * k + 1 : ℕ) : ℚ) / 4 = x + 3 / 4 + ((3 * k : ℕ) : ℚ) := by push_cast; ring
    have a2 : x + ((4 * k + 1 : ℕ) : ℚ) / 2 = x + 1 / 2 + ((2 * k : ℕ) : ℚ) := by push_cast; ring
    have a3 : 3 * ((4 * k + 1 : ℕ) : ℚ) / 4 = 3 / 4 + ((3 * k : ℕ) : ℚ) := by push_cast; ring
    have a4 : ((4 * k + 1 : ℕ) : ℚ) / 2 = 1 / 2 + ((2 * k : ℕ) : ℚ) := by push_cast; ring
    rw [a1, a2, a3, a4, fract_add_natCast, fract_add_natCast, fract_add_natCast,
      fract_add_natCast, f34, f12]
    ring
  · obtain ⟨k, hk⟩ : ∃ k, n = 4 * k + 3 := ⟨n / 4, by omega⟩
    subst hk
    have a1 : x + 3 * ((4 * k + 3 : ℕ) : ℚ) / 4 = x + 1 / 4 + ((3 * k + 2 : ℕ) : ℚ) := by
      push_cast; ring
    have a2 : x + ((4 * k + 3 : ℕ) : ℚ) / 2 = x + 1 / 2 + ((2 * k + 1 : ℕ) : ℚ) := by push_cast; ring
    have a3 : 3 * ((4 * k + 3 : ℕ) : ℚ) / 4 = 1 / 4 + ((3 * k + 2 : ℕ) : ℚ) := by push_cast; ring
    have a4 : ((4 * k + 3 : ℕ) : ℚ) / 2 = 1 / 2 + ((2 * k + 1 : ℕ) : ℚ) := by push_cast; ring
    rw [a1, a2, a3, a4, fract_add_natCast, fract_add_natCast, fract_add_natCast,
      fract_add_natCast, f14, f12, Int.cast_sub, ← Int.self_sub_fract, ← Int.self_sub_fract]
    ring

/-- `B(w) = ⌊2w⌋ - 2⌊w⌋`, the first binary digit of `{w}`. -/
def B (w : ℚ) : ℤ := ⌊2 * w⌋ - 2 * ⌊w⌋

theorem B_add_natCast (w : ℚ) (k : ℕ) : B (w + k) = B w := by
  rw [B, B, show 2 * (w + k) = 2 * w + ((2 * k : ℕ) : ℚ) by push_cast; ring, Int.floor_add_natCast,
    Int.floor_add_natCast]
  push_cast; ring

/-- `⌊w + 3/4⌋ - ⌊w + 1/4⌋ = B(w) + B(2w) - 2(⌊w + 1/4⌋ - ⌊w⌋)`. -/
theorem floor_sub_eq_B (w : ℚ) :
    ⌊w + 3 / 4⌋ - ⌊w + 1 / 4⌋ = B w + B (2 * w) - 2 * (⌊w + 1 / 4⌋ - ⌊w⌋) := by
  have h4 := HermiteFract.sum_floor_add_div (n := 4) (by norm_num) w
  have h2 := HermiteFract.sum_floor_add_div (n := 2) (by norm_num) w
  simp only [sum_range_succ, sum_range_zero, zero_add, Nat.cast_zero, zero_div, add_zero,
    Nat.cast_one, Nat.cast_ofNat] at h4 h2
  rw [show w + 2 / 4 = w + 1 / 2 by ring] at h4
  rw [B, B, ← mul_assoc, show (2 : ℚ) * 2 = 4 by norm_num]
  linarith

/-- The number of cyclic changes of the first binary digit along the orbit `x, 2x, …, 2^{f-1} x`
is even. -/
theorem even_sum_floor_sub {f : ℕ} {x : ℚ} {k : ℕ} (hx : (2 : ℚ) ^ f * x = x + k) :
    Even (∑ i ∈ range f, (⌊(2 : ℚ) ^ i * x + 1 / 4⌋ - ⌊(2 : ℚ) ^ i * x + 3 / 4⌋)) := by
  have hB : ∑ i ∈ range f, B (2 * ((2 : ℚ) ^ i * x)) = ∑ i ∈ range f, B ((2 : ℚ) ^ i * x) := by
    have h1 := sum_range_succ (fun i => B ((2 : ℚ) ^ i * x)) f
    have h2 := sum_range_succ' (fun i => B ((2 : ℚ) ^ i * x)) f
    simp only [pow_succ, pow_zero, one_mul] at h1 h2
    have e : ∀ i, (2 : ℚ) ^ i * 2 * x = 2 * (2 ^ i * x) := fun i => by ring
    simp only [e] at h2
    rw [hx, B_add_natCast] at h1
    linarith
  refine ⟨∑ i ∈ range f, ((⌊(2 : ℚ) ^ i * x + 1 / 4⌋ - ⌊(2 : ℚ) ^ i * x⌋) - B ((2 : ℚ) ^ i * x)), ?_⟩
  have := fun i => floor_sub_eq_B ((2 : ℚ) ^ i * x)
  rw [← sum_add_distrib]
  have e2 : ∑ i ∈ range f, (⌊(2 : ℚ) ^ i * x + 1 / 4⌋ - ⌊(2 : ℚ) ^ i * x + 3 / 4⌋) =
      ∑ i ∈ range f, (2 * (⌊(2 : ℚ) ^ i * x + 1 / 4⌋ - ⌊(2 : ℚ) ^ i * x⌋) - B ((2 : ℚ) ^ i * x) -
        B (2 * ((2 : ℚ) ^ i * x))) :=
    sum_congr rfl fun i _ => by linarith [this i]
  rw [e2, sum_sub_distrib, sum_sub_distrib, hB, ← sum_sub_distrib, ← sum_sub_distrib]
  refine sum_congr rfl fun i _ => by ring

/-- **The parity identity of the Hasse–Davenport product formula.** For `nK = 2^f - 1` and `c < K`:
`∑_{j<n} R(c + jK) - R(nc) - ∑_{0<j<n} R(jK)` is even. -/
theorem even_hasseDavenport {f n K c : ℕ} (hnK : n * K + 1 = 2 ^ f) (hc : c < K) :
    Even (∑ j ∈ range n, R f (c + j * K) - R f (n * c) - ∑ j ∈ range (n - 1), R f ((j + 1) * K)) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · have hf : f = 0 := by
      rw [zero_mul, zero_add] at hnK
      exact (Nat.pow_eq_one.1 hnK.symm).resolve_left (by norm_num)
    subst hf; simp [R]
  have hodd : n % 2 = 1 := by
    rcases Nat.even_or_odd n with hm | h
    · exfalso
      obtain ⟨t, ht⟩ : Even (n * K) := Nat.even_mul.2 (Or.inl hm)
      rcases Nat.eq_zero_or_pos f with rfl | hf
      · rw [pow_zero] at hnK
        have : n * K = 0 := by omega
        rcases Nat.mul_eq_zero.1 this with h0 | h0 <;> omega
      · obtain ⟨u, hu⟩ : 2 ∣ 2 ^ f := dvd_pow_self 2 hf.ne'
        omega
    · exact Nat.odd_iff.1 h
  have hK : 0 < K := by omega
  have hN : ((2 : ℚ) ^ f - 1) = n * K := by
    have : ((n * K + 1 : ℕ) : ℚ) = ((2 ^ f : ℕ) : ℚ) := by rw [hnK]
    push_cast at this; linarith
  have hnq : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  have hKq : (K : ℚ) ≠ 0 := by exact_mod_cast hK.ne'
  have hcop : ∀ i, (2 ^ i).Coprime n := fun i =>
    Nat.Coprime.pow_left i ((Nat.coprime_two_left).2 (Nat.odd_iff.2 hodd))
  -- the per-rotation defect
  set z : ℕ → ℚ := fun i => (2 : ℚ) ^ i * c / (2 ^ f - 1)
  have hL : ∀ i, ∑ j ∈ range n, Φ ((2 : ℚ) ^ i * ((c + j * K : ℕ) : ℚ) / (2 ^ f - 1)) =
      ∑ j ∈ range n, Φ (z i + ((j * 2 ^ i : ℕ) : ℚ) / n) := fun i =>
    sum_congr rfl fun j _ => by
      congr 1; simp only [z]; rw [hN]; push_cast
      rw [div_add_div _ _ (mul_ne_zero hnq hKq) hnq,
        div_eq_div_iff (mul_ne_zero hnq hKq) (mul_ne_zero (mul_ne_zero hnq hKq) hnq)]
      ring
  have hR : ∀ i, ∑ j ∈ range (n - 1), Φ ((2 : ℚ) ^ i * (((j + 1) * K : ℕ) : ℚ) / (2 ^ f - 1)) =
      ∑ j ∈ range n, Φ (0 + ((j * 2 ^ i : ℕ) : ℚ) / n) := fun i => by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [sum_range_succ', Nat.add_sub_cancel]
    simp only [Nat.cast_zero, zero_mul, zero_div, add_zero, Φ_zero]
    refine sum_congr rfl fun j _ => ?_
    congr 1; rw [hN]; push_cast
    have h1 : (m : ℚ) + 1 ≠ 0 := by positivity
    rw [zero_add, div_eq_div_iff (mul_ne_zero h1 hKq) h1]
    ring
  have hM : ∀ i, Φ ((2 : ℚ) ^ i * ((n * c : ℕ) : ℚ) / (2 ^ f - 1)) = Φ (n * z i) := fun i => by
    congr 1; simp only [z]; push_cast; ring
  have hD : ∀ i, ((∑ j ∈ range n, Φ ((2 : ℚ) ^ i * ((c + j * K : ℕ) : ℚ) / (2 ^ f - 1)) -
      Φ ((2 : ℚ) ^ i * ((n * c : ℕ) : ℚ) / (2 ^ f - 1)) -
      ∑ j ∈ range (n - 1), Φ ((2 : ℚ) ^ i * (((j + 1) * K : ℕ) : ℚ) / (2 ^ f - 1)) : ℤ) : ℚ) =
      if n % 4 = 1 then 0 else ((⌊n * z i + 1 / 4⌋ - ⌊n * z i + 3 / 4⌋ : ℤ) : ℚ) := fun i => by
    rw [hL, hR, hM, Int.cast_sub, Int.cast_sub, Int.cast_sum, Int.cast_sum, sum_Φ hn (hcop i),
      sum_Φ hn (hcop i), mul_zero, zero_add, zero_add, ← defect_eq hodd]
  have hD' : ∀ i, (∑ j ∈ range n, Φ ((2 : ℚ) ^ i * ((c + j * K : ℕ) : ℚ) / (2 ^ f - 1)) -
      Φ ((2 : ℚ) ^ i * ((n * c : ℕ) : ℚ) / (2 ^ f - 1)) -
      ∑ j ∈ range (n - 1), Φ ((2 : ℚ) ^ i * (((j + 1) * K : ℕ) : ℚ) / (2 ^ f - 1)) : ℤ) =
      if n % 4 = 1 then 0 else (⌊n * z i + 1 / 4⌋ - ⌊n * z i + 3 / 4⌋ : ℤ) := fun i => by
    have := hD i
    split_ifs at this ⊢ <;> exact_mod_cast this
  have hsum : ∑ j ∈ range n, R f (c + j * K) - R f (n * c) - ∑ j ∈ range (n - 1), R f ((j + 1) * K)
      = ∑ i ∈ range f, (if n % 4 = 1 then 0 else (⌊n * z i + 1 / 4⌋ - ⌊n * z i + 3 / 4⌋ : ℤ)) := by
    simp only [R]
    rw [sum_comm (s := range n), sum_comm (s := range (n - 1)), ← sum_sub_distrib,
      ← sum_sub_distrib]
    exact sum_congr rfl fun i _ => hD' i
  rw [hsum]
  split_ifs
  · simp
  · have hz : ∀ i, (n : ℚ) * z i = (2 : ℚ) ^ i * ((n * c : ℕ) : ℚ) / (2 ^ f - 1) := fun i => by
      simp only [z]; push_cast; ring
    simp only [hz, mul_div_assoc]
    refine even_sum_floor_sub (k := n * c) ?_
    have : (2 : ℚ) ^ f = (2 ^ f - 1) + 1 := by ring
    rw [this, hN]; push_cast
    rw [add_sub_cancel_right, add_mul, one_mul, mul_div_assoc',
      mul_div_cancel_left₀ _ (mul_ne_zero hnq hKq)]
    ring

/-! ### The recursion in the last binary digit -/

theorem R_zero (f : ℕ) : R f 0 = 0 := by
  simp [R, Φ_zero]

/-- `R` is invariant under doubling. -/
theorem R_double (f k : ℕ) : R f (2 * k) = R f k := by
  rcases Nat.eq_zero_or_pos f with rfl | hf
  · simp [R]
  have hN : (2 : ℚ) ^ f - 1 ≠ 0 := by
    have : (2 : ℚ) ≤ 2 ^ f := by
      calc (2 : ℚ) = 2 ^ 1 := (pow_one 2).symm
        _ ≤ 2 ^ f := pow_le_pow_right₀ (by norm_num) hf
    linarith
  have h1 := sum_range_succ (fun i => Φ ((2 : ℚ) ^ i * k / (2 ^ f - 1))) f
  have h2 := sum_range_succ' (fun i => Φ ((2 : ℚ) ^ i * k / (2 ^ f - 1))) f
  have e : (2 : ℚ) ^ f * k / (2 ^ f - 1) = k / (2 ^ f - 1) + ((k : ℤ) : ℚ) := by
    push_cast
    rw [div_add' _ _ _ hN, div_left_inj' hN]
    ring
  (try simp only at h1 h2)
  rw [e, Φ_add_int] at h1
  simp only [pow_zero, one_mul] at h2
  rw [R, R]
  have e2 : ∀ i, (2 : ℚ) ^ i * ((2 * k : ℕ) : ℚ) / (2 ^ f - 1) = 2 ^ (i + 1) * k / (2 ^ f - 1) :=
    fun i => by push_cast; ring
  simp only [e2]
  linarith

/-- The indicator of `[2^{f-2}, 2^{f-1})`. -/
def ind (f r : ℕ) : ℤ := (if 2 ^ (f - 2) ≤ r then 1 else 0) - (if 2 ^ (f - 1) ≤ r then 1 else 0)

theorem Φ_of_mem {t : ℚ} (h0 : 0 ≤ t) (h1 : t < 1) :
    Φ t = (if 1 / 4 ≤ t then 1 else 0) - (if 1 / 2 ≤ t then 1 else 0) := by
  rw [Φ]
  have a : ⌊t + 3 / 4⌋ = if 1 / 4 ≤ t then 1 else 0 := by
    split_ifs with h
    · exact Int.floor_eq_iff.2 ⟨by push_cast; linarith, by push_cast; linarith⟩
    · exact Int.floor_eq_iff.2 ⟨by push_cast; linarith, by push_cast; linarith⟩
  have b : ⌊t + 1 / 2⌋ = if 1 / 2 ≤ t then 1 else 0 := by
    split_ifs with h
    · exact Int.floor_eq_iff.2 ⟨by push_cast; linarith, by push_cast; linarith⟩
    · exact Int.floor_eq_iff.2 ⟨by push_cast; linarith, by push_cast; linarith⟩
  rw [a, b]

/-- `Φ(r/N) = ind r` for `r < N = 2^f - 1`, `f ≥ 2`. -/
theorem Φ_div {f r : ℕ} (hf : 2 ≤ f) (hr : r < 2 ^ f - 1) :
    Φ ((r : ℚ) / (2 ^ f - 1)) = ind f r := by
  obtain ⟨e, rfl⟩ : ∃ e, f = e + 2 := ⟨f - 2, by omega⟩
  have hP : 2 ^ (e + 2) = 4 * 2 ^ e := by rw [pow_add]; ring
  have hP1 : 2 ^ (e + 2 - 1) = 2 * 2 ^ e := by rw [show e + 2 - 1 = e + 1 by omega, pow_succ]; ring
  have hPpos : 0 < 2 ^ e := Nat.pow_pos (by norm_num)
  have hNq : ((2 : ℚ) ^ (e + 2) - 1) = ((4 * 2 ^ e - 1 : ℕ) : ℚ) := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  have hNpos : (0 : ℚ) < ((4 * 2 ^ e - 1 : ℕ) : ℚ) := by exact_mod_cast (show 0 < 4 * 2 ^ e - 1 by omega)
  rw [hNq, Φ_of_mem (div_nonneg (Nat.cast_nonneg _) hNpos.le)
    ((div_lt_one hNpos).2 (by exact_mod_cast (show r < 4 * 2 ^ e - 1 by omega))), ind,
    show e + 2 - 2 = e by omega, hP1]
  have c1 : (1 / 4 : ℚ) ≤ r / ((4 * 2 ^ e - 1 : ℕ) : ℚ) ↔ 2 ^ e ≤ r := by
    rw [le_div_iff₀ hNpos]
    constructor
    · intro h
      have : ((4 * 2 ^ e - 1 : ℕ) : ℚ) ≤ 4 * r := by linarith
      have : 4 * 2 ^ e - 1 ≤ 4 * r := by exact_mod_cast this
      omega
    · intro h
      have : 4 * 2 ^ e - 1 ≤ 4 * r := by omega
      have : ((4 * 2 ^ e - 1 : ℕ) : ℚ) ≤ ((4 * r : ℕ) : ℚ) := by exact_mod_cast this
      push_cast at this; linarith
  have c2 : (1 / 2 : ℚ) ≤ r / ((4 * 2 ^ e - 1 : ℕ) : ℚ) ↔ 2 * 2 ^ e ≤ r := by
    rw [le_div_iff₀ hNpos]
    constructor
    · intro h
      have : ((4 * 2 ^ e - 1 : ℕ) : ℚ) ≤ 2 * r := by linarith
      have : 4 * 2 ^ e - 1 ≤ 2 * r := by exact_mod_cast this
      omega
    · intro h
      have : 4 * 2 ^ e - 1 ≤ 2 * r := by omega
      have : ((4 * 2 ^ e - 1 : ℕ) : ℚ) ≤ ((2 * r : ℕ) : ℚ) := by exact_mod_cast this
      push_cast at this; linarith
  simp only [c1, c2]

/-- Multiplication by `2^i` modulo `2^f - 1` rotates the binary digits. -/
theorem pow_mul_mod {f i a : ℕ} (hi : i ≤ f) (ha : a < 2 ^ f - 1) :
    (2 ^ i * a) % (2 ^ f - 1) = a % 2 ^ (f - i) * 2 ^ i + a / 2 ^ (f - i) := by
  set L := 2 ^ (f - i)
  set H := 2 ^ i
  have hLH : L * H = 2 ^ f := by rw [← pow_add, Nat.sub_add_cancel hi]
  have hL : 0 < L := Nat.pow_pos (by norm_num)
  have hH : 0 < H := Nat.pow_pos (by norm_num)
  have hx := Nat.mod_lt a hL
  have hy : a / L < H := Nat.div_lt_of_lt_mul (by rw [hLH]; omega)
  have hdm := Nat.div_add_mod a L
  have key : a % L * H + a / L < 2 ^ f - 1 := by
    rw [← hLH]
    rcases Nat.lt_or_ge (a % L + 1) L with h | h
    · have : (a % L + 1) * H ≤ (L - 1) * H := Nat.mul_le_mul_right H (by omega)
      have e : (L - 1) * H = L * H - H := by rw [Nat.sub_mul, one_mul]
      have e2 : (a % L + 1) * H = a % L * H + H := by ring
      omega
    · have hxe : a % L = L - 1 := by omega
      have : (a / L + 1) * L < H * L := by
        rw [mul_comm H L, hLH]
        have : (a / L + 1) * L = L * (a / L) + a % L + 1 := by rw [hxe]; ring_nf; omega
        omega
      have hy2 : a / L + 1 < H := lt_of_mul_lt_mul_right this (Nat.zero_le L)
      rw [hxe]
      have e : (L - 1) * H = L * H - H := by rw [Nat.sub_mul, one_mul]
      have : H ≤ L * H := Nat.le_mul_of_pos_left H hL
      omega
  have h2 : 2 ^ i * a = (a / L) * (2 ^ f - 1) + (a % L * H + a / L) := by
    have : 2 ^ f - 1 + 1 = L * H := by rw [hLH]; have := Nat.one_le_two_pow (n := f); omega
    calc 2 ^ i * a = H * (L * (a / L) + a % L) := by rw [hdm]
      _ = (a / L) * (L * H) + a % L * H := by ring
      _ = (a / L) * (2 ^ f - 1 + 1) + a % L * H := by rw [this]
      _ = _ := by ring
  rw [h2, mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt key]

/-- `R f a` as a sum of indicators of the rotations of `a`. -/
theorem R_eq_sum_ind {f a : ℕ} (hf : 2 ≤ f) (ha : a < 2 ^ f - 1) :
    R f a = ∑ i ∈ range f, ind f (a % 2 ^ (f - i) * 2 ^ i + a / 2 ^ (f - i)) := by
  refine sum_congr rfl fun i hi => ?_
  have hi' : i ≤ f := (mem_range.1 hi).le
  have hN : ((2 ^ f - 1 : ℕ) : ℚ) = (2 : ℚ) ^ f - 1 := by
    rw [Nat.cast_sub Nat.one_le_two_pow]; push_cast; ring
  have hNpos : 0 < 2 ^ f - 1 := by
    have : 4 ≤ 2 ^ f := by
      calc 4 = 2 ^ 2 := by norm_num
        _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf
    omega
  have hNq : ((2 ^ f - 1 : ℕ) : ℚ) ≠ 0 := by exact_mod_cast hNpos.ne'
  have hdm := Nat.div_add_mod (2 ^ i * a) (2 ^ f - 1)
  have e : (2 : ℚ) ^ i * a / (2 ^ f - 1) =
      (((2 ^ i * a) % (2 ^ f - 1) : ℕ) : ℚ) / (2 ^ f - 1) + (((2 ^ i * a) / (2 ^ f - 1) : ℕ) : ℤ) := by
    have hq : ((2 : ℚ) ^ i * a) = ((2 ^ i * a : ℕ) : ℚ) := by push_cast; ring
    rw [hq, ← hN]
    conv_lhs => rw [← hdm]
    rw [Int.cast_natCast, Nat.cast_add, Nat.cast_mul]
    rw [div_add' _ _ _ hNq, div_left_inj' hNq]
    ring
  rw [e, Φ_add_int, Φ_div hf (Nat.mod_lt _ hNpos), pow_mul_mod hi' ha]

theorem le_mul_add_iff {t x y H : ℕ} (hy : y < H) : t * H ≤ x * H + y ↔ t ≤ x := by
  constructor
  · intro h
    by_contra hc
    have : (x + 1) * H ≤ t * H := Nat.mul_le_mul_right H (by omega)
    have e : (x + 1) * H = x * H + H := by ring
    omega
  · intro h
    have := Nat.mul_le_mul_right H h
    omega

/-- Adding `1` to an even `b` does not move `b % L * H + b / L` across an even multiple of `H`. -/
theorem rot_step {b L H V : ℕ} (hb : b % 2 = 0) (hL : L % 2 = 0) (hL0 : 0 < L)
    (hy : b / L < H) (hV : ∃ T, T % 2 = 0 ∧ V = T * H) :
    (V ≤ (b + 1) % L * H + (b + 1) / L ↔ V ≤ b % L * H + b / L) := by
  obtain ⟨T, hT, rfl⟩ := hV
  have hbL : b % L % 2 = 0 := by
    rw [Nat.mod_mod_of_dvd b (Nat.dvd_of_mod_eq_zero hL)]; exact hb
  have hxL := Nat.mod_lt b hL0
  have hdm := Nat.div_add_mod b L
  have hmod : (b + 1) % L = b % L + 1 := by
    rw [← Nat.mod_add_mod, Nat.mod_eq_of_lt (by omega)]
  have hdiv : (b + 1) / L = b / L := by
    rw [show b + 1 = (b % L + 1) + L * (b / L) by omega, Nat.add_mul_div_left _ _ hL0,
      Nat.div_eq_of_lt (by omega), zero_add]
  rw [hmod, hdiv, le_mul_add_iff hy, le_mul_add_iff hy]
  omega

/-- **Adding a last binary digit.** For `b` even and `b + 1 < 2^f - 1`:
`R(b+1) = R(b) + 1 - b₁ - b_{f-1}`, with `b₁`, `b_{f-1}` the binary digits of `b` next to the
new one. -/
theorem R_succ {f b : ℕ} (hf : 2 ≤ f) (hb : b % 2 = 0) (hb1 : b + 1 < 2 ^ f - 1) :
    R f (b + 1) = R f b + 1 - ((b / 2 % 2 : ℕ) : ℤ) - (if 2 ^ (f - 1) ≤ b then 1 else 0) := by
  rw [R_eq_sum_ind hf hb1, R_eq_sum_ind hf (by omega)]
  obtain ⟨e, rfl⟩ : ∃ e, f = e + 2 := ⟨f - 2, by omega⟩
  have hP : 2 ^ (e + 2) = 4 * 2 ^ e := by rw [pow_add]; ring
  have hP1 : 2 ^ (e + 2 - 1) = 2 * 2 ^ e := by rw [show e + 2 - 1 = e + 1 by omega, pow_succ]; ring
  have hPpos : 0 < 2 ^ e := Nat.pow_pos (by norm_num)
  have hind : ∀ r, ind (e + 2) r =
      (if 2 ^ e ≤ r then 1 else 0) - (if 2 * 2 ^ e ≤ r then 1 else 0) := fun r => by
    rw [ind, show e + 2 - 2 = e by omega, hP1]
  rw [hP1]
  rw [hP] at hb1
  -- the low rotations do not change
  have hlow : ∀ i ∈ range e,
      ind (e + 2) ((b + 1) % 2 ^ (e + 2 - i) * 2 ^ i + (b + 1) / 2 ^ (e + 2 - i)) =
        ind (e + 2) (b % 2 ^ (e + 2 - i) * 2 ^ i + b / 2 ^ (e + 2 - i)) := fun i hi => by
    have hi' := mem_range.1 hi
    have hLH : 2 ^ (e + 2 - i) * 2 ^ i = 4 * 2 ^ e := by rw [← hP, ← pow_add]; congr 1; omega
    have hL : 2 ^ (e + 2 - i) % 2 = 0 :=
      Nat.mod_eq_zero_of_dvd (dvd_pow_self 2 (by omega))
    have hy : b / 2 ^ (e + 2 - i) < 2 ^ i := Nat.div_lt_of_lt_mul (by rw [hLH]; omega)
    have hT1 : ∃ T, T % 2 = 0 ∧ 2 ^ e = T * 2 ^ i := ⟨2 ^ (e - i), Nat.mod_eq_zero_of_dvd
      (dvd_pow_self 2 (by omega)), by rw [← pow_add]; congr 1; omega⟩
    have hT2 : ∃ T, T % 2 = 0 ∧ 2 * 2 ^ e = T * 2 ^ i := ⟨2 * 2 ^ (e - i), by omega, by
      rw [mul_assoc, ← pow_add]; congr 2; omega⟩
    rw [hind, hind]
    simp only [rot_step hb hL (Nat.pow_pos (by norm_num)) hy hT1,
      rot_step hb hL (Nat.pow_pos (by norm_num)) hy hT2]
  rw [sum_range_succ, sum_range_succ, sum_range_succ, sum_range_succ, sum_congr rfl hlow]
  -- the rotations `i = e` and `i = e + 1`
  have h4 : 2 ^ (e + 2 - e) = 4 := by rw [show e + 2 - e = 2 by omega]; norm_num
  have h2 : 2 ^ (e + 2 - (e + 1)) = 2 := by rw [show e + 2 - (e + 1) = 1 by omega]; norm_num
  have hy4 : b / 4 < 2 ^ e := by omega
  have hb4 : b % 4 = 2 * (b / 2 % 2) := by omega
  have hA : ind (e + 2) ((b + 1) % 4 * 2 ^ e + (b + 1) / 4) = 1 - ((b / 2 % 2 : ℕ) : ℤ) := by
    rw [hind, show (b + 1) % 4 = b % 4 + 1 by omega, show (b + 1) / 4 = b / 4 by omega, hb4]
    rcases Nat.mod_two_eq_zero_or_one (b / 2) with h | h <;> rw [h] <;> push_cast <;>
      split_ifs <;> omega
  have hB : ind (e + 2) (b % 4 * 2 ^ e + b / 4) = 0 := by
    rw [hind, hb4]
    rcases Nat.mod_two_eq_zero_or_one (b / 2) with h | h <;> rw [h] <;> split_ifs <;> omega
  have hC : ind (e + 2) ((b + 1) % 2 * 2 ^ (e + 1) + (b + 1) / 2) = 0 := by
    rw [hind, show (b + 1) % 2 = 1 by omega, show (b + 1) / 2 = b / 2 by omega, pow_succ]
    split_ifs <;> omega
  have hD : ind (e + 2) (b % 2 * 2 ^ (e + 1) + b / 2) = if 2 * 2 ^ e ≤ b then 1 else 0 := by
    rw [hind, hb, pow_succ]
    split_ifs <;> omega
  rw [h4, h2, hA, hB, hC, hD]
  ring

end HasseDavenportSign
