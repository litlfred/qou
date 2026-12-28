import QOU.BringsSurface.BringJacobianSmooth
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.RingTheory.Ideal.Maximal
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Bring's curve is smooth over every ring in which `30` is a unit

The Jacobian of `(p₁, p₂, p₃)` has the columns `(1, 2 xᵢ, 3 xᵢ²)`.  `bring_smooth_every_item`: at a point
of `p₁ = p₂ = p₃ = 0` whose coordinates generate the unit ideal, the `3 × 3` minors generate the unit
ideal.  Over a field this says that the Jacobian has rank three at every point of the projective curve.
It fails in characteristic five, at the point `(1, 1, 1, 1, 1)`.
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.BringSmoothRing

open Finset QOU.BringsSurface.BringJacobianSmooth

variable {A : Type*} [CommRing A]

/-- The minor of the Jacobian of `(p₁, p₂, p₃)` in the columns `i, j, k`. -/
def minor (x : Fin 5 → A) (i j k : Fin 5) : A :=
  (2 * x j) * (3 * x k ^ 2) - (2 * x k) * (3 * x j ^ 2)
    - ((2 * x i) * (3 * x k ^ 2) - (2 * x k) * (3 * x i ^ 2))
    + ((2 * x i) * (3 * x j ^ 2) - (2 * x j) * (3 * x i ^ 2))

theorem minor_eq (x : Fin 5 → A) (i j k : Fin 5) :
    minor x i j k = 6 * ((x j - x i) * (x k - x i) * (x k - x j)) := by
  rw [minor]; ring

