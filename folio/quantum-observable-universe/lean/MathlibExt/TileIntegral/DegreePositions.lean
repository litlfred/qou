import MathlibExt.TileIntegral.DegreeTransvection
import MathlibExt.TileIntegral.GenericPoints

/-!
# The values at a crossing in a special basis

If the linear map of the region on the left is `1`, the numbers at a crossing are partial sums. For a basis with one member outside the kernel of a
covector all of them can be read off (`flat₁`, `flat₂`).
-/

set_option autoImplicit false

open Finset MathlibExt.Elimination MathlibExt.GenericPoints

namespace MathlibExt.TileIntegral.Degree

variable {R : Type*} [CommRing R]

/-- A sum with one term that is not zero. -/
theorem sum_one {f : ℕ → R} {k a j : ℕ} (h : ∀ i < k, i ≠ a → f i = 0) (hj : j ≤ k) : ∑ i ∈ range j, f i = if a < j then f a else 0 := by
  split_ifs with ha
  · exact sum_eq_single_of_mem a (mem_range.2 ha) fun i hi hne => h i (by have := mem_range.1 hi; omega) hne
  · exact sum_eq_zero fun i hi => h i (by have := mem_range.1 hi; omega) (by have := mem_range.1 hi; omega)

variable {Ξ H X Y : ℕ → R} {k a m : ℕ} {c e : R} {P : Prop}

