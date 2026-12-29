import BraidKnotOctonion.SL2CoordinateDerivations
import CompactQuantumMetrics.PAdicUniverse

/-!
# The Haar integral on the coordinate algebra of `SL₂`

`O R = R[a, b, c, d]/(ad − bc − 1)` over a commutative ring `R`.

* `phiE`: `O R` is the algebra `O_q(SU(2))` at `q = 1`, as a bialgebra.
* `haar_every_item`: `O R` has a normalised two-sided integral if and only if every positive integer is a unit of `R`; it is unique, and
  it vanishes on the four coordinate functions.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace QOU.BraidKnot.SL2Haar

open SL2Coordinate MathlibExt.CosemisimpleIntegral QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

section Transport

variable {R A B : Type*} [CommRing R] [Ring A] [Ring B] [Bialgebra R A] [Bialgebra R B]

theorem map_lo (f : A →ₐc[R] B) (h : B →ₗ[R] R) (a : A) : f (lo (h ∘ₗ (f : A →ₐ[R] B).toLinearMap) a) = lo h (f a) := by
  change f (TensorProduct.rid R A ((h ∘ₗ (f : A →ₐ[R] B).toLinearMap).lTensor A (comul (R := R) a))) =
    TensorProduct.rid R B (h.lTensor B (comul (R := R) (f a)))
  rw [← CoalgHomClass.map_comp_comul_apply]
  generalize comul (R := R) a = y
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul c d => simp
  | add y z hy hz => simp only [map_add, hy, hz]

theorem map_ro (f : A →ₐc[R] B) (h : B →ₗ[R] R) (a : A) : f (ro (h ∘ₗ (f : A →ₐ[R] B).toLinearMap) a) = ro h (f a) := by
  change f (TensorProduct.lid R A ((h ∘ₗ (f : A →ₐ[R] B).toLinearMap).rTensor A (comul (R := R) a))) =
    TensorProduct.lid R B (h.rTensor B (comul (R := R) (f a)))
  rw [← CoalgHomClass.map_comp_comul_apply]
  generalize comul (R := R) a = y
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul c d => simp
  | add y z hy hz => simp only [map_add, hy, hz]

/-- An isomorphism of bialgebras transports normalised integrals. -/
theorem integral_iff (f : A →ₐc[R] B) (hf : Function.Bijective f) (h : B →ₗ[R] R) :
    IsIntegral₂ (h ∘ₗ (f : A →ₐ[R] B).toLinearMap) ↔ IsIntegral₂ h := by
  constructor
  · intro i
    constructor <;> intro b <;> obtain ⟨a, rfl⟩ := hf.2 b
    · rw [← map_lo, i.1, map_smul, map_one]; rfl
    · rw [← map_ro, i.2, map_smul, map_one]; rfl
  · intro i
    constructor <;> intro a <;> apply hf.1
    · rw [map_lo, i.1, map_smul, map_one]; rfl
    · rw [map_ro, i.2, map_smul, map_one]; rfl

end Transport

variable {R : Type*} [CommRing R]

/-- The coordinates satisfy the relations of `O_q(SU(2))` at `q = 1`. -/
theorem quad : IsOqSU2Quadruple (R := R) (1 : Rˣ) (x 0 : O R) (x 1) (x 2) (x 3) where
  ab := by rw [Units.val_one, one_smul, mul_comm]
  ag := by rw [Units.val_one, one_smul, mul_comm]
  bd := by rw [Units.val_one, one_smul, mul_comm]
  gd := by rw [Units.val_one, one_smul, mul_comm]
  bg := mul_comm _ _
  det_left := by rw [Units.val_one, one_smul]; exact det
  det_right := by rw [inv_one, Units.val_one, one_smul, mul_comm (x 3)]; exact det

/-- The map `O_1(SU(2)) → O R`. -/
noncomputable def phiA : OqSU2 R (1 : Rˣ) →ₐ[R] O R := liftQuadruple 1 _ _ _ _ quad

theorem phiA_gen : phiA (α 1) = (x 0 : O R) ∧ phiA (β 1) = (x 1 : O R) ∧ phiA (γ 1) = (x 2 : O R) ∧ phiA (δ 1) = (x 3 : O R) :=
  ⟨liftQuadruple_alpha .., liftQuadruple_beta .., liftQuadruple_gamma .., liftQuadruple_delta ..⟩

theorem comul_gen : comul (R := R) (x 0 : O R) = x 0 ⊗ₜ x 0 + x 1 ⊗ₜ x 2 ∧ comul (R := R) (x 1 : O R) = x 0 ⊗ₜ x 1 + x 1 ⊗ₜ x 3 ∧
    comul (R := R) (x 2 : O R) = x 2 ⊗ₜ x 0 + x 3 ⊗ₜ x 2 ∧ comul (R := R) (x 3 : O R) = x 2 ⊗ₜ x 1 + x 3 ⊗ₜ x 3 :=
  ⟨comul_x 0, comul_x 1, comul_x 2, comul_x 3⟩

