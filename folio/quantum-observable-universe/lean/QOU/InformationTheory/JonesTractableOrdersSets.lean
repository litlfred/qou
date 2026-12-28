import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.IntervalCases

/-!
# The orders of the eight easy points of the Jones polynomial

Content block `prop:jvw-tractable-orders`. Jaeger, Vertigan and Welsh [jaeger1990, section 6] name the eight values `±1, ±i, ±ω, ±ω²`,
`ω = e^{2πi/3}`. They are the numbers `t` with `t ^ 4 = 1` or `t ^ 6 = 1`. This holds in every integral domain with a primitive root of
unity of order `12`. The orders of `t`, and of the square roots of `t`, follow from divisibility.

Ref: [jaeger1990] https://doi.org/10.1017/S0305004100068936
-/

set_option autoImplicit false

namespace QOU.Information.JonesTractable

variable {K : Type*} [CommRing K]

/-- `1, -1, i, -i, j, j², -j, -j²` with `i = ζ ^ 3`, `j = ζ ^ 4` for a twelfth root of unity `ζ`. -/
def eightPoints (ζ : K) : Set K := {1, -1, ζ ^ 3, -ζ ^ 3, ζ ^ 4, ζ ^ 8, -ζ ^ 4, -ζ ^ 8}

theorem basic [IsDomain K] {ζ : K} (h : IsPrimitiveRoot ζ 12) : ζ ^ 6 = -1 ∧ ζ ^ 8 + ζ ^ 4 + 1 = 0 := by
  have h12 := h.pow_eq_one
  have h6 : ζ ^ 6 ≠ 1 := h.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num)
  have h4 : ζ ^ 4 ≠ 1 := h.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num)
  constructor
  · have : (ζ ^ 6 - 1) * (ζ ^ 6 + 1) = 0 := by linear_combination h12
    exact eq_neg_of_add_eq_zero_left ((mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 h6))
  · have : (ζ ^ 4 - 1) * (ζ ^ 8 + ζ ^ 4 + 1) = 0 := by linear_combination h12
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 h4)

