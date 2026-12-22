import Mathlib.Analysis.InnerProductSpace.Adjoint
import MathlibExt.LieCohomology.SemilinearInvolution

/-!
# The cohomology of `𝔤𝔩_N(ℂ)` relative to `U(N)`

Let `V` be a finite-dimensional complex inner product space. The Lie algebra `End(V)`, regarded as
a real Lie algebra, contains the Lie algebra `𝔲(V)` of skew-adjoint endomorphisms, and the unitary
group acts on it by conjugation. `relCohomologyComplexEquiv` computes, for `n ≤ dim V` and complex
coefficients with trivial action,

  `Hⁿ(End(V), 𝔲(V), U(V); M) ≃ {functions to M from the partitions of n into distinct odd parts}`.

Such partitions are the monomials of degree `n` in an exterior algebra with one generator in each
degree `1, 3, 5, …`. This is Borel's list of generators at a complex place, as a count of dimensions
in each degree; the product on cohomology is not treated here.

Archimedean step: T3 isQuadratic_complex (`ℂ` is quadratic over `ℝ`, with the adjoint of a complex
inner product as involution). Everything else is the algebraic theorem
`LieCohomology.SemilinearInvolution.relCohomologyEndEquiv`, over any quadratic extension of rings.

Reference: A. Borel, *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7 (1974), 235–272.
-/

set_option autoImplicit false

namespace LieCohomology

open Function

/-- `ℂ` is quadratic over `ℝ`, with `ε = i`. -/
theorem isQuadratic_complex : IsQuadratic ℝ ℂ (Units.mk0 Complex.I Complex.I_ne_zero) where
  star_algebraMap r := Complex.conj_ofReal r
  exists_of_star_eq s hs := by
    obtain ⟨r, hr⟩ := Complex.conj_eq_iff_real.mp hs
    exact ⟨r, hr.symm⟩
  star_eps := Complex.conj_I
  isUnit_two := isUnit_iff_ne_zero.mpr two_ne_zero

universe v w

variable (V : Type v) [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]

/-- The involution `X ↦ -X^*` of `End(V)`. -/
noncomputable def negAdjoint : SemilinearInvolution ℂ (Module.End ℂ V) where
  toFun X := -LinearMap.adjoint X
  map_zero' := by simp
  map_add' X Y := by rw [map_add, neg_add]
  map_smul' s X := by
    change -LinearMap.adjoint (s • X) = star s • -LinearMap.adjoint X
    rw [LinearEquiv.map_smulₛₗ, smul_neg]; rfl
  map_lie' X Y := by
    change -LinearMap.adjoint (X * Y - Y * X) = (-LinearMap.adjoint X) * (-LinearMap.adjoint Y) -
      (-LinearMap.adjoint Y) * (-LinearMap.adjoint X)
    rw [map_sub, neg_mul_neg, neg_mul_neg, neg_sub]
    exact congrArg₂ _ (LinearMap.adjoint_comp Y X) (LinearMap.adjoint_comp X Y)
  apply_apply' X := by
    change -LinearMap.adjoint (-LinearMap.adjoint X) = X
    rw [map_neg, neg_neg, LinearMap.adjoint_adjoint]

variable [Module ℝ V] [IsScalarTower ℝ ℂ V]

/-- The real Lie algebra `𝔲(V)` of skew-adjoint endomorphisms. -/
noncomputable def skewAdjointEnd : LieSubalgebra ℝ (Module.End ℂ V) :=
  (negAdjoint V).fixed isQuadratic_complex

variable {V} in
theorem mem_skewAdjointEnd {X : Module.End ℂ V} :
    X ∈ skewAdjointEnd V ↔ LinearMap.adjoint X = -X :=
  ((negAdjoint V).mem_fixed isQuadratic_complex).trans neg_eq_iff_eq_neg

variable (M : Type w) [AddCommGroup M] [Module ℝ M] [Module ℂ M] [IsScalarTower ℝ ℂ M]
variable [LieRingModule (Module.End ℂ V) M] [LieModule ℝ (Module.End ℂ V) M]
variable [LieModule.IsTrivial (Module.End ℂ V) M]

/-- The unitary group acting by conjugation on `End(V)` and trivially on `M`. The symmetry of `g`
is `X ↦ g⁻¹ X g` on `End(V)`. -/
noncomputable def unitarySymmetries :
    Symmetries ℝ (Module.End ℂ V) M (unitary (Module.End ℂ V)) where
  onLie g :=
    { toFun := fun X => star (g : Module.End ℂ V) * X * g
      map_add' := fun X Y => by rw [mul_add, add_mul]
      map_smul' := fun r X => by
        rw [RingHom.id_apply, mul_smul_comm, smul_mul_assoc]
      map_lie' := fun {X Y} => by
        have h : ∀ A B : Module.End ℂ V, star (g : Module.End ℂ V) * (A * B) * g =
            star (g : Module.End ℂ V) * A * g * (star (g : Module.End ℂ V) * B * g) := fun A B => by
          calc _ = star (g : Module.End ℂ V) * A * 1 * B * g := by noncomm_ring
            _ = _ := by rw [← unitary.coe_mul_star_self g]; noncomm_ring
        change star (g : Module.End ℂ V) * (X * Y - Y * X) * g = _ - _
        rw [mul_sub, sub_mul, h, h] }
  onMod _ := LinearMap.id
  compat g X m := by rw [trivial_lie_zero, trivial_lie_zero, map_zero]

/-- **The cohomology of `𝔤𝔩_N(ℂ)` relative to `U(N)`** in degree `n ≤ N`, for coefficients with
trivial action. -/
noncomputable def relCohomologyComplexEquiv (n : ℕ) (hn : n ≤ Module.finrank ℂ V) :
    relCohomology (skewAdjointEnd V) (unitarySymmetries V M) n ≃ₗ[ℝ]
      (OddDistinct (Fintype.card (Fin n)) → M) :=
  (negAdjoint V).relCohomologyEndEquiv isQuadratic_complex (unitarySymmetries V M)
    (Module.finBasis ℂ V) n (Fin.castLEEmb hn)
    (fun g X => by
      change star (g : Module.End ℂ V) * (-star X) * g =
        -star (star (g : Module.End ℂ V) * X * g)
      simp only [star_mul, star_star, mul_neg, neg_mul, mul_assoc])
    (fun g => ⟨⟨star (g : Module.End ℂ V), g, unitary.coe_star_mul_self g,
      unitary.coe_mul_star_self g⟩, fun _ => rfl⟩)
    fun _ _ => rfl

end LieCohomology
