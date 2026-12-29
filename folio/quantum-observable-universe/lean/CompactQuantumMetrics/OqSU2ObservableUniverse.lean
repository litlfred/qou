import CompactQuantumMetrics.OqSU2AdjointObject
import CompactQuantumMetrics.OqSU2QuantumUniverse
import CompactQuantumMetrics.OqSU2BraidedPairing
import MathlibExt.DualQuasiBialgebra.DualComodule

/-!
# Bring's quantum observable universe exists

Over a commutative Noetherian nontrivial ring `R` with a unit `s` such that every `(s²)ⁿ - 1`, `n > 0`, is a unit, the
comodules of `O_q(SU(2))`, `q = s²`, satisfy every axiom of a quantum observable universe.
-/

set_option autoImplicit false

open TensorProduct DualQuasiBialgebra DualQuasiBialgebra.DualComodule CategoryTheory MonoidalCategory
  QOU.Core.FunctorialModels

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

universe u
variable {R : Type u} [CommRing R] (s : Rˣ)

local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)

theorem isAntipode : IsAntipode R (aS s) where
  comul_S := LinearMap.congr_fun (f := Coalgebra.comul ∘ₗ aS s) (g := (TensorProduct.comm R _ _).toLinearMap ∘ₗ
    TensorProduct.map (aS s) (aS s) ∘ₗ Coalgebra.comul) (ext_corep' fun n C hC i j => by
      refine (comul_corep (isCorep_antipode hC) j i).trans ?_
      change _ = TensorProduct.comm R _ _ (TensorProduct.map (aS s) (aS s) (Coalgebra.comul (R := R) (C i j)))
      rw [comul_corep hC, map_sum, map_sum]; rfl)
  counit_S := LinearMap.congr_fun (f := Coalgebra.counit ∘ₗ aS s) (g := Coalgebra.counit)
    (ext_corep' fun n C hC i j => by
      refine (counit_corep (isCorep_antipode hC) j i).trans (.trans ?_ (counit_corep hC i j).symm)
      simp only [eq_comm])
  left := LinearMap.congr_fun (f := LinearMap.mul' R _ ∘ₗ TensorProduct.map (aS s) .id ∘ₗ Coalgebra.comul)
    (g := Algebra.linearMap R _ ∘ₗ Coalgebra.counit) (ext_corep' fun n C hC i j => by
      change LinearMap.mul' R _ (TensorProduct.map (aS s) .id (Coalgebra.comul (R := R) (C i j))) =
        algebraMap R _ (Coalgebra.counit (R := R) (C i j))
      rw [comul_corep hC, counit_corep hC, map_sum, map_sum]
      refine (antipode_mul_corep hC i j).trans ?_
      split_ifs <;> simp)
  right := LinearMap.congr_fun (f := LinearMap.mul' R _ ∘ₗ TensorProduct.map .id (aS s) ∘ₗ Coalgebra.comul)
    (g := Algebra.linearMap R _ ∘ₗ Coalgebra.counit) (ext_corep' fun n C hC i j => by
      change LinearMap.mul' R _ (TensorProduct.map .id (aS s) (Coalgebra.comul (R := R) (C i j))) =
        algebraMap R _ (Coalgebra.counit (R := R) (C i j))
      rw [comul_corep hC, counit_corep hC, map_sum, map_sum]
      refine (mul_antipode_corep hC i j).trans ?_
      split_ifs <;> simp)

theorem snake_left' : (λ_ (vObj s)).inv ≫ cupC s ▷ vObj s ≫ (α_ _ _ _).hom ≫
    vObj s ◁ (capC s ≫ (Iso.refl (𝟙_ (Cat s))).hom) ≫ (ρ_ (vObj s)).hom = 𝟙 (vObj s) := by
  rw [Iso.refl_hom, Category.comp_id]; exact snake_left s

theorem snake_right' : (ρ_ (vObj s)).inv ≫ vObj s ◁ cupC s ≫ (α_ _ _ _).inv ≫
    (capC s ≫ (Iso.refl (𝟙_ (Cat s))).hom) ▷ vObj s ≫ (λ_ (vObj s)).hom = 𝟙 (vObj s) := by
  rw [Iso.refl_hom, Category.comp_id]; exact snake_right s

variable {s}

theorem coform_nondegenerate : MathlibExt.VacuumAlgebra.Nondegenerate (Pi.basisFun R (Fin 2))
    (∑ i, ∑ j, cupM s i j • (bv R i ⊗ₜ[R] bv R j)) := by
  refine ⟨capM s, fun i k => ?_⟩
  rw [← cupM_capM s i k]
  refine Finset.sum_congr rfl fun j _ => congrArg (· * capM s j k) ?_
  have h : ∀ a b : Fin 2, ((Pi.basisFun R (Fin 2)).tensorProduct (Pi.basisFun R (Fin 2))).repr
      (bv R a ⊗ₜ[R] bv R b) (i, j) = (if i = a then 1 else 0) * (if j = b then 1 else 0) := fun a b => by
    rw [Module.Basis.tensorProduct_repr_tmul_apply]
    simp [Pi.single_apply, mul_comm]
  simp only [MathlibExt.VacuumAlgebra.coformCoeffs, map_sum, map_smul, Finsupp.coe_finset_sum, Finset.sum_apply,
    Finsupp.smul_apply, h]
  simp

/-- **Bring's quantum observable universe.** Every axiom of `QOUModel` holds for the comodules of `O_q(SU(2))` over a
Noetherian nontrivial commutative ring in which every `(s²)ⁿ - 1`, `n > 0`, is a unit, `q = s²`. -/
noncomputable def qouModel [Nontrivial R] [IsNoetherianRing R]
    (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)) : QOUModel.{u + 1, u, u + 1, u, u} R :=
  have h8 : IsUnit ((s : R) ^ 8 - 1) := by
    have h := hq 4 (by norm_num)
    rwa [Units.val_pow_eq_pow_val, ← pow_mul] at h
  have h2 : (s : R) ^ 2 ≠ 1 := fun h => by
    have h' := hq 1 one_pos
    rw [Units.val_pow_eq_pow_val, h] at h'
    simp at h'
  { quModel (isHaar_haarState hq) with
    rigid := fun (W : Cat s) hf hp => by
      have : Module.Finite R W.carrier := hf
      have : Module.Projective R W.carrier := hp
      obtain ⟨h⟩ := Comod.nonempty_hasRightDual (isAntipode s) W
      exact ⟨⟨@BraidedCategory.hasLeftDualOfHasRightDual (Cat s) _ _ _ W h⟩, ⟨h⟩⟩
    haarPairing_nondeg := by
      refine (injective_iff_map_eq_zero _).2 fun a ha => haar_bmul_nondegenerate s hq fun b => ?_
      exact LinearMap.congr_fun ha b
    adjointObj := adObj h8
    adjointIncl := adIncl h8
    adjoint_mono := adIncl_mono h8
    adjoint_augmented := adIncl_counit h8
    adjoint_nontrivial := adIncl_ne_zero h8
    adjoint_vanishing := adObj_vanishing h8
    fundamentalSource := vObj s
    exteriorSquare := 𝟙_ (Cat s)
    exteriorSquareProj := capC s
    exteriorSquare_epi := capC_epi s
    volumeIso := Iso.refl _
    twistScalar := (s : R) ^ 3
    twistScalarInv := ((s⁻¹ : Rˣ) : R) ^ 3
    twistScalar_mul_inv := by rw [← mul_pow, Units.mul_inv, one_pow]
    twist_fundamental := twist_vObj s
    exteriorSquare_antisym := braid_capC s
    coform := cupC s
    coform_snake_left := by
      exact snake_left' s
    coform_snake_right := by
      exact snake_right' s
    vacuumNoetherian := by
      refine MathlibExt.VacuumAlgebra.isNoetherianAlg_of_le_two le_rfl (Pi.basisFun R (Fin 2)) ?_
      change MathlibExt.VacuumAlgebra.Nondegenerate _
        ((1 : R) • ∑ i, ∑ j, cupM s i j • (bv R i ⊗ₜ[R] bv R j))
      rw [one_smul]
      exact coform_nondegenerate
    two_strand_chirality := fun h => braid_ne_inv s h2 (congrArg ModuleCat.Hom.hom h) }

/-- **The comodules of `O_q(SU(2))` form a quantum observable universe.** Every normalised invariant functional `h`
gives a model of a quantum universe, with Hopf–Haar object the braided form of `O_q(SU(2))` and Haar integral `h`.
Over a nonzero Noetherian ring in which every `qⁿ - 1` is a unit, `q = s²`, the model of the Haar state satisfies the
axioms of an observable universe, with fundamental object `R²`, volume form `cap` and twist `s³`. -/
theorem comodule_universe :
    (∀ (h : SU2 s →ₗ[R] R) (hh : IsHaar s h), (quModel hh).transcribedHopfHaar.obj = aObj s ∧
      (quModel hh).transcribedHopfHaar.haarIntegral = haarC hh) ∧
    (∀ [Nontrivial R] [IsNoetherianRing R] (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)),
      (qouModel hq).toQUModel = quModel (isHaar_haarState hq) ∧ (qouModel hq).fundamentalSource = vObj s ∧
      (qouModel hq).exteriorSquareProj = capC s ∧ (qouModel hq).twistScalar = (s : R) ^ 3) ∧
    (∀ i j : Fin 2, (capC s).lin (bv R i ⊗ₜ[R] bv R j) = capM s i j) :=
  ⟨fun _ _ => ⟨rfl, rfl⟩, fun _ => ⟨rfl, rfl, rfl, rfl⟩, capL_bv s⟩

/-- **An observable universe over `ℚ`**, with `s = 2` and `q = 4`. -/
noncomputable def qouModelRat : QOUModel.{1, 0, 1, 0, 0} ℚ :=
  qouModel (s := Units.mk0 (2 : ℚ) two_ne_zero) fun n hn => by
    have h : (1 : ℚ) < (4 : ℚ) ^ n := one_lt_pow₀ (by norm_num) hn.ne'
    refine isUnit_iff_ne_zero.2 (sub_ne_zero.2 ?_)
    rw [show ((Units.mk0 (2 : ℚ) two_ne_zero ^ 2 : ℚˣ) : ℚ) = 4 by norm_num [Units.val_pow_eq_pow_val]]
    exact h.ne'

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
