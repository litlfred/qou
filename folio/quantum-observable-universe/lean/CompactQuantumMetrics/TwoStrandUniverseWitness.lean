import MathlibExt.QuantumSpaceNoetherian
import QOU.Core.FlavouredObservableUniverseWitness
import CompactQuantumMetrics.TwoStrandUniverse

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# CompactQuantumMetrics.TwoStrandUniverseWitness — a model with two fundamental strands

The universe `qFaithfulQOU` has a strand `V` with two weights and a strand `W` with three weights on
the `A₂` colour plane. Both are fundamental strands. The volume form of `W` is the determinant of
three colour vectors, and its coform is the alternating tensor. The first derivatives of the coform
are the three commutators of the letters, so the second vacuum ring is a quotient of the polynomial
ring in three variables, which is Noetherian.
-/

universe w

namespace QOU.TwoStrandWitness

open CategoryTheory MonoidalCategory TensorProduct
open QOU.QFaithfulWitness QOU.QFaithfulWitness.CartanCat QOU.FlavouredWitness QOU.FreeFin
open _root_.MathlibExt _root_.MathlibExt.CriticalPoint

variable {R : Type w} [CommRing R]

/-- The alternating tensor in three letters. -/
noncomputable def altT : ((Fin 3 → R) ⊗[R] (Fin 3 → R)) ⊗[R] (Fin 3 → R) :=
  (eb 0 ⊗ₜ eb 1) ⊗ₜ eb 2 - (eb 0 ⊗ₜ eb 2) ⊗ₜ eb 1 + ((eb 1 ⊗ₜ eb 2) ⊗ₜ eb 0
    - (eb 1 ⊗ₜ eb 0) ⊗ₜ eb 2) + ((eb 2 ⊗ₜ eb 0) ⊗ₜ eb 1 - (eb 2 ⊗ₜ eb 1) ⊗ₜ eb 0)

