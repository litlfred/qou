import QOU.Transcendental.MathlibExt.StraightTraceClass.TrivialMapEqZeroOfStraightClass

/-!
# The straight classes of the standard trace forms

The standard forms of a trace on `A` give classes on the homology of a group mapping to the units. They
are additive, natural for homomorphisms of C*-algebras, and vanish in degree at least two when `A` is
commutative.

Archimedean step: T3 `MathlibExt.HermitianSquares.invForm_traceInvariants_apply`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]

/-- **The invariant form of a trace**: its value at `u` is the trace of the standard form of `u⁻¹ v₁, …, u⁻¹ v_p`. -/
theorem invForm_traceInvariants_apply (p : ℕ) (τ : traces A) (a : Herm A) (ha : a ∈ squares A) (u : Aˣ) (hu : (u : A) = a)
    (v : Fin p → Herm A) : (invForm (traceInvariants p τ)).1 a v = τ.1 (standardForm ℝ A p fun i => ((u⁻¹ : Aˣ) : A) * v i) := by
  obtain ⟨g, hg⟩ := ha
  have ha' : (action A).act g 1 = a := Subtype.ext ((sandwich_one (g : A)).trans hg.symm)
  have h₁ := ((action A).mem_invariants_iff (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) (invForm (traceInvariants p τ))).1
    ((invariantForms p).symm (traceInvariants p τ)).2 g 1 one_mem_squares
  have h₂ : (invForm (traceInvariants p τ)).1 1 = hermTraceForm p τ.1 := invariantForms_symm_apply_one _
  rw [ha', h₂] at h₁
  rw [← h₁]
  have h₃ : fderiv ℝ ((action A).act g⁻¹) a = sandwich ((g⁻¹ : Aˣ) : A) (star ((g⁻¹ : Aˣ) : A)) :=
    (sandwich ((g⁻¹ : Aˣ) : A) (star ((g⁻¹ : Aˣ) : A))).fderiv
  have h₄ : (action A).transport (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) g a (hermTraceForm p τ.1) v =
      hermTraceForm p τ.1 fun i => sandwich ((g⁻¹ : Aˣ) : A) (star ((g⁻¹ : Aˣ) : A)) (v i) := by
    rw [← h₃]; rfl
  rw [h₄, hermTraceForm_apply]
  have hgu : u = g * star g := Units.ext (hu.trans hg)
  let c : A →ₐ[ℝ] A := MulSemiringAction.toAlgHom ℝ A (ConjAct.toConjAct (star g)⁻¹)
  have hc (x : A) : c x = ((star g)⁻¹ : Aˣ) * x * (star g : Aˣ) := by
    refine (ConjAct.units_smul_def _ _).trans ?_
    rw [ConjAct.ofConjAct_toConjAct, inv_inv]
  have h₅ : (fun i => ((u⁻¹ : Aˣ) : A) * v i) =
      fun i => c ((sandwich ((g⁻¹ : Aˣ) : A) (star ((g⁻¹ : Aˣ) : A)) (v i) : Herm A) : A) := funext fun i => by
    rw [hc, coe_sandwich, hgu, mul_inv_rev, Units.val_mul, ← Units.coe_star, star_inv]
    simp only [mul_assoc, Units.inv_mul, mul_one]
  rw [h₅, ← map_standardForm, hc, τ.2, ← mul_assoc, Units.mul_inv, one_mul]

end MathlibExt.HermitianSquares
