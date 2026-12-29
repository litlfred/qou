import MathlibExt.CrossingMoments
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Vandermonde

/-!
# The Hankel determinants of the crossing moments

Let `c N k` count the partial matchings of `N` points with `k` open arcs by
crossings.  Cutting the points into the first `i` and the last `j` gives

  `T (i + j) = ∑ k, c i k * c j k * [k]!`,

because `k` open arcs from the left and `k` from the right can be joined in
ways counted by `[k]!`.  As `c i k = 0` for `k > i` and `c i i = 1`, the Hankel
determinant of size `n` is `∏_{k<n} [k]!`, over any commutative ring.
-/

namespace MathlibExt.CrossingMoments

open Finset

variable {R : Type*} [CommRing R] (q : R)

/-- Partial matchings of `N` points with `k` open arcs, by crossings. -/
def openMoment (N k : ℕ) : R :=
  ∑ f ∈ involutions N, q ^ (crossings f).card * if (opens f).card = k then 1 else 0

/-- The `q`-integer `1 + q + ⋯ + q^(k-1)`. -/
def qInt (k : ℕ) : R := ∑ i ∈ range k, q ^ i

/-- The `q`-factorial. -/
def qFact (k : ℕ) : R := ∏ i ∈ range k, qInt q (i + 1)

theorem openMoment_zero_left (k : ℕ) : openMoment q 0 k = if k = 0 then 1 else 0 := by
  simp [openMoment, involutions, crossings, opens, eq_comm]

/-- The recurrence in the number of points. -/
theorem openMoment_succ (N k : ℕ) :
    openMoment q (N + 1) k =
      (if k = 0 then 0 else openMoment q N (k - 1)) + qInt q (k + 1) * openMoment q N (k + 1) := by
  have h : openMoment q (N + 1) k = ∑ f ∈ involutions N, q ^ (crossings f).card *
      ((if (opens f).card + 1 = k then 1 else 0) +
        qInt q (opens f).card * if (opens f).card - 1 = k then 1 else 0) := by
    rw [openMoment, sum_involutions_succ]
    refine sum_congr rfl fun f _ => ?_
    rw [card_opens_openLast, card_crossings_openLast, mul_add]
    congr 1
    rw [qInt, ← sum_close, sum_mul, mul_sum]
    refine sum_congr rfl fun i hi => ?_
    rw [card_opens_closeLast hi, card_crossings_closeLast hi, pow_add, mul_assoc]
  rw [h]
  simp only [mul_add, sum_add_distrib]
  congr 1
  · cases k with
    | zero => simp
    | succ k => simp [openMoment]
  · rw [openMoment, mul_sum]
    refine sum_congr rfl fun f _ => ?_
    rcases Nat.eq_zero_or_pos (opens f).card with h0 | h0
    · simp [h0, qInt]
    · by_cases h1 : (opens f).card = k + 1
      · simp [h1]; ring
      · rw [if_neg (by omega), if_neg h1]; ring

theorem openMoment_eq_zero : ∀ {N k : ℕ}, N < k → openMoment q N k = 0
  | 0, k, h => by rw [openMoment_zero_left, if_neg (by omega)]
  | N + 1, k, h => by
    rw [openMoment_succ, if_neg (by omega), openMoment_eq_zero (by omega),
      openMoment_eq_zero (by omega)]
    ring

theorem openMoment_self : ∀ N : ℕ, openMoment q N N = 1
  | 0 => by simp [openMoment_zero_left]
  | N + 1 => by
    rw [openMoment_succ, if_neg (by omega), openMoment_eq_zero q (by omega : N < N + 1 + 1),
      Nat.add_sub_cancel, openMoment_self N]
    ring

theorem openMoment_zero_right (N : ℕ) : openMoment q N 0 = crossingMoment q N :=
  sum_involutions_eq_crossingMoment q N (fun k => if k = 0 then 1 else 0) (by simp)
    (fun k hk => by simp [hk])

theorem qFact_succ (k : ℕ) : qFact q (k + 1) = qFact q k * qInt q (k + 1) := prod_range_succ _ _

