import QOU.MathlibExt.RiemannRoch.Bases

/-!
# Riemann–Roch: `H¹(0)` is finite-dimensional

Every element of `F` is, up to `R₁ + R₂`, a `k`-combination of the finitely many elements
`X ^ d • X ^ (-N) • eᵢ` with `d < N`, where `eᵢ` is the affine basis and `N` bounds the
degrees of its coordinates in the basis at infinity.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- The degree bound `N ≥ 1` for the affine basis in the basis at infinity. -/
noncomputable def degBound : ℕ :=
  1 + ∑ i, ∑ j, ((B₂ k F).repr (B₁ k F i) j).intDegree.toNat

theorem degLE_degBound (i j) : RatFunc.DegLE (degBound k F) ((B₂ k F).repr (B₁ k F i) j) :=
  degLE_of_toNat_le k _ (le_trans (Finset.single_le_sum (f := fun j =>
      ((B₂ k F).repr (B₁ k F i) j).intDegree.toNat) (fun _ _ => Nat.zero_le _)
      (Finset.mem_univ j))
    (le_trans (Finset.single_le_sum (f := fun i => ∑ j, ((B₂ k F).repr (B₁ k F i) j).intDegree.toNat)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)) (Nat.le_add_left _ _)))

/-- `X ^ (-N) • eᵢ` lies in the chart at infinity. -/
theorem exists_chart₂_eq (i) : ∃ w : chart₂ k F,
    algebraMap (chart₂ k F) F w = ((RatFunc.X : RatFunc k) ^ degBound k F)⁻¹ • B₁ k F i := by
  refine exists_algebraMap_eq_of_repr (K := RatFunc k) (b₂ k F) _ fun j => ?_
  rw [map_smul, Finsupp.smul_apply, smul_eq_mul, mul_comm, ← div_eq_mul_inv]
  exact ⟨⟨_, degLE_degBound k F i j⟩, rfl⟩

theorem smul_mem_U₁_zero (p : k[X]) (y : chart₁ k F) :
    algebraMap k[X] (RatFunc k) p • algebraMap (chart₁ k F) F y ∈
      U₁ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) := by
  rw [mem_U₁_zero]
  refine ⟨p • y, ?_⟩
  rw [Algebra.smul_def, Algebra.smul_def, map_mul, ← IsScalarTower.algebraMap_apply,
    ← IsScalarTower.algebraMap_apply]

theorem smul_mem_U₂_zero (t : RatFunc k) (ht : t ∈ RatFunc.inftyRing k) (y : chart₂ k F) :
    (t • (algebraMap (chart₂ k F) F y : F) : F) ∈ U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) := by
  rw [mem_U₂_zero]
  refine ⟨(⟨t, ht⟩ : RatFunc.inftyRing k) • y, ?_⟩
  rw [Algebra.smul_def (⟨t, ht⟩ : RatFunc.inftyRing k) y, Algebra.smul_def t, map_mul]
  rfl

theorem mem_inftyRing_of (t : RatFunc k) (ht : t = 0 ∨ t.intDegree < 0) :
    t ∈ RatFunc.inftyRing k := by
  rw [RatFunc.mem_inftyRing]
  rcases ht with rfl | ht
  · rw [RatFunc.intDegree_zero]
  · omega

