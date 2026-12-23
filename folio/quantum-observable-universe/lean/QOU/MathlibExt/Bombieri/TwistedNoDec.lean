import QOU.MathlibExt.Bombieri.Twisted
import Mathlib.Algebra.BigOperators.Group.Finset.Indicator

/-!
# Bombieri's twisted bound with no decidable equality of places

The same statements as `chart_sum_le_w`, `chart_sum_le_w'`, `count_zeros_w` and
`bombieri_twisted`, without `[DecidableEq (HeightOneSpectrum R)]`. The degree sum over the
support of a divisor is compared with a sum over a finite set `T ⊇ support ∪ S`, built with
`Set.Finite.toFinset`, of the indicator of `S`; no union or difference of finsets is formed.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {k : Type*} [Field k] [Fintype k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

/-- `chart_sum_le_w` with no decidable equality of places. -/
theorem chart_sum_le_w_nd {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
    [∀ v : HeightOneSpectrum R, FiniteDimensional k (R ⧸ v.asIdeal)]
    (E : HeightOneSpectrum R →₀ ℤ) (S : Finset (HeightOneSpectrum R)) (a : ℤ)
    (hS : ∀ v ∈ S, E v ≤ -a) (hrest : ∀ v ∉ S, E v ≤ 0) :
    (E.sum fun v n => n * (primeDeg k v : ℤ)) ≤ -a * ∑ v ∈ S, (primeDeg k v : ℤ) := by
  set T : Finset (HeightOneSpectrum R) :=
    (E.support.finite_toSet.union S.finite_toSet).toFinset
  have hET : E.support ⊆ T := fun v hv => by
    rw [Set.Finite.mem_toFinset]; exact Or.inl hv
  have hST : S ⊆ T := fun v hv => by
    rw [Set.Finite.mem_toFinset]; exact Or.inr hv
  rw [Finsupp.sum_of_support_subset E hET _ (by simp), Finset.mul_sum,
    ← Finset.sum_indicator_subset (fun v => -a * (primeDeg k v : ℤ)) hST]
  refine Finset.sum_le_sum fun v _ => ?_
  by_cases hv : v ∈ S
  · rw [Set.indicator_of_mem (Finset.mem_coe.2 hv)]
    exact mul_le_mul_of_nonneg_right (hS v hv) (by positivity)
  · rw [Set.indicator_of_notMem (fun h => hv (Finset.mem_coe.1 h))]
    exact mul_nonpos_of_nonpos_of_nonneg (hrest v hv) (by positivity)

/-- `chart_sum_le_w'` with no decidable equality of places. -/
theorem chart_sum_le_w'_nd {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
    [∀ v : HeightOneSpectrum R, FiniteDimensional k (R ⧸ v.asIdeal)]
    (E : HeightOneSpectrum R →₀ ℤ) (S : Finset (HeightOneSpectrum R)) (a b : ℤ)
    (P : HeightOneSpectrum R) (hP : P ∉ S) (hPdeg : primeDeg k P = 1) (hEP : E P ≤ b)
    (hS : ∀ v ∈ S, E v ≤ -a) (hrest : ∀ v ∉ S, v ≠ P → E v ≤ 0) :
    (E.sum fun v n => n * (primeDeg k v : ℤ)) ≤ b - a * ∑ v ∈ S, (primeDeg k v : ℤ) := by
  have e : E = (E - Finsupp.single P (E P)) + Finsupp.single P (E P) := by abel
  rw [e, Finsupp.sum_add_index' (by simp) (fun _ _ _ => add_mul _ _ _), Finsupp.sum_single_index
    (by simp), hPdeg]
  have := chart_sum_le_w_nd (k := k) (E - Finsupp.single P (E P)) S a (fun v hv => by
      have hvP : v ≠ P := fun h => hP (h ▸ hv)
      simp [Finsupp.single_eq_of_ne' (Ne.symm hvP), hS v hv]) (fun v hv => by
      by_cases hvP : v = P
      · subst hvP; simp
      · simp [Finsupp.single_eq_of_ne' (Ne.symm hvP), hrest v hv hvP])
  push_cast
  linarith

/-- `count_zeros_w` with no decidable equality of places. -/
theorem count_zeros_w_nd (g : ℕ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F (1 - g) D)
    (P₀ : HeightOneSpectrum R₁) (hP₀ : primeDeg k P₀ = 1) (a : ℤ) (M : ℕ)
    (S₁ : Finset (HeightOneSpectrum R₁)) (S₂ : Finset (HeightOneSpectrum R₂)) (hP : P₀ ∉ S₁)
    {f : F} (hf0 : f ≠ 0) (hfL : f ∈ L k F (pt R₂ P₀ M))
    (hz1 : ∀ v ∈ S₁, a ≤ ord F v f) (hz2 : ∀ w ∈ S₂, a ≤ ord F w f) :
    a * ((∑ v ∈ S₁, (primeDeg k v : ℤ)) + ∑ w ∈ S₂, (primeDeg k w : ℤ)) ≤ M := by
  obtain ⟨hpole1, hpoleP⟩ := (mem_U₁_pt_iff P₀ M hf0).1 hfL.1
  have hpole2 : ∀ w : HeightOneSpectrum R₂, 0 ≤ ord F w f := by
    intro w
    have := (mem_chartIdeal_iff_ord (R := R₂) (E := 0) hf0).1 hfL.2 w
    simpa using this
  have hdeg := deg_pdiv_of (1 - (g : ℤ)) hf0 0 (hχ 0) (hχ _)
  have hE1 : ∀ v, (pdiv R₁ R₂ f).1 v = -ord F v f := fun v => divOf_apply _ v
  have hE2 : ∀ w, (pdiv R₁ R₂ f).2 w = -ord F w f := fun w => divOf_apply _ w
  have b1 := chart_sum_le_w'_nd (k := k) (pdiv R₁ R₂ f).1 S₁ a M P₀ hP hP₀
    (by rw [hE1]; linarith)
    (fun v hv => by rw [hE1]; linarith [hz1 v hv])
    (fun v _ hvP => by rw [hE1]; linarith [hpole1 v hvP])
  have b2 := chart_sum_le_w_nd (k := k) (pdiv R₁ R₂ f).2 S₂ a
    (fun w hw => by rw [hE2]; linarith [hz2 w hw])
    (fun w _ => by rw [hE2]; linarith [hpole2 w])
  unfold deg at hdeg
  linarith

/-- **Bombieri's bound, twisted and weighted by degree**, with no decidable equality of
places. -/
theorem bombieri_twisted_nd (g : ℕ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F (1 - g) D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P₀ : HeightOneSpectrum R₁)
    (hP₀ : primeDeg k P₀ = 1) (q₀ : ℕ) (hq₀ : (g + 1) ^ 2 < q₀)
    (hfrob : ∀ a b : F, (a + b) ^ q₀ = a ^ q₀ + b ^ q₀) (τ : F →ₗ[k] F)
    (B' : Divisor R₁ R₂) (hB'deg : deg k B' = (q₀ + 2 * g : ℕ))
    (hτ : ∀ y ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ)), τ y ∈ L k F B')
    (S₁ : Finset (HeightOneSpectrum R₁)) (S₂ : Finset (HeightOneSpectrum R₂)) (hP : P₀ ∉ S₁)
    (hS₁ : ∀ v ∈ S₁, ∀ y ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ)),
      y ^ (q₀ ^ 2) - τ y ≠ 0 → 1 ≤ ord F v (y ^ (q₀ ^ 2) - τ y))
    (hS₂ : ∀ w ∈ S₂, ∀ y ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ)),
      y ^ (q₀ ^ 2) - τ y ≠ 0 → 1 ≤ ord F w (y ^ (q₀ ^ 2) - τ y)) :
    (∑ v ∈ S₁, (primeDeg k v : ℤ)) + (∑ w ∈ S₂, (primeDeg k w : ℤ)) + 1 ≤
      q₀ ^ 2 + (2 * g + 1) * q₀ := by
  have hq₀1 : 1 ≤ q₀ := by nlinarith
  obtain ⟨J, u, y, hJm, hord, huL, hyL, hy0, hrel⟩ :=
    exists_relation_twisted g hχ hL0 P₀ hP₀ q₀ hq₀ τ B' hB'deg hτ
  obtain ⟨f, hf0, hfL, hz1, hz2⟩ := aux_function_twisted g P₀ q₀ hq₀1 hfrob τ J u y hJm hord
    huL hyL hy0 hrel S₁ S₂ hP hS₁ hS₂
  have key := count_zeros_w_nd g hχ P₀ hP₀ q₀ _ S₁ S₂ hP hf0 hfL hz1 hz2
  have hmZ : ((q₀ - 1 : ℕ) : ℤ) = q₀ - 1 := by omega
  have hq₀pos : (0 : ℤ) < q₀ := by exact_mod_cast hq₀1
  push_cast [hmZ] at key
  have h2 := le_of_mul_le_mul_left (a := (q₀ : ℤ))
    (b := (∑ v ∈ S₁, (primeDeg k v : ℤ)) + ∑ w ∈ S₂, (primeDeg k w : ℤ))
    (c := q₀ - 1 + q₀ * (q₀ + 2 * g)) (by linarith) hq₀pos
  nlinarith

end RiemannRoch
