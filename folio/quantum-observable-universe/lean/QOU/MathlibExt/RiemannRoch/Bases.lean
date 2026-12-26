import QOU.MathlibExt.RiemannRoch.Charts
import QOU.MathlibExt.RiemannRoch.DegreeBound

/-!
# Riemann–Roch: `L(0)` and `H¹(0)` are finite-dimensional

Both charts are free of the same rank `n = [F : k(x)]` over their base rings, and their bases
are `k(x)`-bases of `F`. Comparing coordinates in the two bases bounds the degrees that can
occur: this makes `R₁ ∩ R₂` and `F / (R₁ + R₂)` finite-dimensional over `k`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

section general

variable {A K C L : Type*} [CommRing A] [IsDomain A] [Field K] [CommRing C] [Field L]
  [Algebra A K] [IsFractionRing A K] [Algebra A C] [Algebra C L] [Algebra K L] [Algebra A L]
  [IsScalarTower A K L] [IsScalarTower A C L]
  [IsLocalization (Algebra.algebraMapSubmonoid C A⁰) L]

theorem exists_algebraMap_eq_of_repr {ι : Type*} [Fintype ι] (b : Module.Basis ι A C) (f : L)
    (h : ∀ i, ∃ a : A, (b.localizationLocalization K A⁰ L).repr f i = algebraMap A K a) :
    ∃ c : C, algebraMap C L c = f := by
  choose a ha using h
  refine ⟨∑ i, a i • b i, ?_⟩
  conv_rhs => rw [← (b.localizationLocalization K A⁰ L).sum_repr f]
  rw [map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [ha, Module.Basis.localizationLocalization_apply, algebraMap_smul, Algebra.smul_def,
    Algebra.smul_def, map_mul, ← IsScalarTower.algebraMap_apply]

end general

section charts

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

theorem mem_U₁_zero {f : F} :
    f ∈ U₁ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ↔
      ∃ y : chart₁ k F, algebraMap (chart₁ k F) F y = f := by
  simp only [U₁, Prod.fst_zero, chartIdeal, Finsupp.prod_zero_index, Submodule.restrictScalars_mem,
    FractionalIdeal.coe_one, Submodule.mem_one]

theorem mem_U₂_zero {f : F} :
    f ∈ U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ↔
      ∃ y : chart₂ k F, algebraMap (chart₂ k F) F y = f := by
  simp only [U₂, Prod.snd_zero, chartIdeal, Finsupp.prod_zero_index, Submodule.restrictScalars_mem,
    FractionalIdeal.coe_one, Submodule.mem_one]

instance : Module.IsTorsionFree k[X] F := Module.IsTorsionFree.trans_faithfulSMul k[X] (RatFunc k) F

instance : Module.IsTorsionFree (RatFunc.inftyRing k) F :=
  Module.IsTorsionFree.trans_faithfulSMul (RatFunc.inftyRing k) (RatFunc k) F

instance : Module.IsTorsionFree k[X] (chart₁ k F) := IsIntegralClosure.isTorsionFree k[X] F

set_option synthInstance.maxHeartbeats 100000 in
instance : Module.IsTorsionFree (RatFunc.inftyRing k) (chart₂ k F) :=
  (IsIntegralClosure.isTorsionFree (RatFunc.inftyRing k) F :
    Module.IsTorsionFree (RatFunc.inftyRing k) (chart₂ k F))

instance : Module.Free k[X] (chart₁ k F) := Module.free_of_finite_type_torsion_free'

instance : Module.Free (RatFunc.inftyRing k) (chart₂ k F) := Module.free_of_finite_type_torsion_free'

instance : IsLocalization (Algebra.algebraMapSubmonoid (chart₁ k F) k[X]⁰) F :=
  IsIntegralClosure.isLocalization k[X] (RatFunc k) F (chart₁ k F)

instance : IsLocalization (Algebra.algebraMapSubmonoid (chart₂ k F) (RatFunc.inftyRing k)⁰) F :=
  IsIntegralClosure.isLocalization (RatFunc.inftyRing k) (RatFunc k) F (chart₂ k F)

/-- The basis of the affine chart over `k[x]`. -/
noncomputable abbrev b₁ := Module.Free.chooseBasis k[X] (chart₁ k F)

/-- The basis of the chart at infinity over `inftyRing k`. -/
noncomputable abbrev b₂ := Module.Free.chooseBasis (RatFunc.inftyRing k) (chart₂ k F)

/-- The affine chart's basis, as a `k(x)`-basis of `F`. -/
noncomputable abbrev B₁ := (b₁ k F).localizationLocalization (RatFunc k) k[X]⁰ F

/-- The basis of the chart at infinity, as a `k(x)`-basis of `F`. -/
noncomputable abbrev B₂ := (b₂ k F).localizationLocalization (RatFunc k) (RatFunc.inftyRing k)⁰ F

theorem degLE_of_toNat_le (r : RatFunc k) {M : ℕ} (h : r.intDegree.toNat ≤ M) :
    RatFunc.DegLE M r := by
  unfold RatFunc.DegLE
  rw [RatFunc.mem_inftyRing]
  by_cases hr : r = 0
  · simp [hr, RatFunc.intDegree_zero]
  rw [div_eq_mul_inv, RatFunc.intDegree_mul hr (inv_ne_zero (pow_ne_zero _ RatFunc.X_ne_zero)),
    RatFunc.intDegree_inv, RatFunc.intDegree_X_pow]
  omega

theorem degLE_sum {ι : Type*} (s : Finset ι) (h m : ι → RatFunc k) {M : ℕ}
    (hh : ∀ j ∈ s, h j ∈ RatFunc.inftyRing k) (hm : ∀ j ∈ s, RatFunc.DegLE M (m j)) :
    RatFunc.DegLE M (∑ j ∈ s, h j * m j) := by
  unfold RatFunc.DegLE at *
  rw [div_eq_mul_inv, Finset.sum_mul]
  exact Subalgebra.sum_mem _ fun j hj => by
    rw [mul_assoc, ← div_eq_mul_inv]; exact Subalgebra.mul_mem _ (hh j hj) (hm j hj)

/-- **`L(0)` is finite-dimensional.** -/
theorem finiteDimensional_L_zero :
    FiniteDimensional k (L k F (0 : Divisor (chart₁ k F) (chart₂ k F))) := by
  set M : ℕ := ∑ i, ∑ j, ((B₁ k F).repr (B₂ k F j) i).intDegree.toNat
  have hM : ∀ i j, RatFunc.DegLE M ((B₁ k F).repr (B₂ k F j) i) := fun i j =>
    degLE_of_toNat_le k _ (le_trans (Finset.single_le_sum (f := fun j =>
        ((B₁ k F).repr (B₂ k F j) i).intDegree.toNat) (fun _ _ => Nat.zero_le _)
        (Finset.mem_univ j))
      (Finset.single_le_sum (f := fun i => ∑ j, ((B₁ k F).repr (B₂ k F j) i).intDegree.toNat)
        (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)))
  let Φ : (Module.Free.ChooseBasisIndex k[X] (chart₁ k F) × Fin (M + 1) → k) →ₗ[k] F :=
    { toFun := fun c => ∑ p, c p • ((RatFunc.X : RatFunc k) ^ (p.2 : ℕ) • B₁ k F p.1)
      map_add' := fun c c' => by simp [add_smul, Finset.sum_add_distrib]
      map_smul' := fun a c => by simp [Finset.smul_sum, smul_smul] }
  refine Submodule.finiteDimensional_of_le (S₂ := LinearMap.range Φ) ?_
  intro f hf
  obtain ⟨⟨y, rfl⟩, ⟨z, hz⟩⟩ := And.intro ((mem_U₁_zero k F).1 hf.1) ((mem_U₂_zero k F).1 hf.2)
  -- the coordinates `p i` of `y` in the affine basis have degree `≤ M`
  have hdeg : ∀ i, ((b₁ k F).repr y i).natDegree ≤ M ∨ (b₁ k F).repr y i = 0 := by
    intro i
    rw [← RatFunc.degLE_poly, ← Module.Basis.localizationLocalization_repr_algebraMap
      (RatFunc k) k[X]⁰ F]
    rw [← hz]
    conv => arg 2; rw [← (B₂ k F).sum_repr (algebraMap (chart₂ k F) F z)]
    rw [map_sum, Finsupp.coe_finset_sum, Finset.sum_apply]
    simp only [map_smul, Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul]
    refine degLE_sum k _ _ _ (fun j _ => ?_) (fun j _ => hM i j)
    rw [Module.Basis.localizationLocalization_repr_algebraMap]
    exact ((b₂ k F).repr z j).2
  refine ⟨fun p => ((b₁ k F).repr y p.1).coeff p.2, ?_⟩
  have hpoly : ∀ i, ∑ d : Fin (M + 1), ((b₁ k F).repr y i).coeff d • (RatFunc.X : RatFunc k) ^ (d : ℕ) =
      algebraMap k[X] (RatFunc k) ((b₁ k F).repr y i) := by
    intro i
    have hlt : ((b₁ k F).repr y i).natDegree < M + 1 := by
      rcases hdeg i with h | h
      · omega
      · rw [h, natDegree_zero]; omega
    conv_rhs => rw [((b₁ k F).repr y i).as_sum_range' (M + 1) hlt]
    rw [map_sum, ← Fin.sum_univ_eq_sum_range]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [← C_mul_X_pow_eq_monomial, map_mul, map_pow, RatFunc.algebraMap_C, RatFunc.algebraMap_X,
      Algebra.smul_def, RatFunc.algebraMap_eq_C]
  change ∑ p, _ • _ = _
  rw [Fintype.sum_prod_type]
  conv_rhs => rw [← (B₁ k F).sum_repr (algebraMap (chart₁ k F) F y)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Module.Basis.localizationLocalization_repr_algebraMap, ← hpoly i, Finset.sum_smul]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [smul_assoc]

omit [Algebra k F] [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F]
  [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F] in
theorem natDegree_lt_of_sub {N : ℕ} (u t : RatFunc k) (s : k[X])
    (hs : algebraMap k[X] (RatFunc k) s = u - t) (hu : u = 0 ∨ u.intDegree < N)
    (ht : t = 0 ∨ t.intDegree < 0) (hN : 0 < N) : s = 0 ∨ s.natDegree < N := by
  by_cases hs0 : s = 0
  · exact Or.inl hs0
  right
  have hsd := RatFunc.intDegree_algebraMap (p := s)
  rw [hs] at hsd
  have hne : u - t ≠ 0 := by rw [← hs]; simpa using hs0
  rcases ht with rfl | ht
  · rw [sub_zero] at hsd hne
    rcases hu with rfl | hu
    · exact absurd rfl hne
    · omega
  · have ht0 : -t ≠ 0 := by
      intro h; rw [neg_eq_zero] at h; rw [h, RatFunc.intDegree_zero] at ht; omega
    have := RatFunc.intDegree_add_le ht0 (by rwa [← sub_eq_add_neg])
    rw [← sub_eq_add_neg, RatFunc.intDegree_neg] at this
    rcases hu with rfl | hu
    · rw [RatFunc.intDegree_zero] at this; omega
    · omega

end charts

end RiemannRoch
