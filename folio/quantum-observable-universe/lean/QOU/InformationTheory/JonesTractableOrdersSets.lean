import QOU.InformationTheory.JonesTractableOrders

/-!
# The orders of the six easy points of the Jones polynomial, at `t = q` and at `t = q ^ 2`

Content block `prop:jvw-tractable-orders`. The six points are the numbers `t` with `t ^ 4 = 1` or `t ^ 3 = 1`. This holds in every
integral domain with a primitive twelfth root of unity `ζ`, where `i = ζ ^ 3` and `ω = ζ ^ 4`. The sets of orders are computed
in every integral domain with a primitive root of unity of order `24`.
-/

set_option autoImplicit false

namespace QOU.Information.JonesTractable

variable {K : Type*} [CommRing K]

/-- The six points `1, -1, i, -i, ω, ω⁻¹` for a twelfth root of unity `ζ`, with `i = ζ ^ 3`, `ω = ζ ^ 4` and `ω⁻¹ = ζ ^ 8`. -/
def sixPoints (ζ : K) : Set K := {1, -1, ζ ^ 3, -ζ ^ 3, ζ ^ 4, ζ ^ 8}

theorem mem_sixPoints [IsDomain K] {ζ : K} (hζ : IsPrimitiveRoot ζ 12) (t : K) :
    t ∈ sixPoints ζ ↔ t ^ 4 = 1 ∨ t ^ 3 = 1 := by
  have h6 : ζ ^ 6 = -1 := by
    have h : (ζ ^ 6 - 1) * (ζ ^ 6 + 1) = 0 := by linear_combination hζ.pow_eq_one
    rcases mul_eq_zero.mp h with h | h
    · exact absurd (sub_eq_zero.mp h) (hζ.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num))
    · exact eq_neg_of_add_eq_zero_left h
  have h4 : ζ ^ 8 + ζ ^ 4 + 1 = 0 := by
    have h : (ζ ^ 4 - 1) * (ζ ^ 8 + ζ ^ 4 + 1) = 0 := by linear_combination hζ.pow_eq_one
    exact (mul_eq_zero.mp h).resolve_left
      (sub_ne_zero.2 (hζ.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num)))
  simp only [sixPoints, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro (rfl | rfl | rfl | rfl | rfl | rfl)
    · left; ring
    · left; ring
    · left; linear_combination hζ.pow_eq_one
    · left; linear_combination hζ.pow_eq_one
    · right; linear_combination hζ.pow_eq_one
    · right; linear_combination (ζ ^ 12 + 1) * hζ.pow_eq_one
  · rintro (h | h)
    · have h' : (t - 1) * ((t + 1) * ((t - ζ ^ 3) * (t + ζ ^ 3))) = 0 := by linear_combination h + (1 - t ^ 2) * h6
      rcases mul_eq_zero.mp h' with h | h
      · left; exact sub_eq_zero.mp h
      rcases mul_eq_zero.mp h with h | h
      · right; left; exact eq_neg_of_add_eq_zero_left h
      rcases mul_eq_zero.mp h with h | h
      · right; right; left; exact sub_eq_zero.mp h
      · right; right; right; left; exact eq_neg_of_add_eq_zero_left h
    · have h' : (t - 1) * ((t - ζ ^ 4) * (t - ζ ^ 8)) = 0 := by
        linear_combination h + (-(t ^ 2) + t) * h4 + (t - 1) * hζ.pow_eq_one
      rcases mul_eq_zero.mp h' with h | h
      · left; exact sub_eq_zero.mp h
      rcases mul_eq_zero.mp h with h | h
      · right; right; right; right; left; exact sub_eq_zero.mp h
      · right; right; right; right; right; exact sub_eq_zero.mp h

/-- An element of order `n` is one of the six points exactly when `n` is `1, 2, 3` or `4`. -/
theorem order_iff [IsDomain K] {ζ t : K} (hζ : IsPrimitiveRoot ζ 12) {n : ℕ} (ht : IsPrimitiveRoot t n) :
    t ∈ sixPoints ζ ↔ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by
  rw [mem_sixPoints hζ, ht.pow_eq_one_iff_dvd, ht.pow_eq_one_iff_dvd]
  constructor
  · rintro (h | h)
    · have := Nat.le_of_dvd (by norm_num) h; interval_cases n <;> simp_all
    · have := Nat.le_of_dvd (by norm_num) h; interval_cases n <;> simp_all
  · rintro (rfl | rfl | rfl | rfl) <;> decide

/-- The square of an element of order `n` is one of the six points exactly when `n` is `1, 2, 3, 4, 6` or `8`. -/
theorem sq_order_iff [IsDomain K] {ζ t : K} (hζ : IsPrimitiveRoot ζ 12) {n : ℕ} (ht : IsPrimitiveRoot t n) :
    t ^ 2 ∈ sixPoints ζ ↔ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 6 ∨ n = 8 := by
  rw [mem_sixPoints hζ, ← pow_mul, ← pow_mul, ht.pow_eq_one_iff_dvd, ht.pow_eq_one_iff_dvd]
  constructor
  · rintro (h | h)
    · have := Nat.le_of_dvd (by norm_num) h; interval_cases n <;> simp_all
    · have := Nat.le_of_dvd (by norm_num) h; interval_cases n <;> simp_all
  · rintro (rfl | rfl | rfl | rfl | rfl | rfl) <;> decide

/-- **`prop:jvw-tractable-orders`, every item**, in an integral domain with a primitive root of unity `ξ` of order `24`, for
instance the complex numbers. Put `ζ = ξ ^ 2`, `i = ζ ^ 3` and `ω = ζ ^ 4`.
1. `i ^ 2 = -1`, `ω ^ 2 + ω + 1 = 0`, and `1, -1, i, -i, ω, ω⁻¹` have the orders `1, 2, 4, 4, 3, 3`.
2. None of the six points has order `6`, and `4` does not divide `6`.
3. The orders of the six points form the set `{1, 2, 3, 4}`, which is not the set of divisors of `6`.
4. The orders of the elements `q` for which `q ^ 2` is one of the six points form the set `{1, 2, 3, 4, 6, 8}`. The same set belongs
   to `q⁻²`. It is not the set of divisors of `6` either. -/
theorem jvw_tractable_orders_every_item [IsDomain K] {ξ : K} (hξ : IsPrimitiveRoot ξ 24) :
    (((ξ ^ 2) ^ 3) ^ 2 = -1 ∧ ((ξ ^ 2) ^ 4) ^ 2 + (ξ ^ 2) ^ 4 + 1 = 0 ∧ (ξ ^ 2) ^ 4 * (ξ ^ 2) ^ 8 = 1 ∧
      IsPrimitiveRoot (1 : K) 1 ∧ IsPrimitiveRoot (-1 : K) 2 ∧ IsPrimitiveRoot ((ξ ^ 2) ^ 3) 4 ∧
      IsPrimitiveRoot (-(ξ ^ 2) ^ 3) 4 ∧ IsPrimitiveRoot ((ξ ^ 2) ^ 4) 3 ∧ IsPrimitiveRoot ((ξ ^ 2) ^ 8) 3) ∧
    ((∀ t ∈ sixPoints (ξ ^ 2), ¬ IsPrimitiveRoot t 6) ∧ ¬ 4 ∣ 6) ∧
    ({n : ℕ | ∃ t ∈ sixPoints (ξ ^ 2), IsPrimitiveRoot t n} = {1, 2, 3, 4} ∧
      ({1, 2, 3, 4} : Set ℕ) ≠ {n | n ∣ 6}) ∧
    {n : ℕ | ∃ q : K, q ^ 2 ∈ sixPoints (ξ ^ 2) ∧ IsPrimitiveRoot q n} = {1, 2, 3, 4, 6, 8} ∧
    {n : ℕ | ∃ q r : K, q * r = 1 ∧ r ^ 2 ∈ sixPoints (ξ ^ 2) ∧ IsPrimitiveRoot q n} = {1, 2, 3, 4, 6, 8} ∧
    ({1, 2, 3, 4, 6, 8} : Set ℕ) ≠ {n | n ∣ 6} := by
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
  have e1 : ({1, 2, 3, 4} : Set ℕ) ≠ {n | n ∣ 6} := fun h => by
    have : (4 : ℕ) ∈ {n | n ∣ 6} := h ▸ (by simp)
    exact absurd this (by decide)
  have e2 : ({1, 2, 3, 4, 6, 8} : Set ℕ) ≠ {n | n ∣ 6} := fun h => by
    have : (4 : ℕ) ∈ {n | n ∣ 6} := h ▸ (by simp)
    exact absurd this (by decide)
  have ex : ∀ n : ℕ, n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 6 ∨ n = 8 → ∃ q : K, IsPrimitiveRoot q n := by
    rintro n (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [⟨_, ho 24 1 rfl⟩, ⟨_, ho 12 2 rfl⟩, ⟨_, ho 8 3 rfl⟩, ⟨_, ho 6 4 rfl⟩, ⟨_, ho 4 6 rfl⟩, ⟨_, ho 3 8 rfl⟩]
  refine ⟨⟨by linear_combination h12, by linear_combination h8, by linear_combination h24, IsPrimitiveRoot.one, p2,
      by rw [← pow_mul]; exact ho 6 4 rfl, pn4, by rw [← pow_mul]; exact ho 8 3 rfl, p3'⟩,
    ⟨fun t ht h => ?_, by decide⟩, ⟨?_, e1⟩, ?_, ?_, e2⟩
  · have := (order_iff hζ h).1 ht; omega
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