/-- A point may be moved from the right part to the left part. -/
theorem sum_openMoment_shift {i j n : ℕ} (hi : i + 1 < n) (hj : j + 1 < n) :
    ∑ k ∈ range n, openMoment q (i + 1) k * openMoment q j k * qFact q k =
      ∑ k ∈ range n, openMoment q i k * openMoment q (j + 1) k * qFact q k := by
  obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have key : ∀ a b : ℕ, a < n → b < n →
      ∑ k ∈ range (n + 1), openMoment q (a + 1) k * openMoment q b k * qFact q k =
        ∑ k ∈ range n, openMoment q a k * openMoment q b (k + 1) * qFact q (k + 1) +
          ∑ k ∈ range n, openMoment q a (k + 1) * openMoment q b k * qFact q (k + 1) := by
    intro a b ha hb
    have h1 : ∀ k, openMoment q (a + 1) k * openMoment q b k * qFact q k =
        (if k = 0 then 0 else openMoment q a (k - 1)) * openMoment q b k * qFact q k +
          openMoment q a (k + 1) * openMoment q b k * qFact q (k + 1) := by
      intro k; rw [openMoment_succ, qFact_succ]; ring
    rw [sum_congr rfl fun k _ => h1 k, sum_add_distrib]
    congr 1
    · rw [sum_range_succ']; simp
    · rw [sum_range_succ, openMoment_eq_zero q (by omega : a < n + 1)]; ring
  rw [key i j (by omega) (by omega),
    sum_congr rfl fun k _ => mul_right_comm (openMoment q i k) (openMoment q (j + 1) k) _]
  have h2 := key j i (by omega) (by omega)
  have h3 : ∑ k ∈ range (n + 1), openMoment q i k * qFact q k * openMoment q (j + 1) k =
      ∑ k ∈ range (n + 1), openMoment q (j + 1) k * openMoment q i k * qFact q k :=
    sum_congr rfl fun k _ => by ring
  rw [h3, h2, add_comm]
  congr 1 <;> exact sum_congr rfl fun k _ => by ring

/-- **Cutting a matching in two.** -/
theorem crossingMoment_add : ∀ {i j n : ℕ}, i + j < n →
    ∑ k ∈ range n, openMoment q i k * openMoment q j k * qFact q k = crossingMoment q (i + j)
  | 0, j, n, h => by
    rw [sum_eq_single_of_mem 0 (mem_range.2 (by omega)) fun k _ hk => by
      rw [openMoment_zero_left, if_neg hk]; ring]
    rw [openMoment_zero_left, if_pos rfl, openMoment_zero_right, zero_add]
    simp [qFact]
  | i + 1, j, n, h => by
    rw [sum_openMoment_shift q (by omega) (by omega), crossingMoment_add (by omega)]
    congr 1; omega

/-- The Hankel form of size `n`, as a linear map. -/
def hankel (n : ℕ) : (Fin n → R) →ₗ[R] Fin n → R where
  toFun u i := ∑ j : Fin n, crossingMoment q (i + j) * u j
  map_add' u w := by funext i; simp [mul_add, sum_add_distrib]
  map_smul' r u := by
    funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum]
    exact sum_congr rfl fun _ _ => by ring

/-- The linear map with entries `g i j`. -/
def ofEntries {n : ℕ} (g : Fin n → Fin n → R) : (Fin n → R) →ₗ[R] Fin n → R where
  toFun u i := ∑ j : Fin n, g i j * u j
  map_add' u w := by funext i; simp [mul_add, sum_add_distrib]
  map_smul' r u := by
    funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum]
    exact sum_congr rfl fun _ _ => by ring