/-- The first covector is zero at all places but `a`, and the second vector is a member `m` of the basis, or a member `m` plus a multiple of the
member `a` that is not a unit. Here `P` says that the sign is `1`. -/
theorem flat₁ [IsLocalRing R] (ha : a < k) (hm : m < k) (hΞ : ∀ i < k, i ≠ a → Ξ i = 0)
    (hY : ∀ i < k, Y i = (if i = m then 1 else 0) + if i = a then e else 0) (he : ¬ IsUnit e)
    (h1 : IsUnit (1 + ∑ i ∈ range k, Ξ i * X i)) (h2 : IsUnit (1 + ∑ i ∈ range k, H i * Y i)) (hA : IsUnit (Ξ a))
    (hc : P → c = 0) (hc' : ¬ P → c = ∑ i ∈ range k, Ξ i * Y i) :
    (∀ j ≤ k, IsUnit (1 + ∑ i ∈ range j, Ξ i * X i)) ∧ (∀ j ≤ k, IsUnit (1 + ∑ i ∈ range j, H i * Y i)) ∧
    (∀ j ≤ k, (P → j ≤ a) → (¬ P → a < j) → ∑ i ∈ range j, Ξ i * Y i - c = 0) ∧
    IsUnit ((1 + ∑ i ∈ range a, H i * Y i) * Ξ a - (∑ i ∈ range a, Ξ i * Y i - c) * H a) := by
  have e1 : ∀ j ≤ k, ∑ i ∈ range j, Ξ i * X i = if a < j then Ξ a * X a else 0 := fun j hj => sum_one (fun i h h' => by rw [hΞ i h h', zero_mul]) hj
  have e2 : ∀ j ≤ k, ∑ i ∈ range j, Ξ i * Y i = if a < j then Ξ a * Y a else 0 := fun j hj => sum_one (fun i h h' => by rw [hΞ i h h', zero_mul]) hj
  have e3 : ∀ j ≤ k, ∑ i ∈ range j, H i * Y i = (if m < j then H m else 0) + if a < j then H a * e else 0 := fun j hj => by
    rw [sum_congr rfl fun i hi => by rw [hY i (by have := mem_range.1 hi; omega), mul_add], sum_add_distrib]
    simp [mem_range]
  have he' : ∀ x : R, ¬ IsUnit (x * e) := fun x h => he (isUnit_of_mul_isUnit_right h)
  rw [e1 k le_rfl, ite_eq_left ha] at h1
  rw [e3 k le_rfl, ite_eq_left hm, ite_eq_left ha] at h2
  rw [e2 k le_rfl, ite_eq_left ha] at hc'
  have t : ∀ j ≤ k, IsUnit (1 + ∑ i ∈ range j, H i * Y i) := fun j hj => by
    rw [e3 j hj]; split_ifs
    · exact h2
    · rw [show 1 + (H m + 0) = 1 + (H m + H a * e) + -H a * e by ring]; exact unit_add h2 (he' _)
    · rw [zero_add]; exact unit_add isUnit_one (he' _)
    · rw [add_zero, add_zero]; exact isUnit_one
  refine ⟨fun j hj => ?_, t, fun j hj p p' => ?_, ?_⟩
  · rw [e1 j hj]; split_ifs
    · exact h1
    · rw [add_zero]; exact isUnit_one
  · rw [e2 j hj]
    by_cases hP : P
    · rw [ite_eq_right (by have := p hP; omega), hc hP, sub_zero]
    · rw [ite_eq_left (p' hP), hc' hP, sub_self]
  · rw [e2 a ha.le, ite_eq_right (lt_irrefl a), zero_sub]
    by_cases hP : P
    · rw [hc hP, neg_zero, zero_mul, sub_zero]; exact (t a ha.le).mul hA
    · have := t (a + 1) ha
      rw [sum_range_succ] at this
      rw [hc' hP, show (1 + ∑ i ∈ range a, H i * Y i) * Ξ a - -(Ξ a * Y a) * H a = (1 + (∑ i ∈ range a, H i * Y i + H a * Y a)) * Ξ a by ring]
      exact this.mul hA

/-- The second vector is the member `a` of the basis, and the first covector is zero at all places but `a` and `n`. -/
theorem flat₂ {n : ℕ} (ha : a < k) (hY : ∀ i < k, i ≠ a → Y i = 0) (hY' : Y a = 1) (hΞ : ∀ i < k, i ≠ a → i ≠ n → Ξ i = 0)
    (hn : P → a < n) (hn' : ¬ P → n < a)
    (h1 : IsUnit (1 + ∑ i ∈ range k, Ξ i * X i)) (hc : P → c = 0) (hc' : ¬ P → c = ∑ i ∈ range k, Ξ i * Y i) :
    IsUnit ((1 + ∑ i ∈ range a, Ξ i * X i) * Y a - (∑ i ∈ range a, Ξ i * Y i - c) * X a) := by
  have e2 : ∀ j ≤ k, ∑ i ∈ range j, Ξ i * Y i = if a < j then Ξ a * Y a else 0 := fun j hj => sum_one (fun i h h' => by rw [hY i h h', mul_zero]) hj
  rw [e2 k le_rfl, ite_eq_left ha] at hc'
  rw [e2 a ha.le, ite_eq_right (lt_irrefl a), hY', zero_sub, mul_one]
  by_cases hP : P
  · rw [hc hP, neg_zero, zero_mul, sub_zero, sum_eq_zero, add_zero]
    · exact isUnit_one
    · exact fun i hi => by rw [hΞ i (by have := mem_range.1 hi; omega) (by have := mem_range.1 hi; omega) (by have := mem_range.1 hi; have := hn hP; omega), zero_mul]
  · rw [hc' hP, hY', mul_one]
    have : ∑ i ∈ range k, Ξ i * X i = ∑ i ∈ range (a + 1), Ξ i * X i := by
      refine (sum_subset (range_mono ha) fun i hi hi' => ?_).symm
      have h3 := mem_range.1 hi
      have h4 : ¬ i < a + 1 := fun h => hi' (mem_range.2 h)
      rw [hΞ i h3 (by omega) (by have := hn' hP; omega), zero_mul]
    rw [this, sum_range_succ] at h1
    rwa [show 1 + ∑ i ∈ range a, Ξ i * X i - -Ξ a * X a = 1 + (∑ i ∈ range a, Ξ i * X i + Ξ a * X a) by ring]

/-! ## Two more factorisations -/

namespace Local

variable (L : Local R k) (h : a < k)
include h

/-- The step of `r` against the second mixed sequence. -/
theorem facκ : (L.r (a + 1) * L.κ a - L.r a * L.κ (a + 1) : R) = L.q a * L.br a := by
  have e : (L.b a * L.q a : R) = L.r a * L.P₁ a + L.κ a * L.p a := L.cancel (a := a) (by
    linear_combination (L.b a : R) * L.hq a h - L.P₁ a * L.lr a h.le - L.κ a * L.hp a h)
  refine L.cancel (a := a) ?_
  linear_combination L.κ a * (L.facG h + L.facK h) - (L.r a : R) * L.eκ a h - (L.q a : R) * L.hbr a h - (L.lt a : R) * e

/-- The step of `r` against the first mixed sequence. -/
theorem facμ : (L.r (a + 1) * L.μ a - L.r a * L.μ (a + 1) : R) = -(L.p a * L.tr a) := by
  have e : (L.t a * L.p a : R) = L.r a * L.P₂ a - L.μ a * L.q a := L.cancel (a := a) (by
    linear_combination (L.t a : R) * L.hp a h - L.P₂ a * L.lr a h.le + L.μ a * L.hq a h)
  refine L.cancel (a := a) ?_
  linear_combination L.μ a * (L.facG h + L.facK h) - (L.r a : R) * L.eμ a h + (L.p a : R) * L.htr a h + (L.lb a : R) * e

end Local

end MathlibExt.TileIntegral.Degree
