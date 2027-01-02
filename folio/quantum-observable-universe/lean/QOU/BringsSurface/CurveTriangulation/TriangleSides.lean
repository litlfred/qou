import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Tactic

/-!
# Corners and sides of the standard triangle

The standard triangle over an ordered commutative ring, the triangle without its corners, and its open
sides.
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleSides

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The closed triangle without its corners. -/
def TriC (R : Type*) [CommRing R] [LinearOrder R] : Set (Fin 3 → R) :=
  {t | t ∈ stdSimplex R (Fin 3) ∧ ∀ k, t k < 1}

/-- The open side of the triangle opposite the corner `e`. -/
def side (R : Type*) [CommRing R] [LinearOrder R] (e : Fin 3) : Set (Fin 3 → R) :=
  {t | t ∈ stdSimplex R (Fin 3) ∧ t e = 0 ∧ ∀ k, k ≠ e → 0 < t k}

theorem le_one {t : Fin 3 → R} (ht : t ∈ stdSimplex R (Fin 3)) (k : Fin 3) : t k ≤ 1 := by
  rw [← ht.2]; exact Finset.single_le_sum (fun i _ => ht.1 i) (Finset.mem_univ k)

theorem add_le_one {t : Fin 3 → R} (ht : t ∈ stdSimplex R (Fin 3)) {k m : Fin 3} (hkm : k ≠ m) :
    t k + t m ≤ 1 := by
  rw [← ht.2, ← Finset.sum_pair hkm]
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun i _ _ => ht.1 i

theorem convex_triC : Convex R (TriC R) := by
  rintro t ⟨ht, h0⟩ u ⟨hu, k0⟩ a b ha hb hab
  refine ⟨convex_stdSimplex R _ ht hu ha hb hab, fun k => ?_⟩
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  rcases ha.eq_or_lt with h3 | h3
  · rw [← h3, zero_add] at hab; rw [← h3, hab]; linarith [k0 k]
  · nlinarith [mul_pos h3 (sub_pos.2 (h0 k)), mul_nonneg hb (sub_nonneg.2 (k0 k).le)]

/-- The segment from a point to a point that is no corner leaves the corners at once. -/
theorem mem_triC_of {t m : Fin 3 → R} (ht : t ∈ stdSimplex R (Fin 3)) (hm : m ∈ TriC R) {r : R}
    (h0 : 0 < r) (h1 : r ≤ 1) : (1 - r) • t + r • m ∈ TriC R := by
  refine ⟨convex_stdSimplex R _ ht hm.1 (by linarith) h0.le (by ring), fun k => ?_⟩
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  nlinarith [mul_pos h0 (sub_pos.2 (hm.2 k)), mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 (le_one ht k))]

theorem side_subset (e : Fin 3) : side R e ⊆ TriC R := by
  rintro t ⟨ht, h0, hp⟩
  refine ⟨ht, fun k => ?_⟩
  by_cases hk : k = e
  · rw [hk, h0]; exact zero_lt_one
  obtain ⟨m, hm, hmk⟩ : ∃ m, m ≠ e ∧ m ≠ k :=
    (by decide : ∀ e k : Fin 3, k ≠ e → ∃ m, m ≠ e ∧ m ≠ k) e k hk
  linarith [hp m hm, add_le_one ht hmk.symm]

theorem convex_side (e : Fin 3) : Convex R (side R e) := by
  rintro t ⟨ht, h0, hp⟩ u ⟨hu, k0, kp⟩ a b ha hb hab
  refine ⟨convex_stdSimplex R _ ht hu ha hb hab, by simp [h0, k0], fun k hk => ?_⟩
  have h1 := hp k hk
  have h2 := kp k hk
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  rcases ha.eq_or_lt with h3 | h3
  · rw [← h3, zero_add] at hab; rw [← h3, hab]; linarith
  · have := mul_pos h3 h1; have := mul_nonneg hb h2.le; linarith

/-- The segment from a point of a closed side to a point of the open side stays in the open side. -/
theorem mem_side_of {e : Fin 3} {t m : Fin 3 → R} (ht : t ∈ stdSimplex R (Fin 3)) (h0 : t e = 0)
    (hm : m ∈ side R e) {r : R} (hr : 0 < r) (hr1 : r ≤ 1) : (1 - r) • t + r • m ∈ side R e := by
  obtain ⟨m1, m2, m3⟩ := hm
  refine ⟨convex_stdSimplex R _ ht m1 (by linarith) hr.le (by ring), by simp [h0, m2], fun k hk => ?_⟩
  have b := mul_pos hr (m3 k hk)
  have c := mul_nonneg (sub_nonneg.2 hr1) (ht.1 k)
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem prod_zero {t : Fin 3 → R} {e : Fin 3} (h0 : t e = 0) : t 0 * t 1 * t 2 = 0 := by
  fin_cases e <;> simp_all

/-- The point of the side `e` with both other weights equal to `c`; it is the midpoint when `2 c = 1`. -/
def mid (c : R) (e : Fin 3) : Fin 3 → R := fun k => if k = e then 0 else c

theorem mid_mem {c : R} (hc : 2 * c = 1) (e : Fin 3) : mid c e ∈ side R e := by
  have hc0 : 0 < c := by linarith [zero_lt_one (α := R)]
  refine ⟨⟨fun k => by unfold mid; split_ifs <;> linarith, ?_⟩, by simp [mid], fun k hk => by simpa [mid, hk] using hc0⟩
  fin_cases e <;> simp [mid, Fin.sum_univ_three] <;> linarith

/-- A corner of the triangle. -/
def corner (R : Type*) [CommRing R] (k : Fin 3) : Fin 3 → R := Pi.single k 1

theorem corner_mem (k : Fin 3) : corner R k ∈ stdSimplex R (Fin 3) := single_mem_stdSimplex R k

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem corner_ne {k e : Fin 3} (h : e ≠ k) : corner R k e = 0 := Pi.single_eq_of_ne h 1

/-- A point of the triangle is a corner, or lies in the triangle without corners. -/
theorem mem_triC_or {t : Fin 3 → R} (ht : t ∈ stdSimplex R (Fin 3)) : t ∈ TriC R ∨ ∃ c, t = corner R c := by
  by_cases hc : t ∈ TriC R
  · exact .inl hc
  obtain ⟨c, hc1⟩ : ∃ c, 1 ≤ t c := by
    by_contra hn; push_neg at hn; exact hc ⟨ht, hn⟩
  refine .inr ⟨c, funext fun m => ?_⟩
  by_cases hm : m = c
  · rw [hm, corner, Pi.single_eq_same]; exact le_antisymm (le_one ht c) hc1
  · rw [corner_ne hm]; linarith [ht.1 m, add_le_one ht (Ne.symm hm)]

end QOU.Brings.TriangleSides
