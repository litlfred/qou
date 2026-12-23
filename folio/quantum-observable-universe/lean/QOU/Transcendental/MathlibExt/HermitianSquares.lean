import QOU.Transcendental.MathlibExt.HermitianSquares.HasFDerivAtInvOne

/-!
# The open set of Hermitian squares of units

Let `A` be a real Banach algebra with a continuous involution `*`, and let `E` be the real Banach
space of its self-adjoint elements.  The unit group of `A` acts on `E` by `a ↦ g a g*`.  The orbit
of `1` is the set `U` of the elements `g g*`.

For the algebra of endomorphisms of a finite-dimensional real or complex inner product space, `U`
is the set of positive definite self-adjoint maps, which is the symmetric space of the general
linear group.  A product of such algebras gives the symmetric space of a product of general
linear groups.

This file proves that `U` is open, that the action on it is smooth and transitive, that
`g ↦ g g*` has a smooth section near `1`, and that `a ↦ a⁻¹` is a point symmetry at `1`.  So the
invariant forms on `U` are closed, and they are the alternating forms on `E` that are invariant
under the unitary group `{g | g g* = 1}`.

* `HermitianSquares.cone`: the open set `U`.
* `HermitianSquares.action`: the action of the unit group.
* `HermitianSquares.localSection`: the section.
* `HermitianSquares.pointSymmetry`: the symmetry.
* `HermitianSquares.invariantForms`: invariant forms in terms of alternating forms at `1`.

Archimedean step: T3 `HermitianSquares.d_eq_zero_of_invariant`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

variable [CompleteSpace A]

variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

variable (A) in
/-- Inversion is a point symmetry at `1`. -/
noncomputable def pointSymmetry : (action A).PointSymmetry 1 where
  s := inv
  contDiffOn a ha := by
    obtain ⟨u, hu⟩ := exists_unit_of_mem ha
    have h : ContDiffAt ℝ ∞ Ring.inverse (a : A) := by
      rw [← hu]
      exact contDiffAt_ringInverse ℝ u
    exact ((proj A).contDiff.contDiffAt.comp a
      (h.comp a (selfAdjoint.submodule ℝ A).subtypeL.contDiff.contDiffAt)).contDiffWithinAt
  mapsTo a ha := by
    obtain ⟨g, hg⟩ := ha
    refine ⟨star g⁻¹, ?_⟩
    rw [coe_inv (u := g * star g) (by rw [hg, Units.val_mul, Units.coe_star]), mul_inv_rev,
      Units.val_mul, Units.coe_star, star_star, ← star_inv, Units.coe_star]
  τ g := star g⁻¹
  s_act g a ha := by
    obtain ⟨u, hu⟩ := exists_unit_of_mem ha
    refine Subtype.ext ((coe_inv (u := g * u * star g) ?_).trans ?_)
    · rw [Units.val_mul, Units.val_mul, Units.coe_star, hu]
      exact (coe_sandwich (g : A) a).symm
    · refine Eq.trans ?_ (coe_sandwich ((star g⁻¹ : Aˣ) : A) (inv a)).symm
      rw [coe_inv hu, mul_inv_rev, mul_inv_rev, Units.val_mul, Units.val_mul, Units.coe_star,
        star_star, ← star_inv, Units.coe_star, mul_assoc]
  s_p := Subtype.ext ((coe_inv (u := 1) rfl).trans (by rw [inv_one]; rfl))
  fderiv_s := hasFDerivAt_inv_one.fderiv

/-- The invariant forms on the cone are the alternating forms on the self-adjoint elements that
are fixed by the unitary group. -/
noncomputable def invariantForms (n : ℕ) :
    ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n).invariants ≃ₗ[ℝ]
      (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1 :=
  SmoothAction.evalEquiv one_mem_squares action_transitive
    (nonempty_localSection (σ' := fun _ => 1) contDiffOn_const fun _ => rfl).some n

/-- The invariant forms on the cone are closed. -/
theorem d_eq_zero_of_invariant {n : ℕ} {η : smoothForms F (cone A) n}
    (hη : η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n).invariants) : d η = 0 :=
  (pointSymmetry A).d_eq_zero one_mem_squares action_transitive hη

end MathlibExt.HermitianSquares