theorem counit_gen : counit (R := R) (x 0 : O R) = 1 ∧ counit (R := R) (x 1 : O R) = 0 ∧ counit (R := R) (x 2 : O R) = 0 ∧
    counit (R := R) (x 3 : O R) = 1 := ⟨counit_x 0, counit_x 1, counit_x 2, counit_x 3⟩

theorem phi_counit : (Bialgebra.counitAlgHom R (O R)).comp phiA = OqSU2.counit (1 : Rˣ) := by
  obtain ⟨p0, p1, p2, p3⟩ := phiA_gen (R := R)
  obtain ⟨c0, c1, c2, c3⟩ := counit_gen (R := R)
  refine algHom_ext ?_ ?_ ?_ ?_
  · exact (congrArg _ p0).trans (c0.trans (OqSU2.counit_alpha 1).symm)
  · exact (congrArg _ p1).trans (c1.trans (OqSU2.counit_beta 1).symm)
  · exact (congrArg _ p2).trans (c2.trans (OqSU2.counit_gamma 1).symm)
  · exact (congrArg _ p3).trans (c3.trans (OqSU2.counit_delta 1).symm)

theorem phi_comul : (Algebra.TensorProduct.map phiA phiA).comp (coprod (1 : Rˣ)) = (Bialgebra.comulAlgHom R (O R)).comp phiA := by
  obtain ⟨p0, p1, p2, p3⟩ := phiA_gen (R := R)
  obtain ⟨c0, c1, c2, c3⟩ := comul_gen (R := R)
  refine algHom_ext ?_ ?_ ?_ ?_ <;> rw [AlgHom.comp_apply, AlgHom.comp_apply]
  · rw [coprod_alpha, map_add, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul, p0, p1, p2]; exact c0.symm
  · rw [coprod_beta, map_add, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul, p0, p1, p3]; exact c1.symm
  · rw [coprod_gamma, map_add, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul, p0, p2, p3]; exact c2.symm
  · rw [coprod_delta, map_add, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul, p1, p2, p3]; exact c3.symm

variable (R) in
/-- The map `O_1(SU(2)) → O R`, as a map of bialgebras. -/
noncomputable def phiE : OqSU2 R (1 : Rˣ) →ₐc[R] O R := BialgHom.ofAlgHom phiA phi_counit phi_comul

/-- A subalgebra that contains the four generators is everything. -/
theorem mem_of_gens (S : Subalgebra R (OqSU2 R (1 : Rˣ))) (ha : α 1 ∈ S) (hb : β 1 ∈ S) (hc : γ 1 ∈ S) (hd : δ 1 ∈ S)
    (y : OqSU2 R (1 : Rˣ)) : y ∈ S := by
  let f : OqSU2 R (1 : Rˣ) →ₐ[R] S := liftQuadruple 1 ⟨_, ha⟩ ⟨_, hb⟩ ⟨_, hc⟩ ⟨_, hd⟩
    { ab := Subtype.ext (rel_ab 1)
      ag := Subtype.ext (rel_ag 1)
      bd := Subtype.ext (rel_bd 1)
      gd := Subtype.ext (rel_gd 1)
      bg := Subtype.ext (rel_bg 1)
      det_left := Subtype.ext (rel_det_left 1)
      det_right := Subtype.ext (rel_det_right 1) }
  have hf : S.val.comp f = AlgHom.id R _ := algHom_ext (by simp [f]) (by simp [f]) (by simp [f]) (by simp [f])
  exact (show ((f y : S) : OqSU2 R (1 : Rˣ)) = y from DFunLike.congr_fun hf y) ▸ (f y).2

theorem comm1 (y z : OqSU2 R (1 : Rˣ)) : y * z = z * y := by
  have hab : (α 1 : OqSU2 R (1 : Rˣ)) * β 1 = β 1 * α 1 := by simpa using rel_ab (R := R) 1
  have hac : (α 1 : OqSU2 R (1 : Rˣ)) * γ 1 = γ 1 * α 1 := by simpa using rel_ag (R := R) 1
  have hbd : (β 1 : OqSU2 R (1 : Rˣ)) * δ 1 = δ 1 * β 1 := by simpa using rel_bd (R := R) 1
  have hcd : (γ 1 : OqSU2 R (1 : Rˣ)) * δ 1 = δ 1 * γ 1 := by simpa using rel_gd (R := R) 1
  have hbc : (β 1 : OqSU2 R (1 : Rˣ)) * γ 1 = γ 1 * β 1 := rel_bg 1
  have had : (α 1 : OqSU2 R (1 : Rˣ)) * δ 1 = δ 1 * α 1 := by
    have h1 := rel_det_left (R := R) 1
    have h2 := rel_det_right (R := R) 1
    simp only [inv_one, Units.val_one, one_smul] at h1 h2
    exact sub_left_injective (h1.trans h2.symm)
  let C : OqSU2 R (1 : Rˣ) → Subalgebra R (OqSU2 R (1 : Rˣ)) := fun g => Subalgebra.centralizer R {g}
  have mC : ∀ g y, y ∈ C g ↔ g * y = y * g := fun g y => by simp [C, Subalgebra.mem_centralizer_iff]
  have k : ∀ y, α 1 * y = y * α 1 ∧ β 1 * y = y * β 1 ∧ γ 1 * y = y * γ 1 ∧ δ 1 * y = y * δ 1 := fun y => by
    refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [← mC] <;> apply mem_of_gens <;> rw [mC] <;> first | rfl | assumption | (symm; assumption)
  rw [← mC]
  obtain ⟨h0, h1, h2, h3⟩ := k y
  apply mem_of_gens <;> rw [mC] <;> symm <;> assumption