theorem toMatrix_ofEntries {n : ℕ} (g : Fin n → Fin n → R) (i j : Fin n) :
    LinearMap.toMatrix' (ofEntries g) i j = g i j := by
  simp [LinearMap.toMatrix'_apply, ofEntries, Pi.single_apply]

/-- A triangular map with ones on the diagonal has determinant one. -/
theorem det_ofEntries_unitriangular {n : ℕ} {g : Fin n → Fin n → R}
    (h0 : ∀ i j, i < j → g i j = 0) (h1 : ∀ i, g i i = 1) :
    LinearMap.det (ofEntries g) = 1 ∧ LinearMap.det (ofEntries fun i j => g j i) = 1 := by
  have h2 : LinearMap.det (ofEntries fun i j => g j i) = 1 := by
    rw [← LinearMap.det_toMatrix', (LinearMap.toMatrix'
      (ofEntries fun i j => g j i)).det_of_upperTriangular (fun i j hij => by rw [toMatrix_ofEntries]; exact h0 _ _ hij)]
    exact prod_eq_one fun i _ => by rw [toMatrix_ofEntries]; exact h1 i
  refine ⟨?_, h2⟩
  rw [← LinearMap.det_toMatrix'] at h2 ⊢
  rw [← (LinearMap.toMatrix' (ofEntries g)).det_transpose, ← h2]
  congr 1
  ext i j
  exact (toMatrix_ofEntries g j i).trans (toMatrix_ofEntries (fun i j => g j i) i j).symm

/-- **The Hankel determinants of the crossing moments.** -/
theorem det_hankel (n : ℕ) : LinearMap.det (hankel q n) = ∏ k ∈ range n, qFact q k := by
  have hC := det_ofEntries_unitriangular (g := fun i j : Fin n => openMoment q i j)
    (fun i j hij => openMoment_eq_zero q hij) (fun i => openMoment_self q i)
  have hD : LinearMap.det (LinearMap.pi fun k : Fin n =>
      (qFact q k • (LinearMap.id : R →ₗ[R] R)) ∘ₗ
        (LinearMap.proj k : (Fin n → R) →ₗ[R] R)) = ∏ k ∈ range n, qFact q k := by
    rw [LinearMap.det_pi, ← Fin.prod_univ_eq_prod_range]
    simp
  have hf : hankel q n = ofEntries (fun i j : Fin n => openMoment q i j) ∘ₗ
      (LinearMap.pi fun k : Fin n => (qFact q k • (LinearMap.id : R →ₗ[R] R)) ∘ₗ
        (LinearMap.proj k : (Fin n → R) →ₗ[R] R)) ∘ₗ
        ofEntries (fun i j : Fin n => openMoment q j i) := by
    apply LinearMap.ext
    intro u
    funext i
    simp only [hankel, ofEntries, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.comp_apply,
      LinearMap.pi_apply, LinearMap.smul_apply, LinearMap.id_apply, LinearMap.proj_apply, smul_eq_mul, mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun j _ => ?_
    have h1 := crossingMoment_add q (i := i) (j := j) (n := n + (i + j + 1)) (by omega)
    rw [sum_range_add, Finset.sum_eq_zero (s := range (i + j + 1)) fun k _ => by
      rw [openMoment_eq_zero q (by omega : (i : ℕ) < n + k)]; ring, add_zero,
      ← Fin.sum_univ_eq_sum_range
        (fun k => openMoment q i k * openMoment q j k * qFact q k)] at h1
    rw [← h1, sum_mul]
    exact sum_congr rfl fun k _ => by ring
  rw [hf, LinearMap.det_comp, LinearMap.det_comp, hC.1, hC.2, hD]
  ring

/-- The same product by `q`-integers: `[k]` occurs `n - k` times, `1 ≤ k < n`. -/
theorem prod_qFact (n : ℕ) :
    ∏ k ∈ range n, qFact q k = ∏ k ∈ range (n - 1), qInt q (k + 1) ^ (n - (k + 1)) := by
  have h : ∀ n, ∏ k ∈ range (n + 1), qFact q k =
      ∏ k ∈ range n, qInt q (k + 1) ^ (n + 1 - (k + 1)) := by
    intro n
    induction n with
    | zero => simp [qFact]
    | succ n ih =>
      rw [prod_range_succ, ih, prod_range_succ _ n, qFact, prod_range_succ _ n, ← mul_assoc,
        ← prod_mul_distrib]
      congr 1
      · refine prod_congr rfl fun k hk => ?_
        have := mem_range.1 hk
        rw [← pow_succ]; congr 1; omega
      · rw [show n + 1 + 1 - (n + 1) = 1 by omega, pow_one]
  cases n with
  | zero => simp
  | succ n => rw [h, Nat.add_sub_cancel]

end MathlibExt.CrossingMoments
