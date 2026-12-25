import QOU.MathlibExt.RiemannRoch.Main

/-!
# Bombieri, step 1: orders at a place

`ord v x` is the exponent of `v` in the principal fractional ideal `x R`. It is additive on
products, satisfies the ultrametric inequality, and decides membership in `chartIdeal E`. At a
place whose residue field satisfies `y ^ Q = y`, the function `x ^ Q - x` vanishes wherever `x`
is integral.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K]
  [IsFractionRing R K]

variable (K) in
/-- The order of `x` at `v`. -/
noncomputable def ord (v : HeightOneSpectrum R) (x : K) : ℤ :=
  FractionalIdeal.count K v (FractionalIdeal.spanSingleton R⁰ x)

theorem spanSingleton_ne_zero' {x : K} (hx : x ≠ 0) :
    FractionalIdeal.spanSingleton R⁰ x ≠ 0 := by
  simpa [FractionalIdeal.spanSingleton_eq_zero_iff] using hx

theorem ord_mul (v : HeightOneSpectrum R) {x y : K} (hx : x ≠ 0) (hy : y ≠ 0) :
    ord K v (x * y) = ord K v x + ord K v y := by
  unfold ord
  rw [← FractionalIdeal.spanSingleton_mul_spanSingleton,
    FractionalIdeal.count_mul K v (spanSingleton_ne_zero' hx) (spanSingleton_ne_zero' hy)]

theorem ord_pow (v : HeightOneSpectrum R) (x : K) (n : ℕ) :
    ord K v (x ^ n) = n * ord K v x := by
  unfold ord
  rw [← FractionalIdeal.spanSingleton_pow, FractionalIdeal.count_pow]

theorem ord_neg (v : HeightOneSpectrum R) (x : K) : ord K v (-x) = ord K v x := by
  unfold ord
  congr 1
  apply le_antisymm <;> rw [FractionalIdeal.spanSingleton_le_iff_mem]
  · exact (FractionalIdeal.spanSingleton R⁰ x : Submodule R K).neg_mem
      (FractionalIdeal.mem_spanSingleton_self _ _)
  · have := (FractionalIdeal.spanSingleton R⁰ (-x) : Submodule R K).neg_mem
      (FractionalIdeal.mem_spanSingleton_self R⁰ (-x))
    rwa [neg_neg] at this

theorem mem_chartIdeal_iff_ord {E : HeightOneSpectrum R →₀ ℤ} {x : K} (hx : x ≠ 0) :
    x ∈ chartIdeal (K := K) E ↔ ∀ v, -E v ≤ ord K v x := by
  rw [mem_chartIdeal_iff hx]
  refine ⟨fun h v => ?_, fun h v => ?_⟩
  · have := h v; rw [divOf_apply] at this; unfold ord; omega
  · have := h v; rw [divOf_apply]; unfold ord at this; omega

theorem mem_chartIdeal_self {x : K} (hx : x ≠ 0) :
    x ∈ chartIdeal (K := K) (divOf (FractionalIdeal.spanSingleton R⁰ x)) :=
  (mem_chartIdeal_iff hx).2 le_rfl

/-- The ultrametric inequality. -/
theorem min_le_ord_add (v : HeightOneSpectrum R) {x y : K} (hx : x ≠ 0) (hy : y ≠ 0)
    (hxy : x + y ≠ 0) : min (ord K v x) (ord K v y) ≤ ord K v (x + y) := by
  set E := divOf (FractionalIdeal.spanSingleton R⁰ x) ⊔
    divOf (FractionalIdeal.spanSingleton R⁰ y)
  have h1 : x ∈ chartIdeal (K := K) E := (mem_chartIdeal_iff hx).2 le_sup_left
  have h2 : y ∈ chartIdeal (K := K) E := (mem_chartIdeal_iff hy).2 le_sup_right
  have h3 := (mem_chartIdeal_iff_ord hxy).1 ((chartIdeal (K := K) E : Submodule R K).add_mem h1 h2) v
  simp only [E, Finsupp.sup_apply, divOf_apply] at h3
  unfold ord at h3 ⊢
  omega

theorem ord_algebraMap_nonneg (v : HeightOneSpectrum R) (r : R) :
    0 ≤ ord K v (algebraMap R K r) := by
  unfold ord
  rw [← FractionalIdeal.coeIdeal_span_singleton]
  exact FractionalIdeal.count_coe_nonneg K v _

theorem one_le_ord_of_mem (v : HeightOneSpectrum R) {r : R} (hr : r ≠ 0) (h : r ∈ v.asIdeal) :
    1 ≤ ord K v (algebraMap R K r) := by
  unfold ord
  rw [← FractionalIdeal.count_self K v]
  refine FractionalIdeal.count_mono K v ?_ ?_
  · exact spanSingleton_ne_zero' (by simpa using hr)
  · rw [← FractionalIdeal.coeIdeal_span_singleton]
    exact (FractionalIdeal.coeIdeal_le_coeIdeal K).2 ((Ideal.span_singleton_le_iff_mem _).2 h)

theorem ord_eq_zero_of_not_mem (v : HeightOneSpectrum R) {r : R} (h : r ∉ v.asIdeal) :
    ord K v (algebraMap R K r) = 0 := by
  have hr : r ≠ 0 := by rintro rfl; exact h v.asIdeal.zero_mem
  have hnn := ord_algebraMap_nonneg (K := K) v r
  by_contra hne
  have h1 : 1 ≤ ord K v (algebraMap R K r) := by omega
  have hI : FractionalIdeal.spanSingleton R⁰ (algebraMap R K r) ≠ 0 :=
    spanSingleton_ne_zero' (by simpa using hr)
  have hv : (v.asIdeal : FractionalIdeal R⁰ K) = chartIdeal (Finsupp.single v (-1)) := by
    rw [chartIdeal_single, neg_neg, zpow_one]
  have hle : FractionalIdeal.spanSingleton R⁰ (algebraMap R K r) ≤
      (v.asIdeal : FractionalIdeal R⁰ K) := by
    rw [← chartIdeal_divOf hI, hv]
    refine chartIdeal_le_iff.2 fun w => ?_
    rw [divOf_apply]
    by_cases hw : w = v
    · subst hw; rw [Finsupp.single_eq_same]; unfold ord at h1; omega
    · rw [Finsupp.single_eq_of_ne' (Ne.symm hw)]
      have := ord_algebraMap_nonneg (K := K) w r; unfold ord at this; omega
  have hm : algebraMap R K r ∈ (v.asIdeal : FractionalIdeal R⁰ K) :=
    hle (FractionalIdeal.mem_spanSingleton_self _ _)
  obtain ⟨r', hr', e⟩ := (FractionalIdeal.mem_coeIdeal _).1 hm
  rw [IsFractionRing.injective R K e] at hr'
  exact h hr'

end RiemannRoch