theorem mem_iff [IsDomain K] {ζ : K} (h : IsPrimitiveRoot ζ 12) (t : K) :
    t ∈ eightPoints ζ ↔ t ^ 4 = 1 ∨ t ^ 6 = 1 := by
  obtain ⟨h6, h8⟩ := basic h
  have h12 := h.pow_eq_one
  simp only [eightPoints, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    · left; ring
    · left; ring
    · left; linear_combination h12
    · left; linear_combination h12
    · right; linear_combination (ζ ^ 12 + 1) * h12
    · right; linear_combination (ζ ^ 36 + ζ ^ 24 + ζ ^ 12 + 1) * h12
    · right; linear_combination (ζ ^ 12 + 1) * h12
    · right; linear_combination (ζ ^ 36 + ζ ^ 24 + ζ ^ 12 + 1) * h12
  · rintro (e | e)
    · have : (t - 1) * ((t + 1) * ((t - ζ ^ 3) * (t + ζ ^ 3))) = 0 := by linear_combination e - (t ^ 2 - 1) * h6
      rcases mul_eq_zero.1 this with h | h
      · exact .inl (sub_eq_zero.1 h)
      rcases mul_eq_zero.1 h with h | h
      · exact .inr (.inl (eq_neg_of_add_eq_zero_left h))
      rcases mul_eq_zero.1 h with h | h
      · exact .inr (.inr (.inl (sub_eq_zero.1 h)))
      · exact .inr (.inr (.inr (.inl (eq_neg_of_add_eq_zero_left h))))
    · have c1 : (t - ζ ^ 4) * (t - ζ ^ 8) = t ^ 2 + t + 1 := by linear_combination -t * h8 + h12
      have c2 : (t + ζ ^ 4) * (t + ζ ^ 8) = t ^ 2 - t + 1 := by linear_combination t * h8 + h12
      have : (t - 1) * ((t + 1) * (((t - ζ ^ 4) * (t - ζ ^ 8)) * ((t + ζ ^ 4) * (t + ζ ^ 8)))) = 0 := by
        rw [c1, c2]; linear_combination e
      rcases mul_eq_zero.1 this with h | h
      · exact .inl (sub_eq_zero.1 h)
      rcases mul_eq_zero.1 h with h | h
      · exact .inr (.inl (eq_neg_of_add_eq_zero_left h))
      rcases mul_eq_zero.1 h with h | h <;> rcases mul_eq_zero.1 h with h | h
      · exact .inr (.inr (.inr (.inr (.inl (sub_eq_zero.1 h)))))
      · exact .inr (.inr (.inr (.inr (.inr (.inl (sub_eq_zero.1 h))))))
      · exact .inr (.inr (.inr (.inr (.inr (.inr (.inl (eq_neg_of_add_eq_zero_left h)))))))
      · exact .inr (.inr (.inr (.inr (.inr (.inr (.inr (eq_neg_of_add_eq_zero_left h)))))))

theorem order_iff [IsDomain K] {ζ t : K} (h : IsPrimitiveRoot ζ 12) {n : ℕ} (ht : IsPrimitiveRoot t n) :
    t ∈ eightPoints ζ ↔ n ∈ ({1, 2, 3, 4, 6} : Set ℕ) := by
  rw [mem_iff h, ht.pow_eq_one_iff_dvd, ht.pow_eq_one_iff_dvd]
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro (d | d)
    · have := Nat.le_of_dvd (by norm_num) d; interval_cases n <;> revert d <;> decide
    · have := Nat.le_of_dvd (by norm_num) d; interval_cases n <;> revert d <;> decide
  · rintro (rfl | rfl | rfl | rfl | rfl) <;> decide

theorem sq_order_iff [IsDomain K] {ζ t : K} (h : IsPrimitiveRoot ζ 12) {n : ℕ} (ht : IsPrimitiveRoot t n) :
    t ^ 2 ∈ eightPoints ζ ↔ n ∈ ({1, 2, 3, 4, 6, 8, 12} : Set ℕ) := by
  rw [mem_iff h, ← pow_mul, ← pow_mul, ht.pow_eq_one_iff_dvd, ht.pow_eq_one_iff_dvd]
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro (d | d)
    · have := Nat.le_of_dvd (by norm_num) d; interval_cases n <;> revert d <;> decide
    · have := Nat.le_of_dvd (by norm_num) d; interval_cases n <;> revert d <;> decide
  · rintro (rfl | rfl | rfl | rfl | rfl | rfl | rfl) <;> decide

/-- **`prop:jvw-tractable-orders`, every item**, in an integral domain with a primitive root of unity `ξ` of order `24`, for
instance the complex numbers. Put `ζ = ξ ^ 2`, `i = ζ ^ 3` and `ω = ζ ^ 4`.
1. `i ^ 2 = -1`, `ω ^ 2 + ω + 1 = 0`, and `1, -1, i, -i, ω, ω⁻¹, -ω, -ω⁻¹` have the orders `1, 2, 4, 4, 3, 3, 6, 6`.
2. The eight points are the numbers `t` with `t ^ 4 = 1` or `t ^ 6 = 1`.
3. The orders of the eight points form the set `{1, 2, 3, 4, 6}`. It contains `4`, so it is not the set of divisors of `6`.
4. The orders of the elements `q` for which `q ^ 2` is one of the eight points form the set `{1, 2, 3, 4, 6, 8, 12}`. The same set
   belongs to `q⁻²`. It is not the set of divisors of `6` either. -/
theorem jvw_tractable_orders_every_item [IsDomain K] {ξ : K} (hξ : IsPrimitiveRoot ξ 24) :
    (((ξ ^ 2) ^ 3) ^ 2 = -1 ∧ ((ξ ^ 2) ^ 4) ^ 2 + (ξ ^ 2) ^ 4 + 1 = 0 ∧ (ξ ^ 2) ^ 4 * (ξ ^ 2) ^ 8 = 1 ∧
      IsPrimitiveRoot (1 : K) 1 ∧ IsPrimitiveRoot (-1 : K) 2 ∧ IsPrimitiveRoot ((ξ ^ 2) ^ 3) 4 ∧
      IsPrimitiveRoot (-(ξ ^ 2) ^ 3) 4 ∧ IsPrimitiveRoot ((ξ ^ 2) ^ 4) 3 ∧ IsPrimitiveRoot ((ξ ^ 2) ^ 8) 3 ∧
      IsPrimitiveRoot (-(ξ ^ 2) ^ 4) 6 ∧ IsPrimitiveRoot (-(ξ ^ 2) ^ 8) 6) ∧
    (∀ t : K, t ∈ eightPoints (ξ ^ 2) ↔ t ^ 4 = 1 ∨ t ^ 6 = 1) ∧
    ({n : ℕ | ∃ t ∈ eightPoints (ξ ^ 2), IsPrimitiveRoot t n} = {1, 2, 3, 4, 6} ∧
      ({1, 2, 3, 4, 6} : Set ℕ) ≠ {n | n ∣ 6}) ∧
    {n : ℕ | ∃ q : K, q ^ 2 ∈ eightPoints (ξ ^ 2) ∧ IsPrimitiveRoot q n} = {1, 2, 3, 4, 6, 8, 12} ∧
    {n : ℕ | ∃ q r : K, q * r = 1 ∧ r ^ 2 ∈ eightPoints (ξ ^ 2) ∧ IsPrimitiveRoot q n} = {1, 2, 3, 4, 6, 8, 12} ∧
    ({1, 2, 3, 4, 6, 8, 12} : Set ℕ) ≠ {n | n ∣ 6} := by
  have hζ : IsPrimitiveRoot (ξ ^ 2) 12 := hξ.pow (by norm_num) (by norm_num)
  have h24 := hξ.pow_eq_one
  have h12 : ξ ^ 12 = -1 := by
    have h : (ξ ^ 12 - 1) * (ξ ^ 12 + 1) = 0 := by linear_combination h24
    rcases mul_eq_zero.mp h with h | h
    · exact absurd (sub_eq_zero.mp h) (hξ.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num))
    · exact eq_neg_of_add_eq_zero_left h
  have h8 : ξ ^ 16 + ξ ^ 8 + 1 = 0 := by
    have h : (ξ ^ 8 - 1) * (ξ ^ 16 + ξ ^ 8 + 1) = 0 := by linear_combination h24
    exact (mul_eq_zero.mp h).resolve_left
      (sub_ne_zero.2 (hξ.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num)))
  have ho : ∀ k n : ℕ, 24 = k * n → IsPrimitiveRoot (ξ ^ k) n := fun k n h => hξ.pow (by norm_num) h
  have p2 : IsPrimitiveRoot (-1 : K) 2 := h12 ▸ ho 12 2 rfl
  have pn4 : IsPrimitiveRoot (-(ξ ^ 2) ^ 3) 4 := by
    have h : -(ξ ^ 2) ^ 3 = (ξ ^ 6) ^ 3 := by linear_combination -ξ ^ 6 * h12
    rw [h]; exact (ho 6 4 rfl).pow_of_coprime 3 (by decide)
  have p3' : IsPrimitiveRoot ((ξ ^ 2) ^ 8) 3 := by
    have h : (ξ ^ 2) ^ 8 = (ξ ^ 8) ^ 2 := by ring
    rw [h]; exact (ho 8 3 rfl).pow_of_coprime 2 (by decide)
  have p6 : IsPrimitiveRoot (-(ξ ^ 2) ^ 4) 6 := by
    have h : -(ξ ^ 2) ^ 4 = (ξ ^ 4) ^ 5 := by linear_combination -ξ ^ 8 * h12
    rw [h]; exact (ho 4 6 rfl).pow_of_coprime 5 (by decide)
  have p6' : IsPrimitiveRoot (-(ξ ^ 2) ^ 8) 6 := by
    have h : -(ξ ^ 2) ^ 8 = ξ ^ 4 := by linear_combination -ξ ^ 4 * h12
    rw [h]; exact ho 4 6 rfl
  have e1 : ({1, 2, 3, 4, 6} : Set ℕ) ≠ {n | n ∣ 6} := fun h => by
    have : (4 : ℕ) ∈ {n | n ∣ 6} := h ▸ (by simp)
    exact absurd this (by decide)
  have e2 : ({1, 2, 3, 4, 6, 8, 12} : Set ℕ) ≠ {n | n ∣ 6} := fun h => by
    have : (4 : ℕ) ∈ {n | n ∣ 6} := h ▸ (by simp)
    exact absurd this (by decide)
  have ex : ∀ n : ℕ, n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 6 ∨ n = 8 ∨ n = 12 → ∃ q : K, IsPrimitiveRoot q n := by
    rintro n (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [⟨_, ho 24 1 rfl⟩, ⟨_, ho 12 2 rfl⟩, ⟨_, ho 8 3 rfl⟩, ⟨_, ho 6 4 rfl⟩, ⟨_, ho 4 6 rfl⟩, ⟨_, ho 3 8 rfl⟩,
      ⟨_, ho 2 12 rfl⟩]
  refine ⟨⟨by linear_combination h12, by linear_combination h8, by linear_combination h24, IsPrimitiveRoot.one, p2,
      by rw [← pow_mul]; exact ho 6 4 rfl, pn4, by rw [← pow_mul]; exact ho 8 3 rfl, p3', p6, p6'⟩,
    mem_iff hζ, ⟨?_, e1⟩, ?_, ?_, e2⟩
  · ext n
    simp only [Set.mem_setOf_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨t, ht, hn⟩; exact (order_iff hζ hn).1 ht
    · intro hn
      obtain ⟨t, ht⟩ := ex n (by omega)
      exact ⟨t, (order_iff hζ ht).2 hn, ht⟩
  · ext n
    simp only [Set.mem_setOf_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨t, ht, hn⟩; exact (sq_order_iff hζ hn).1 ht
    · intro hn
      obtain ⟨t, ht⟩ := ex n hn
      exact ⟨t, (sq_order_iff hζ ht).2 hn, ht⟩
  · have hinv : ∀ {q r : K} {n : ℕ}, q * r = 1 → IsPrimitiveRoot q n → IsPrimitiveRoot r n := by
      intro q r n h hq
      have hr : ∀ l, r ^ l = 1 ↔ q ^ l = 1 := fun l => by
        have : q ^ l * r ^ l = 1 := by rw [← mul_pow, h, one_pow]
        constructor <;> intro h' <;> rw [h'] at this <;> simpa using this
      exact ⟨(hr n).2 hq.pow_eq_one, fun l hl => hq.dvd_of_pow_eq_one l ((hr l).1 hl)⟩
    ext n
    simp only [Set.mem_setOf_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨q, r, h, ht, hn⟩; exact (sq_order_iff hζ (hinv h hn)).1 ht
    · intro hn
      obtain ⟨t, ht⟩ := ex n hn
      have hpos : 0 < n := by omega
      have h1 : t * t ^ (n - 1) = 1 := by rw [← pow_succ', Nat.sub_add_cancel hpos, ht.pow_eq_one]
      exact ⟨t ^ (n - 1), t, by rw [mul_comm]; exact h1, (sq_order_iff hζ ht).2 hn, hinv h1 ht⟩

end QOU.Information.JonesTractable