/-- **`H¹(0)` is finite-dimensional.** -/
theorem finiteDimensional_H1_zero :
    FiniteDimensional k (H1 k F (0 : Divisor (chart₁ k F) (chart₂ k F))) := by
  set N := degBound k F with hNdef
  have hN : 0 < N := by rw [hNdef, degBound]; omega
  have hXN : ((RatFunc.X : RatFunc k) ^ N) ≠ 0 := pow_ne_zero _ RatFunc.X_ne_zero
  choose w hw using exists_chart₂_eq k F
  set W := U₁ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ⊔
    U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F))
  let Ψ : (Module.Free.ChooseBasisIndex k[X] (chart₁ k F) × Fin N → k) →ₗ[k] F :=
    { toFun := fun c => ∑ q, c q • ((RatFunc.X : RatFunc k) ^ (q.2 : ℕ) •
        algebraMap (chart₂ k F) F (w q.1))
      map_add' := fun c c' => by simp [add_smul, Finset.sum_add_distrib]
      map_smul' := fun a c => by simp [Finset.smul_sum, smul_smul] }
  refine Module.Finite.of_surjective (W.mkQ ∘ₗ Ψ) fun q => ?_
  obtain ⟨f, rfl⟩ := Submodule.mkQ_surjective _ q
  choose p hp using fun i => RatFunc.exists_poly_add ((B₁ k F).repr f i)
  set r := fun i => (B₁ k F).repr f i - algebraMap k[X] (RatFunc k) (p i) with hr
  choose s hs using fun i => RatFunc.exists_poly_add ((RatFunc.X : RatFunc k) ^ N * r i)
  set t := fun i => (RatFunc.X : RatFunc k) ^ N * r i - algebraMap k[X] (RatFunc k) (s i)
    with ht
  have hu : ∀ i, (RatFunc.X : RatFunc k) ^ N * r i = 0 ∨
      ((RatFunc.X : RatFunc k) ^ N * r i).intDegree < N := by
    intro i
    rcases hp i with h | h
    · left; simp [hr, h]
    · by_cases h0 : r i = 0
      · left; rw [h0, mul_zero]
      right
      rw [RatFunc.intDegree_mul hXN h0, RatFunc.intDegree_X_pow]
      have h' : (r i).intDegree < 0 := h
      omega
  have hsdeg : ∀ i, s i = 0 ∨ (s i).natDegree < N := fun i =>
    natDegree_lt_of_sub k _ (t i) (s i) (by simp only [ht]; ring) (hu i) (hs i) hN
  have hpoly : ∀ i, ∑ d : Fin N, (s i).coeff d • (RatFunc.X : RatFunc k) ^ (d : ℕ) =
      algebraMap k[X] (RatFunc k) (s i) := by
    intro i
    have hlt : (s i).natDegree < N := by
      rcases hsdeg i with h | h
      · rw [h, natDegree_zero]; exact hN
      · exact h
    conv_rhs => rw [(s i).as_sum_range' N hlt]
    rw [map_sum, ← Fin.sum_univ_eq_sum_range]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [← C_mul_X_pow_eq_monomial, map_mul, map_pow, RatFunc.algebraMap_C, RatFunc.algebraMap_X,
      Algebra.smul_def, RatFunc.algebraMap_eq_C]
  have hΨ : Ψ (fun q => (s q.1).coeff q.2) =
      ∑ i, algebraMap k[X] (RatFunc k) (s i) • algebraMap (chart₂ k F) F (w i) := by
    change ∑ q, _ • _ = _
    rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← hpoly i, Finset.sum_smul]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [smul_assoc]
  have hkey : ∀ i, (B₁ k F).repr f i • B₁ k F i -
      algebraMap k[X] (RatFunc k) (s i) • algebraMap (chart₂ k F) F (w i) =
      algebraMap k[X] (RatFunc k) (p i) • B₁ k F i + t i • algebraMap (chart₂ k F) F (w i) := by
    intro i
    rw [hw, smul_smul, smul_smul, ← sub_smul, ← add_smul]
    congr 1
    simp only [ht, hr, ← hNdef]
    linear_combination (-(((B₁ k F).repr f) i - (algebraMap k[X] (RatFunc k)) (p i))) *
      mul_inv_cancel₀ hXN
  refine ⟨fun q => (s q.1).coeff q.2, ?_⟩
  change W.mkQ (Ψ _) = W.mkQ f
  rw [Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq, hΨ]
  rw [← W.neg_mem_iff, neg_sub]
  conv => arg 2; rw [← (B₁ k F).sum_repr f]
  rw [← Finset.sum_sub_distrib]
  refine Submodule.sum_mem _ fun i _ => ?_
  rw [hkey]
  refine Submodule.add_mem _ (Submodule.mem_sup_left ?_) (Submodule.mem_sup_right ?_)
  · rw [Module.Basis.localizationLocalization_apply]
    exact smul_mem_U₁_zero k F _ _
  · exact smul_mem_U₂_zero k F _ (mem_inftyRing_of k (t i) (hs i)) _

end RiemannRoch

namespace RiemannRoch

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **Riemann's theorem (Euler-characteristic form).** For a finite separable extension `F`
of `k(x)` and every divisor `D` on its two charts, `L(D)` and `H¹(D)` are finite-dimensional
and `dim L(D) - dim H¹(D) = deg D + dim L(0) - dim H¹(0)`. -/
theorem riemann (D : Divisor (chart₁ k F) (chart₂ k F)) :
    EulerChar k F ((Module.finrank k (L k F (0 : Divisor (chart₁ k F) (chart₂ k F))) : ℤ) -
      Module.finrank k (H1 k F (0 : Divisor (chart₁ k F) (chart₂ k F)))) D := by
  refine eulerChar _ ?_ D
  haveI := finiteDimensional_L_zero k F
  haveI := finiteDimensional_H1_zero k F
  refine ⟨inferInstance, inferInstance, ?_⟩
  have : deg k (0 : Divisor (chart₁ k F) (chart₂ k F)) = 0 := by simp [deg]
  rw [this, zero_add]

end RiemannRoch