/-- Over a domain a point of `p₁ = p₂ = 0` at which all minors vanish is zero. -/
theorem eq_zero_of_minors' {K : Type*} [CommRing K] [IsDomain K] (h30 : (30 : K) ≠ 0) {x : Fin 5 → K}
    (h1 : ∑ i, x i = 0) (h2 : ∑ i, x i ^ 2 = 0) (hm : ∀ i j k, minor x i j k = 0) : x = 0 := by
  have n2 : (2 : K) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have n3 : (3 : K) ≠ 0 := fun h => h30 (by linear_combination 10 * h)
  have n5 : (5 : K) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  obtain ⟨a, b, hab⟩ := two_values_of_minors n2 n3 x fun i j k => by rw [jacMinor_eq, ← minor_eq, hm]
  have hq : 5 * (a * b) = 0 := by
    have e : ∑ i, (x i - a) * (x i - b) = ∑ i, x i ^ 2 - (a + b) * ∑ i, x i + 5 * (a * b) := by
      simp only [Fin.sum_univ_five]; ring
    have z : ∑ i, (x i - a) * (x i - b) = 0 := Finset.sum_eq_zero fun i _ => by
      rcases hab i with h | h <;> rw [h] <;> ring
    rw [z, h1, h2] at e
    linear_combination -e
  obtain ⟨c, hc⟩ : ∃ c, ∀ i, x i = c ∨ x i = 0 := by
    rcases mul_eq_zero.1 ((mul_eq_zero.1 hq).resolve_left n5) with h | h
    · exact ⟨b, fun i => (hab i).symm.imp id fun e => e.trans h⟩
    · exact ⟨a, fun i => (hab i).imp id fun e => e.trans h⟩
  have hs : ∀ i, ∃ s : Bool, x i = if s then c else 0 := fun i =>
    (hc i).elim (fun h => ⟨true, h⟩) fun h => ⟨false, h⟩
  choose s hs using hs
  have hsum : ((univ.filter fun i => s i = true).card : K) * c = 0 := by
    rw [← h1, Finset.sum_congr rfl fun i _ => hs i, ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
  have hle : (univ.filter fun i => s i = true).card ≤ 5 := (card_filter_le _ _).trans (by simp)
  rcases mul_eq_zero.1 hsum with h | h
  · have hcard : (univ.filter fun i => s i = true).card = 0 := by
      generalize (univ.filter fun i => s i = true).card = m at h hle
      interval_cases m
      · rfl
      · simp at h
      · exact absurd (by exact_mod_cast h) n2
      · exact absurd (by exact_mod_cast h) n3
      · exact absurd (show (4 : K) = 0 by exact_mod_cast h)
          (by rw [show (4 : K) = 2 * 2 by norm_num]; exact mul_ne_zero n2 n2)
      · exact absurd (by exact_mod_cast h) n5
    funext i
    have hi : ¬ s i = true := fun hi =>
      (Finset.notMem_empty i) (Finset.card_eq_zero.1 hcard ▸ Finset.mem_filter.2 ⟨mem_univ i, hi⟩)
    rw [hs i, if_neg hi, Pi.zero_apply]
  · funext i
    rw [hs i, h, ite_self, Pi.zero_apply]

/-- The minors generate the unit ideal. -/
theorem span_minors (h30 : IsUnit (30 : A)) {x : Fin 5 → A} (hx : Ideal.span (Set.range x) = ⊤)
    (h1 : ∑ i, x i = 0) (h2 : ∑ i, x i ^ 2 = 0) :
    Ideal.span (Set.range fun t : Fin 5 × Fin 5 × Fin 5 => minor x t.1 t.2.1 t.2.2) = ⊤ := by
  by_contra hne
  obtain ⟨M, hM, hle⟩ := Ideal.exists_le_maximal _ hne
  have hP := hM.isPrime
  letI : IsDomain (A ⧸ M) := Ideal.Quotient.isDomain M
  let f := Ideal.Quotient.mk M
  have h30' : (30 : A ⧸ M) ≠ 0 := by
    have := (h30.map f).ne_zero
    rwa [map_ofNat] at this
  have h0 := eq_zero_of_minors' h30' (x := fun i => f (x i)) (by rw [← map_sum, h1, map_zero])
    (by simp only [← map_pow, ← map_sum, h2, map_zero]) fun i j k => by
      have hm : f (minor x i j k) = 0 :=
        Ideal.Quotient.eq_zero_iff_mem.2 (hle (Ideal.subset_span ⟨(i, j, k), rfl⟩))
      rw [← hm, minor_eq, minor_eq]
      simp only [map_mul, map_sub, map_ofNat]
  refine hP.ne_top (top_le_iff.1 (hx ▸ Ideal.span_le.2 ?_))
  rintro _ ⟨i, rfl⟩
  exact Ideal.Quotient.eq_zero_iff_mem.1 (congrFun h0 i)

/-- **`prop:brings-smoothness-resolution`**, every item. -/
theorem bring_smooth_every_item :
    (∀ {A : Type*} [CommRing A] (x : Fin 5 → A),
      (∀ i j k, minor x i j k = 6 * ((x j - x i) * (x k - x i) * (x k - x j))) ∧
      (IsUnit (30 : A) → Ideal.span (Set.range x) = ⊤ → ∑ i, x i = 0 → ∑ i, x i ^ 2 = 0 → ∑ i, x i ^ 3 = 0 →
        Ideal.span (Set.range fun t : Fin 5 × Fin 5 × Fin 5 => minor x t.1 t.2.1 t.2.2) = ⊤)) ∧
    (∀ {K : Type*} [CommRing K] [IsDomain K], (30 : K) ≠ 0 → ∀ x : Fin 5 → K, x ≠ 0 →
      ∑ i, x i = 0 → ∑ i, x i ^ 2 = 0 → ∑ i, x i ^ 3 = 0 → ∃ i j k, minor x i j k ≠ 0) ∧
    ∀ {K : Type*} [CommRing K], (5 : K) = 0 → (∀ m : ℕ, ∑ i : Fin 5, ((fun _ => 1 : Fin 5 → K) i) ^ m = 0) ∧
      ∀ i j k, minor (fun _ => 1 : Fin 5 → K) i j k = 0 := by
  refine ⟨fun x => ⟨minor_eq x, fun h30 hx h1 h2 _ => span_minors h30 hx h1 h2⟩, ?_, ?_⟩
  · intro K _ _ h30 x hx h1 h2 _
    by_contra hne
    push_neg at hne
    exact hx (eq_zero_of_minors' h30 h1 h2 hne)
  · intro K _ h5
    refine ⟨fun m => by simpa using h5, fun i j k => by rw [minor_eq]; ring⟩

end QOU.BraidKnotOctonion.BringSmoothRing