theorem phiE_bijective : Function.Bijective (phiE R) := by
  letI : CommRing (OqSU2 R (1 : Rˣ)) := { (inferInstance : Ring (OqSU2 R (1 : Rˣ))) with mul_comm := comm1 }
  let g : O R →ₐ[R] OqSU2 R (1 : Rˣ) := lift ![α 1, β 1, γ 1, δ 1] (by simpa using rel_det_left (R := R) 1)
  have h1 : g.comp phiA = AlgHom.id R _ := algHom_ext (by simp [g, phiA]) (by simp [g, phiA]) (by simp [g, phiA]) (by simp [g, phiA])
  have h2 : phiA.comp g = AlgHom.id R _ := SL2Coordinate.hom_ext fun i => by fin_cases i <;> simp [g, phiA]
  exact Function.bijective_iff_has_inverse.2 ⟨g, fun a => DFunLike.congr_fun h1 a, fun a => DFunLike.congr_fun h2 a⟩

/-- **The Haar integral on the coordinate algebra of `SL₂`.** -/
theorem haar_every_item (R : Type*) [CommRing R] :
    ((∃ h : O R →ₗ[R] R, IsIntegral₂ h ∧ h 1 = 1) ↔ ∀ n : ℕ, IsUnit ((n + 1 : ℕ) : R)) ∧
    (∀ h h' : O R →ₗ[R] R, IsIntegral₂ h → IsIntegral₂ h' → h 1 = 1 → h' 1 = 1 → h = h') ∧
    ∀ h : O R →ₗ[R] R, IsIntegral₂ h → ∀ j, h (x j) = 0 := by
  refine ⟨?_, fun h h' i i' e e' => integral_unique i i' e e', fun h i j => ?_⟩
  · have e : ∀ n : ℕ, qSqNum (1 : Rˣ) n = ((n + 1 : ℕ) : R) := fun n => by simp [qSqNum]
    simp only [← e]
    rw [← QOU.AlgebraicSubstrate.PAdicUniverse.exists_haar_iff_units]
    constructor
    · rintro ⟨h, i, h1⟩
      exact ⟨_, (integral_iff (phiE R) phiE_bijective h).2 i, (congrArg h (map_one (phiE R))).trans h1⟩
    · rintro ⟨h, i, h1⟩
      let E : OqSU2 R (1 : Rˣ) ≃ₗ[R] O R := LinearEquiv.ofBijective (phiE R : OqSU2 R (1 : Rˣ) →ₐ[R] O R).toLinearMap phiE_bijective
      have hE : (h ∘ₗ E.symm.toLinearMap) ∘ₗ (phiE R : OqSU2 R (1 : Rˣ) →ₐ[R] O R).toLinearMap = h := LinearMap.ext fun a =>
        congrArg h (E.symm_apply_apply a)
      refine ⟨h ∘ₗ E.symm.toLinearMap, (integral_iff (phiE R) phiE_bijective _).1 (by rw [hE]; exact i), ?_⟩
      have h2 := LinearMap.congr_fun hE 1
      exact (congrArg (h ∘ₗ E.symm.toLinearMap) (map_one (phiE R)).symm).trans (h2.trans h1)
  · have key : ∀ v j, counit (R := R) (L v (ro h (x j))) = 0 := fun v j => by
      rw [i.2, Derivation.map_smul, Derivation.map_one_eq_zero, smul_zero, map_zero]
    have r : ∀ j, ro h (x j : O R) = TensorProduct.lid R _ (h.rTensor (O R) (comulV j)) := fun j => by rw [← comul_x]; rfl
    obtain ⟨l0, l1, l2⟩ := counit_L (R := R) ![1, 0, 0]
    have l3 : counit (R := R) (L ![1, 0, 0] (x 3 : O R)) = -1 := by rw [L_x]; simp [act, counit_x]
    have k0 := key ![1, 0, 0] 0
    have k1 := key ![1, 0, 0] 1
    have k2 := key ![1, 0, 0] 2
    have k3 := key ![1, 0, 0] 3
    rw [r] at k0 k1 k2 k3
    simp only [comulV, Matrix.cons_val, map_add, LinearMap.rTensor_tmul, TensorProduct.lid_tmul, Derivation.map_smul, map_smul, l0, l1, l2,
      l3, smul_eq_mul, mul_one, mul_zero, add_zero, zero_add, mul_neg, neg_eq_zero] at k0 k1 k2 k3
    fin_cases j <;> assumption

end QOU.BraidKnot.SL2Haar
