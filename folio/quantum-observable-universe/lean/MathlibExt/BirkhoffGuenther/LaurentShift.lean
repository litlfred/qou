import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.Data.Int.Interval
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Order.Interval.Finset.Fin
import Mathlib.Tactic

/-!
# The `q`-shift of Laurent series, and the number of Birkhoff–Guenther coordinates

* `coeff_mul_eq_sum`: a coefficient of a product of Laurent series, as a sum over an interval.
* `qShift`: the ring endomorphism `f(z) ↦ f(qz)`, for a unit `q` of a commutative ring.
* `coeff_sum_single`: the coefficients of a polynomial with exponents in an interval.
* `card_place`: the coefficients of `z^m`, `μ i ≤ m < μ j`, in the blocks `i < j` of sizes
  `r i × r j` number `Σ_{i<j} r i r j (μ j - μ i)`.

Source: Ramis, Sauloy, Zhang, section 3.3 [ramis-sauloy-zhang2013].
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {R : Type*} [CommRing R]

theorem coeff_mul_eq_sum {f g : HahnSeries ℤ R} {N M : ℤ}
    (hf : ∀ n < N, f.coeff n = 0) (hg : ∀ n < M, g.coeff n = 0) (a : ℤ) :
    (f * g).coeff a = ∑ i ∈ Finset.Icc N (a - M), f.coeff i * g.coeff (a - i) := by
  rw [coeff_mul]
  refine Finset.sum_of_injOn Prod.fst ?_ ?_ ?_ ?_
  · intro x hx y hy h
    rw [Finset.mem_coe, Finset.mem_addAntidiagonal] at hx hy
    exact Prod.ext h (by have := hx.2.2; have := hy.2.2; omega)
  · intro x hx
    rw [Finset.mem_coe, Finset.mem_addAntidiagonal, mem_support, mem_support] at hx
    rw [Finset.mem_coe, Finset.mem_Icc]
    constructor
    · by_contra h; exact hx.1 (hf _ (not_le.1 h))
    · by_contra h; exact hx.2.1 (hg _ (by omega))
  · intro i _ hi
    by_contra h
    refine hi ⟨(i, a - i), ?_, rfl⟩
    rw [Finset.mem_coe, Finset.mem_addAntidiagonal, mem_support, mem_support]
    exact ⟨left_ne_zero_of_mul h, right_ne_zero_of_mul h, by simp⟩
  · intro x hx
    rw [Finset.mem_addAntidiagonal] at hx
    rw [← hx.2.2, add_sub_cancel_left]

theorem exists_lower_bound (f : HahnSeries ℤ R) : ∃ N, ∀ n < N, f.coeff n = 0 :=
  ⟨f.order, fun _ h => coeff_eq_zero_of_lt_order h⟩

/-- The `q`-shift `f(z) ↦ f(qz)`. -/
def qShift (q : Rˣ) : HahnSeries ℤ R →+* HahnSeries ℤ R where
  toFun f := ⟨fun n => ((q ^ n : Rˣ) : R) * f.coeff n, f.isPWO_support.mono fun n h => by
    rw [mem_support]; exact right_ne_zero_of_mul h⟩
  map_one' := by ext n; rw [coeff_one]; by_cases h : n = 0 <;> simp [h, coeff_one]
  map_zero' := by ext n; simp
  map_add' f g := by ext n; simp [mul_add]
  map_mul' f g := by
    ext a
    obtain ⟨N, hN⟩ := exists_lower_bound f
    obtain ⟨M, hM⟩ := exists_lower_bound g
    rw [coeff_mul_eq_sum (N := N) (M := M) (fun n h => by simp [hN n h])
        (fun n h => by simp [hM n h])]
    simp only
    rw [coeff_mul_eq_sum hN hM, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    have e : ((q ^ a : Rˣ) : R) = (q ^ i : Rˣ) * (q ^ (a - i) : Rˣ) := by
      rw [← Units.val_mul, ← zpow_add, add_sub_cancel]
    rw [e]; ring

theorem qShift_coeff (q : Rˣ) (f : HahnSeries ℤ R) (n : ℤ) :
    (qShift q f).coeff n = ((q ^ n : Rˣ) : R) * f.coeff n := rfl

/-- The places of the coordinates: the coefficient of `z^m` in the entry `(i, j)`, `μ i ≤ m < μ j`.
-/
abbrev Place {ι : Type*} (μ : ι → ℤ) : Type _ := Σ p : ι × ι, Finset.Ico (μ p.1) (μ p.2)

theorem card_place {k : ℕ} (r : Fin k → ℕ) {μ : Fin k → ℤ} (hμ : StrictMono μ) :
    (Fintype.card (Place fun x : Σ i, Fin (r i) => μ x.1) : ℤ) =
      ∑ i, ∑ j ∈ Finset.Ioi i, (r i : ℤ) * r j * (μ j - μ i) := by
  rw [Fintype.card_sigma, Fintype.sum_prod_type, Nat.cast_sum]
  simp only [Fintype.card_coe, Int.card_Ico]
  rw [Fintype.sum_sigma]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [Fintype.sum_sigma, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      smul_eq_mul,
    Nat.cast_mul, Nat.cast_sum]
  rw [Finset.mul_sum, ← Finset.sum_subset (Finset.subset_univ (Finset.Ioi i))]
  · refine Finset.sum_congr rfl fun j hj => ?_
    rw [Int.toNat_of_nonneg (sub_nonneg.2 (hμ (Finset.mem_Ioi.1 hj)).le), mul_assoc]
  · intro j _ hj
    rw [Int.toNat_of_nonpos
        (sub_nonpos.2 (hμ.monotone (not_lt.1 fun h => hj (Finset.mem_Ioi.2 h))))]
    simp

theorem coeff_sum_single {a b : ℤ} (c : Finset.Ico a b → R) (n : ℤ) :
    (∑ m : Finset.Ico a b, single m.1 (c m)).coeff n =
      if h : n ∈ Finset.Ico a b then c ⟨n, h⟩ else 0 := by
  rw [HahnSeries.coeff_sum]
  split_ifs with h
  · rw [Finset.sum_eq_single_of_mem ⟨n, h⟩ (Finset.mem_univ _)]
    · exact coeff_single_same _ _
    · intro m _ hm
      exact coeff_single_of_ne fun e => hm (Subtype.ext e.symm)
  · refine Finset.sum_eq_zero fun m _ => coeff_single_of_ne fun e => h (e ▸ m.2)

end MathlibExt.BirkhoffGuenther
