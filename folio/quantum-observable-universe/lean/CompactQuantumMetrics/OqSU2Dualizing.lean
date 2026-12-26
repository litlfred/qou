import CompactQuantumMetrics.OqSU2Regular
import MathlibExt.QuantumKoszul.Duality
import MathlibExt.QuantumKoszul.InjectiveDimension
import MathlibExt.QuantumKoszul.RigidComplex

/-!
# The Koszul data of `O_q(SU(2))`

The hypotheses of `MathlibExt.QuantumKoszul` for the Hopf algebra `O_q(SU(2))`, over any commutative ring `R` and for
any unit `q`, with the triple `β, γ, α`, the counit at `α = 1`, the character `χ (α) = q²`, and the Nakayama
automorphism `ν (α, β, γ, δ) = (q² α, β, γ, q⁻² δ)`.
-/

set_option autoImplicit false

open MulOpposite MathlibExt.QuantumKoszul TensorProduct CategoryTheory Abelian

noncomputable section

namespace QOU.AlgebraicSubstrate.OqSU2

universe u w w₁ w₂

variable {R : Type u} [CommRing R] (q : Rˣ)

/-- `β, γ, α - 1` generate the kernel of the counit. -/
theorem generatesLeft : GeneratesLeft (1 : R) (β q) (γ q) (α q) where
  hb := counit_beta q
  hc := counit_gamma q
  ha := counit_alpha q
  gen x := by
    have := sub_character_right q (counit q) (counit_beta q) (counit_gamma q) x
    rwa [counit_alpha] at this

/-- The character `χ (α) = q²` and the Nakayama automorphism. -/
theorem twisting : Twisting ((q : R) * (q * 1)) (β q) (γ q) (α q) (diagCharAlgHom q (q * q)) (nuAlgEquiv q) where
  hb := liftQuadruple_beta ..
  hc := liftQuadruple_gamma ..
  ha := (liftQuadruple_alpha ..).trans (by rw [Units.val_mul, mul_one])
  gen x := by
    have hα : diagCharAlgHom (R := R) q (q * q) (α q) = (q : R) * (q * 1) :=
      (liftQuadruple_alpha ..).trans (by rw [Units.val_mul, mul_one])
    have := sub_character_left q (diagCharAlgHom q (q * q)) (liftQuadruple_beta ..) (liftQuadruple_gamma ..) x
    rwa [hα] at this
  law := antipode_nu q

theorem env_resolved : Resolved q (1 : R) (envDelta R (OqSU2 R q) (β q)) (envDelta R (OqSU2 R q) (γ q))
    (envDelta R (OqSU2 R q) (α q)) (augEnv R (OqSU2 R q)) :=
  resolved (pbwBasis q) (qTriple q) (rightRegular q 1) (generatesLeft q)

theorem env_leftRegular : LeftRegular ((q : R) * (q * 1)) (envDelta R (OqSU2 R q) (β q))
    (envDelta R (OqSU2 R q) (γ q)) (envDelta R (OqSU2 R q) (α q)) :=
  (leftRegular q _).map _ (leftCoords (pbwBasis q) (isCoAntipode q)) (leftCoords_mul (pbwBasis q) (isCoAntipode q))

/-- Left modules that are projective over `R` have projective dimension at most `3`. -/
theorem projectiveDimension_left (M : Type u) [AddCommGroup M] [Module R M] [Module (OqSU2 R q) M]
    [IsScalarTower R (OqSU2 R q) M] [Module.Projective R M] [DecidableEq M] :
    HasProjectiveDimensionLT (ModuleCat.of (OqSU2 R q) M) 4 :=
  projectiveDimension_of_hopf AlgEquiv.refl (qTriple q) (rightRegular q 1) (generatesLeft q)

/-- Right modules that are projective over `R` have projective dimension at most `3`. -/
theorem projectiveDimension_right (M : Type u) [AddCommGroup M] [Module R M] [Module (OqSU2 R q)ᵐᵒᵖ M]
    [IsScalarTower R (OqSU2 R q)ᵐᵒᵖ M] [Module.Projective R M] [DecidableEq M] :
    HasProjectiveDimensionLT (ModuleCat.of (OqSU2 R q)ᵐᵒᵖ M) 4 :=
  projectiveDimension_of_hopf (AlgEquiv.opComm (qInvOpAlgEquiv q)).symm (qTriple q⁻¹) (rightRegular q⁻¹ 1)
    (generatesLeft q⁻¹)

/-- A left module has finite injective dimension if and only if it does over `R`. -/
theorem injectiveDimension_left_iff (W : Type u) [AddCommGroup W] [Module R W] [Module (OqSU2 R q) W]
    [IsScalarTower R (OqSU2 R q) W] :
    (∃ n, HasInjectiveDimensionLT (ModuleCat.of (OqSU2 R q) W) n) ↔ ∃ n, HasInjectiveDimensionLT (ModuleCat.of R W) n :=
  haveI := Module.Free.of_basis (pbwBasis q)
  injectiveDimension_hopf_iff AlgEquiv.refl (qTriple q) (rightRegular q 1) (generatesLeft q) W

/-- A right module has finite injective dimension if and only if it does over `R`. -/
theorem injectiveDimension_right_iff (W : Type u) [AddCommGroup W] [Module R W] [Module (OqSU2 R q)ᵐᵒᵖ W]
    [IsScalarTower R (OqSU2 R q)ᵐᵒᵖ W] :
    (∃ n, HasInjectiveDimensionLT (ModuleCat.of (OqSU2 R q)ᵐᵒᵖ W) n) ↔
      ∃ n, HasInjectiveDimensionLT (ModuleCat.of R W) n :=
  haveI := Module.Free.of_basis (pbwBasis q⁻¹)
  injectiveDimension_hopf_iff (AlgEquiv.opComm (qInvOpAlgEquiv q)).symm (qTriple q⁻¹) (rightRegular q⁻¹ 1)
    (generatesLeft q⁻¹) W

/-- **The bimodule `Canon ν` in degree `-3` is a rigid dualizing complex for `O_q(SU(2))` if and only if
`O_q(SU(2))` has finite injective dimension as an `R`-module.** -/
theorem canon_isRigidDualizing_iff [HasExt.{w} (ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ))]
    [HasExt.{w₁} (ModuleCat.{u} (OqSU2 R q))] [HasExt.{w₂} (ModuleCat.{u} (OqSU2 R q)ᵐᵒᵖ)] :
    IsRigidDualizing R (OqSU2 R q) (Canon (R := R) (nuAlgEquiv q)) 3 ↔
      ∃ n, HasInjectiveDimensionLT (ModuleCat.of R (OqSU2 R q)) n := by
  refine ⟨fun h => (injectiveDimension_left_iff q (Canon (R := R) (nuAlgEquiv q))).1 h.injective_left, fun h => ?_⟩
  exact canon_isRigidDualizing ((injectiveDimension_left_iff q (Canon (R := R) (nuAlgEquiv q))).2 h)
    ((injectiveDimension_right_iff q (Canon (R := R) (nuAlgEquiv q))).2 h)
    (canon_rigid (env_resolved q) (twisting q) (isCoAntipode q) (env_leftRegular q))

end QOU.AlgebraicSubstrate.OqSU2
