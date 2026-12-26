import MathlibExt.BorelRank
import MathlibExt.FreeGradedCommutative
import MathlibExt.GradedCommutativeSeries
import MathlibExt.LieCohomology.PartitionSeries

/-!
# Borel's ranks from the Poincaré series

`normOneSeries r₁ r₂ m` is the Poincaré series, in degrees up to `m`, of the relative cohomology of
the elements of norm one over `r₁` real and `r₂` complex places. If a free graded-commutative
algebra on `p i` generators in each degree `i ≥ 1` has this Hilbert series up to degree `N`, then

* `p 1 = r₁ + r₂ - 1`,
* `p i = 0` for `i` even,
* `p (2n - 1) = r₂` for `n ≥ 2` even and `r₁ + r₂` for `n ≥ 2` odd.

These are Borel's ranks. `finrank_eq_stableDim` states this for the algebra itself. That the rational homology of `GL` is such an algebra, and that it has
this series, are not proved here.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset PowerSeries

/-- The number of generators of degree `i`. -/
def stableDim (r₁ r₂ i : ℕ) : ℕ :=
  if i = 1 then r₁ + r₂ - 1 else if Even i then 0
    else BorelRank.borelRankPredicted ((i + 1) / 2) r₁ r₂

/-- A product over an injective family of degrees, as a product over the odd degrees up to `N`, when
the factors of degree above `N` are trivial. -/
theorem prod_eq_prod_odd {A : Type*} [CommMonoid A] {g : ℕ → A} {N : ℕ} (hg : ∀ i, N < i → g i = 1)
    (S : Finset ℕ) (Q : ℕ → Prop) [DecidablePred Q] (hS : ∀ i ∈ S, Q i ∧ i % 2 = 1)
    (hQ : ∀ i, 1 ≤ i → i ≤ N → Q i → i % 2 = 1 → i ∈ S) :
    ∏ i ∈ S, g i = ∏ i ∈ Icc 1 N with ¬Even i, if Q i then g i else 1 := by
  rw [← prod_filter, filter_filter]
  refine (prod_subset (fun i hi => ?_) fun i hi hi' => ?_).symm
  · obtain ⟨h₁, h₂, h₃⟩ := mem_filter.mp hi
    exact hQ i (mem_Icc.mp h₁).1 (mem_Icc.mp h₁).2 h₃ (Nat.not_even_iff.mp h₂)
  · refine hg i (Nat.lt_of_not_le fun h => hi' ?_)
    obtain ⟨h₁, h₂⟩ := hS i hi
    exact mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega, h⟩, Nat.not_even_iff.mpr h₂, h₁⟩

/-- The Poincaré series of the norm one part is that of a free graded-commutative algebra. -/
theorem isFreeSeries_normOneSeries (r₁ r₂ : ℕ) {N m : ℕ} (hN : N ≤ m) :
    IsFreeSeries (stableDim r₁ r₂) ((normOneSeries r₁ r₂ m).map (Nat.castRingHom ℤ)) N := by
  refine forall_coeff_eq_iff.mpr ?_
  rw [← Ideal.mem_span_singleton, ← Ideal.Quotient.eq]
  -- compute modulo `X ^ (N + 1)`
  set q := Ideal.Quotient.mk (Ideal.span {(X ^ (N + 1) : PowerSeries ℤ)}) with hq
  have hx : ∀ i, N < i → q X ^ i = 0 := fun i hi => by
    rw [← map_pow, hq, Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton]
    exact pow_dvd_pow X hi
  let g := fun i => 1 + q X ^ i
  have hg : ∀ i, N < i → g i = 1 := fun i hi => by simp only [g, hx i hi, add_zero]
  have e₁ := prod_eq_prod_odd hg {1} (fun i => i = 1) (by simp)
    fun i _ _ h _ => mem_singleton.mpr h
  have e₂ := prod_eq_prod_odd hg ((range m).image fun j => 4 * j + 5)
    (fun i => i ≠ 1 ∧ i % 4 = 1) (fun i hi => by
      obtain ⟨j, -, rfl⟩ := mem_image.mp hi
      omega) fun i _ _ _ _ => mem_image.mpr ⟨(i - 5) / 4, mem_range.mpr (by omega), by omega⟩
  have e₃ := prod_eq_prod_odd hg ((range m).image fun j => 2 * j + 3)
    (fun i => i ≠ 1) (fun i hi => by
      obtain ⟨j, -, rfl⟩ := mem_image.mp hi
      omega) fun i _ _ _ _ => mem_image.mpr ⟨(i - 3) / 2, mem_range.mpr (by omega), by omega⟩
  rw [prod_singleton] at e₁
  rw [prod_image fun i _ j _ h => by omega] at e₂ e₃
  have hE : (∏ i ∈ Icc 1 N with Even i, (1 - X ^ i) ^ stableDim r₁ r₂ i : PowerSeries ℤ) = 1 :=
    prod_eq_one fun i hi => by
      have h := (mem_filter.mp hi).2
      rw [stableDim, if_neg (by rintro rfl; exact absurd h (by decide)), if_pos h, pow_zero]
  have hL : q ((normOneSeries r₁ r₂ m).map (Nat.castRingHom ℤ)) =
      g 1 ^ (r₁ + r₂ - 1) * (∏ j ∈ range m, g (4 * j + 5)) ^ r₁ *
        (∏ j ∈ range m, g (2 * j + 3)) ^ r₂ := by
    simp only [normOneSeries, map_mul, map_pow, map_add, map_one, map_prod, PowerSeries.map_X, g,
      pow_one]
  rw [hE, mul_one, hL, e₁, e₂, e₃, map_prod, ← prod_pow, ← prod_pow, ← prod_pow,
    ← prod_mul_distrib, ← prod_mul_distrib]
  refine prod_congr rfl fun i hi => ?_
  have h := (mem_filter.mp hi).2
  have h' := Nat.not_even_iff.mp h
  have hgi : q (1 + X ^ i) = g i := by simp only [map_add, map_one, map_pow, g]
  rw [map_pow, hgi, stableDim, if_neg h, BorelRank.borelRankPredicted]
  by_cases h1 : i = 1
  · simp [h1]
  · by_cases h4 : i % 4 = 1
    · rw [if_neg h1, if_pos ⟨h1, h4⟩, if_pos h1, if_neg h1, if_neg (by omega), one_pow, one_mul]
      exact (pow_add _ _ _).symm
    · rw [if_neg h1, if_neg fun h => h4 h.2, if_pos h1, if_neg h1, if_pos (by omega), one_pow,
        one_pow, one_mul, one_mul]

/-- **Borel's ranks, from the series.** -/
theorem eq_stableDim_of_isFreeSeries {p : ℕ → ℕ} {r₁ r₂ N m : ℕ} (hN : N ≤ m)
    (hp : IsFreeSeries p ((normOneSeries r₁ r₂ m).map (Nat.castRingHom ℤ)) N) {i : ℕ}
    (h1 : 1 ≤ i) (hi : i ≤ N) : p i = stableDim r₁ r₂ i :=
  hp.unique (isFreeSeries_normOneSeries r₁ r₂ hN) h1 hi

/-- **Borel's ranks, from a free graded-commutative algebra.** If `H` is free graded-commutative on
the `P n`, and its graded parts have the dimensions given by `normOneSeries` up to degree `N`, then
`P i` has rank `stableDim r₁ r₂ i` for `1 ≤ i ≤ N`. -/
theorem finrank_eq_stableDim {k H : Type*} [CommRing k] [Nontrivial k] [Ring H] [Algebra k H]
    {𝒜 P : ℕ → Submodule k H} [GradedAlgebra 𝒜] (h2 : IsUnit (2 : k)) (hP : ∀ n, P n ≤ 𝒜 n)
    (h0 : P 0 = ⊥) [∀ n, Module.Free k (P n)] (h : FreeGradedCommutative.IsFreeOn P)
    {r₁ r₂ N m : ℕ} (hf : ∀ n ≤ N, Module.Finite k (P n)) (hN : N ≤ m)
    (hs : ∀ n ≤ N, Module.finrank k (𝒜 n) = coeff n (normOneSeries r₁ r₂ m)) {i : ℕ}
    (h1 : 1 ≤ i) (hi : i ≤ N) : Module.finrank k (P i) = stableDim r₁ r₂ i := by
  have h3 := (FreeGradedCommutative.isFreeSeries h2 hP h0 h hf).2
  refine eq_stableDim_of_isFreeSeries (p := fun n => Module.finrank k (P n)) hN ?_ h1 hi
  refine forall_coeff_eq_iff.mpr ?_
  have h4 := forall_coeff_eq_iff.mp h3
  have h5 := forall_coeff_eq_iff.mp fun n (hn : n ≤ N) =>
    show coeff n ((normOneSeries r₁ r₂ m).map (Nat.castRingHom ℤ)) =
      coeff n (mk fun n => (Module.finrank k (𝒜 n) : ℤ)) by
    rw [coeff_map, coeff_mk, hs n hn]; rfl
  convert dvd_add (h5.mul_right (∏ i ∈ Icc 1 N with Even i,
    (1 - X ^ i) ^ Module.finrank k (P i))) h4 using 1
  ring

theorem stableDim_one (r₁ r₂ : ℕ) : stableDim r₁ r₂ 1 = r₁ + r₂ - 1 := rfl

theorem stableDim_even (r₁ r₂ n : ℕ) : stableDim r₁ r₂ (2 * n) = 0 := by
  rw [stableDim, if_neg (by omega), if_pos (even_two_mul n)]

theorem stableDim_odd (r₁ r₂ : ℕ) {n : ℕ} (hn : 2 ≤ n) :
    stableDim r₁ r₂ (2 * n - 1) = BorelRank.borelRankPredicted n r₁ r₂ := by
  rw [stableDim, if_neg (by omega), if_neg (by rw [Nat.even_iff]; omega)]
  congr 1; omega

end LieCohomology