/-- The product of two vectors of weights `a` and `b` has weight `a + b`. -/
theorem proj_tmul {u : Rˣ} (X Y : CartanCat R u) (a b : Wt) (x : X.V.obj) (y : Y.V.obj)
    (hx : (X.wtProj a).hom x = x) (hy : (Y.wtProj b).hom y = y) :
    ((X ⊗ Y).wtProj (a + b)).hom (x ⊗ₜ[R] y) = x ⊗ₜ[R] y := by
  change (tensorProj X Y (a + b)).hom (x ⊗ₜ[R] y) = _
  rw [tensorProj_superset X Y (insert a X.supp) (insert b Y.supp) (Finset.subset_insert _ _)
    (Finset.subset_insert _ _)]
  simp only [ff_hom_sum, LinearMap.sum_apply]
  have key : ∀ a' b' : Wt, (if a' + b' = a + b then (X.wtProj a' ⊗ₘ Y.wtProj b') else 0).hom
      (x ⊗ₜ[R] y) = if a' = a ∧ b' = b then x ⊗ₜ[R] y else 0 := by
    intro a' b'
    have h1 : (X.wtProj a' ⊗ₘ Y.wtProj b').hom (x ⊗ₜ[R] y) =
        (X.wtProj a').hom x ⊗ₜ[R] (Y.wtProj b').hom y := rfl
    by_cases hab : a' = a ∧ b' = b
    · obtain ⟨rfl, rfl⟩ := hab
      rw [ite_eq_left rfl, ite_eq_left ⟨rfl, rfl⟩, h1, hx, hy]
    · rw [ite_eq_right hab]
      by_cases hs : a' + b' = a + b
      · rw [ite_eq_left hs, h1, fixed_wtProj_iff_all a x hx a',
          ite_eq_right (fun h => hab ⟨h.symm, by rw [h] at hs; exact add_left_cancel hs⟩),
          TensorProduct.zero_tmul]
      · rw [ite_eq_right hs]; rfl
  simp only [key]
  rw [Finset.sum_eq_single a (fun a' _ h => Finset.sum_eq_zero fun b' _ => ite_eq_right fun h' => h h'.1)
    (fun h => (h (Finset.mem_insert_self _ _)).elim),
    Finset.sum_eq_single b (fun b' _ h => ite_eq_right fun h' => h h'.2)
    (fun h => (h (Finset.mem_insert_self _ _)).elim), ite_eq_left ⟨rfl, rfl⟩]

theorem proj_basis (u : Rˣ) (k : Fin 3) :
    ((objW (R := R) u).wtProj (wtW k)).hom (eb k : Fin 3 → R) = (eb k : Fin 3 → R) := by
  change basisProjL wtW (wtW k) (eb k) = eb k
  rw [basisProjL_eb, ite_eq_left rfl]

/-- The weight-zero part keeps a tensor of three basis vectors whose weights add up to zero. -/
theorem proj_eb (u : Rˣ) (i j k : Fin 3) (h : wtW i + wtW j + wtW k = 0) :
    (((objW (R := R) u ⊗ objW u) ⊗ objW u).wtProj 0).hom ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) =
      (eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k := by
  rw [← h]
  exact proj_tmul (objW u ⊗ objW u) (objW u) _ _ _ _
    (proj_tmul (objW u) (objW u) _ _ _ _ (proj_basis u i) (proj_basis u j)) (proj_basis u k)

theorem proj_altT (u : Rˣ) :
    (((objW (R := R) u ⊗ objW u) ⊗ objW u).wtProj 0).hom.hom (altT (R := R)) = altT (R := R) := by
  let P : ((Fin 3 → R) ⊗[R] (Fin 3 → R)) ⊗[R] (Fin 3 → R) →ₗ[R]
      ((Fin 3 → R) ⊗[R] (Fin 3 → R)) ⊗[R] (Fin 3 → R) :=
    (((objW (R := R) u ⊗ objW u) ⊗ objW u).wtProj 0).hom.hom
  have h : ∀ i j k : Fin 3, wtW i + wtW j + wtW k = 0 → P ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) =
      (eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k := proj_eb u
  change P altT = altT
  have w0 : wtW 0 + wtW 1 + wtW 2 = 0 := rfl
  have w1 : wtW 0 + wtW 2 + wtW 1 = 0 := rfl
  have w2 : wtW 1 + wtW 2 + wtW 0 = 0 := rfl
  have w3 : wtW 1 + wtW 0 + wtW 2 = 0 := rfl
  have w4 : wtW 2 + wtW 0 + wtW 1 = 0 := rfl
  have w5 : wtW 2 + wtW 1 + wtW 0 = 0 := rfl
  clear_value P
  rw [altT, map_add, map_add, map_sub, map_sub, map_sub, h _ _ _ w0, h _ _ _ w1, h _ _ _ w2,
    h _ _ _ w3, h _ _ _ w4, h _ _ _ w5]

/-- The coform of the volume form of `W`. -/
noncomputable def volC (u : Rˣ) : 𝟙_ (CartanCat R u) ⟶ (objW (R := R) u ⊗ objW u) ⊗ objW u :=
  mkHomUnitTo u _ (LinearMap.toSpanSingleton R _ altT) (by
    rw [LinearMap.toSpanSingleton_apply, one_smul]
    exact proj_altT u)

/-- The derivative of a tensor of three vectors. -/
theorem deriv_tmul (u : Rˣ) (φ : Module.Dual R (Fin 3 → R)) (x y z : Fin 3 → R) :
    contract (fibreFunctorC R u) (objW u) φ 2 ((x ⊗ₜ[R] y) ⊗ₜ[R] z) =
      algebraMap R (TensorAlgebra R (Fin 3 → R)) (φ x) * TensorAlgebra.ι R y *
        TensorAlgebra.ι R z := rfl

theorem transcribed_volC (u : Rˣ) :
    transcribed (fibreFunctorC R u) (objW u) (m := 2) (volC u) = altT := by
  change (1 : R) • altT (R := R) = altT
  rw [one_smul]

/-- The second vacuum ring of `W`. -/
abbrev Ring (u : Rˣ) := CriticalRing (fibreFunctorC R u) (objW u) (m := 2) (volC u)

/-- The letters. -/
noncomputable def x (u : Rˣ) (i : Fin 3) : Ring u :=
  RingQuot.mkAlgHom R _ (TensorAlgebra.ι R (eb i : Fin 3 → R))

theorem x_comm (u : Rˣ) (i j : Fin 3) : x (R := R) u j * x u i = x u i * x u j := by
  let p := RingQuot.mkAlgHom R (CriticalPoint.Rel (fibreFunctorC R u) (objW u)
    (transcribed (fibreFunctorC R u) (objW u) (m := 2) (volC u)))
  have key : ∀ k : Fin 3, p (contract (fibreFunctorC R u) (objW u) (LinearMap.proj k) 2 altT) = 0 :=
    fun k => by
      rw [← map_zero p, ← transcribed_volC u]
      exact RingQuot.mkAlgHom_rel R (CriticalPoint.Rel.mk _)
  have d : ∀ k a b c : Fin 3, p (contract (fibreFunctorC R u) (objW u) (LinearMap.proj k) 2
      ((eb a ⊗ₜ[R] eb b) ⊗ₜ[R] eb c)) = (if k = a then (1 : R) else 0) • (x u b * x u c) := by
    intro k a b c
    have e : (LinearMap.proj k : (Fin 3 → R) →ₗ[R] R) (eb a) = if k = a then 1 else 0 := by
      simp [eb, Pi.single_apply]
    have hr : p (algebraMap R (TensorAlgebra R (Fin 3 → R)) (if k = a then 1 else 0)) =
        algebraMap R _ (if k = a then 1 else 0) := AlgHom.commutes p _
    rw [deriv_tmul, e, map_mul, map_mul]
    refine (congrArg (· * _ * _) hr).trans ?_
    rw [_root_.mul_assoc, ← Algebra.smul_def]
    rfl
  have h0 := key 0
  have h1 := key 1
  have h2 := key 2
  simp only [altT, map_add, map_sub] at h0 h1 h2
  erw [d, d, d, d, d, d] at h0 h1 h2
  simp only [Fin.isValue, reduceIte, one_smul, zero_smul, sub_zero, add_zero, zero_add,
    Fin.reduceEq] at h0 h1 h2
  fin_cases i <;> fin_cases j
  · rfl
  · exact (sub_eq_zero.1 h2).symm
  · exact (sub_eq_zero.1 h1)
  · exact (sub_eq_zero.1 h2)
  · rfl
  · exact (sub_eq_zero.1 h0).symm
  · exact (sub_eq_zero.1 h1).symm
  · exact (sub_eq_zero.1 h0)
  · rfl

theorem adjoin_x (u : Rˣ) : Algebra.adjoin R (Set.range (x (R := R) u)) = ⊤ := by
  refine eq_top_iff.2 fun z _ => ?_
  obtain ⟨t, rfl⟩ := RingQuot.mkAlgHom_surjective R _ z
  induction t using TensorAlgebra.induction with
  | algebraMap r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
  | ι y =>
    have hy : y = ∑ i, y i • (eb i : Fin 3 → R) := pi_eq_sum_eb y
    rw [hy, map_sum, map_sum]
    exact Subalgebra.sum_mem _ fun i _ => by
      rw [map_smul, map_smul]
      exact Subalgebra.smul_mem _ (Algebra.subset_adjoin (Set.mem_range_self i)) _
  | mul a b ha hb => rw [map_mul]; exact mul_mem (ha trivial) (hb trivial)
  | add a b ha hb => rw [map_add]; exact add_mem (ha trivial) (hb trivial)

/-- **The second vacuum ring of `W` is Noetherian.** -/
theorem ring_noetherian [IsNoetherianRing R] (u : Rˣ) :
    VacuumAlgebra.IsNoetherianAlg (Ring (R := R) u) :=
  have h : ∀ i j : Fin 3, i < j → x (R := R) u j * x u i = ((1 : Rˣ) : R) • (x u i * x u j) :=
    fun i j _ => by rw [x_comm, Units.val_one, one_smul]
  ⟨GAlgebra.isNoetherianRing_of_qcomm (x u) (fun _ _ => 1) h (adjoin_x u),
    GAlgebra.isNoetherianRing_op_of_qcomm (x u) (fun _ _ => 1) h (adjoin_x u)⟩

/-- Two strands of `W`, one carried around the other, are not the identity. -/
theorem braiding_W (u : Rˣ) (h4 : (u : R) ^ 4 ≠ 1) :
    (β_ (objW (R := R) u) (objW u)).hom ≫ (β_ (objW u) (objW u)).hom ≠ 𝟙 (objW u ⊗ objW u) := by
  intro h
  let P : (Fin 3 → R) ⊗[R] (Fin 3 → R) →ₗ[R] R :=
    TensorProduct.lift ((LinearMap.mul R R).compl₁₂ (LinearMap.proj 0) (LinearMap.proj 0))
  have h3 : P (eb 0 ⊗ₜ[R] eb 0) = 1 := by simp [P, eb]
  have h1 := congrArg (fun φ : (objW (R := R) u ⊗ objW u) ⟶ (objW u ⊗ objW u) =>
    P (φ.hom.hom (eb 0 ⊗ₜ[R] eb 0))) h
  simp only [CartanCat.comp_hom, CartanCat.braiding_hom_hom, CartanCat.id_hom,
    ff_hom_comp, ff_hom_id, LinearMap.comp_apply, LinearMap.id_apply] at h1
  change P ((braidRaw u (mkBasisObj u wtW) (mkBasisObj u wtW)).hom
    ((braidRaw u (mkBasisObj u wtW) (mkBasisObj u wtW)).hom (eb 0 ⊗ₜ[R] eb 0))) =
    P (eb 0 ⊗ₜ[R] eb 0) at h1
  rw [braidRaw_eb_tmul, map_smul, braidRaw_eb_tmul, smul_smul, map_smul] at h1
  have hf : lorentzForm (wtW 0) (wtW 0) = 2 := rfl
  rw [hf, h3, smul_eq_mul, _root_.mul_one, ← Units.val_mul, ← zpow_add] at h1
  refine h4 ?_
  rw [← Units.val_pow_eq_pow_val, ← h1]
  rfl

/-- **`W` is a fundamental strand of degree three.** One turn is `q²` and a crossing is `-q⁻¹`. -/
noncomputable def strandW [IsNoetherianRing R] [Nontrivial R] (u : Rˣ) (h4 : (u : R) ^ 4 ≠ 1)
    (h1 : IsUnit (1 + ((u⁻¹ : Rˣ) : R))) :
    FundamentalStrand (𝟭 (CartanCat R u)) (fibreFunctorC R u) (objW u) where
  form :=
    { index := 1
      topPower := 𝟙_ _
      topProj := piC u
      topProj_epi := piC_epi u
      volumeIso := Iso.refl _
      coform := volC u
      snakes := trivial }
  turn := u ^ 2
  crossing := -((u⁻¹ : Rˣ) : R)
  vacuum :=
    { pairing := fun e c h => by
        exfalso
        have h0 : c = 0 := (unit_to_WW_subsingleton (R := R) u).elim _ _
        have hn := VacuumAlgebra.nondegenerate_of_snake (Pi.basisFun R (Fin 3)) _ _
          (FibreLoopScalar.snake_transport (fibreFunctorC R u) c e h.1)
        have hz : (Functor.LaxMonoidal.ε (fibreFunctorC R u) ≫ (fibreFunctorC R u).map c ≫
            Functor.OplaxMonoidal.δ (fibreFunctorC R u) (objW u) (objW u)) = 0 := by
          rw [h0, Functor.map_zero, Limits.zero_comp, Limits.comp_zero]
        obtain ⟨G, hG⟩ := hn
        have h2 := hG 0 0
        change ∑ j, VacuumAlgebra.coformCoeffs (Pi.basisFun R (Fin 3)) ((Functor.LaxMonoidal.ε
          (fibreFunctorC R u) ≫ (fibreFunctorC R u).map c ≫ Functor.OplaxMonoidal.δ
            (fibreFunctorC R u) (objW u) (objW u)).hom (1 : R)) 0 j * G j 0 = _ at h2
        rw [hz] at h2
        simp only [VacuumAlgebra.coformCoeffs, ModuleCat.hom_zero, LinearMap.zero_apply] at h2
        erw [map_zero] at h2
        simp at h2
      partials := (isNoetherianAlg_mixed_iff_critical _ _ _).2 (ring_noetherian u) }
  antisymmetric :=
    { turn := twist_objW u
      crossing := by
        intro x hx
        rcases List.mem_cons.1 hx with rfl | hx
        · refine Eq.trans ?_ (piC_antisym₂ u)
          simp only [Category.assoc]
          rfl
        · obtain rfl := List.mem_singleton.1 hx
          exact piC_antisym₁ u
      normalised := by
        change (- -((u⁻¹ : Rˣ) : R)) ^ 2 * (u : R) ^ 2 = 1
        rw [neg_neg, ← mul_pow, Units.inv_mul, one_pow]
      regular := fun _ f hf => by
        obtain ⟨v, hv⟩ := h1
        rw [sub_neg_eq_add, ← hv] at hf
        simpa [smul_smul] using congrArg (fun g => ((v⁻¹ : Rˣ) : R) • g) hf }
  chirality := fun h => braiding_W u h4 ((fibreFunctorC R u).map_injective
    (h.trans ((fibreFunctorC R u).map_id _).symm))

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst
  QuantumUniverse.braidedInst QuantumUniverse.balancedInst QuantumUniverse.fibreMonoidal

/-- **A universe with two fundamental strands** exists over every commutative Noetherian ring with a
unit `q` that has `qᵏ ≠ 1` for `k ≥ 2` and `q - q⁻¹`, `6` units. -/
noncomputable def twoStrandUniverse (R : Type w) [CommRing R] [IsNoetherianRing R] (q qinv : R)
    (hq : q * qinv = 1) (hcasimir : IsUnit (q - qinv)) (hsix : IsUnit (6 : R))
    (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) : TwoStrandUniverse.{w + 1, w, w} R :=
  let u : Rˣ := ⟨q, qinv, hq, mul_comm q qinv ▸ hq⟩
  haveI : Nontrivial R := ⟨⟨q ^ 2, 1, hgeneric 2 le_rfl⟩⟩
  { toQuantumObservableUniverse := qFaithfulQOU R q qinv hq hcasimir hsix hgeneric
    strandV := TwoStrandUniverse.strandOfChiral (unitQOU R u)
      (unitQOU_twoStrandChiral R u (hgeneric 2 le_rfl)) le_rfl (Pi.basisFun R (Fin 2))
    strandV_degree := rfl
    second :=
      { obj := objW u
        strand := strandW u (hgeneric 4 (by norm_num)) (one_add_qinv_isUnit q qinv hq hcasimir)
        degree := rfl
        lower := 2
        lowerBasis := Pi.basisFun R (Fin 2)
        rank := 3
        basis := Pi.basisFun R (Fin 3)
        bigger := by norm_num } }

end QOU.TwoStrandWitness
