import QOU.Transcendental.MathlibExt.HermitianTranslates.HasFDerivAtTranslate

/-!
# Forms on the cone of Hermitian squares as functions on the group of units

Let `A` be a real Banach algebra with a continuous involution.  A form `η` on the self-adjoint
elements gives, for each tuple `v` of self-adjoint elements, a function on the units of `A`: the
value at `1` of the translate of `η` by `g`, evaluated at `v`.  The exterior derivative of `η`
corresponds to the alternating sum of the derivatives of these functions along the left-invariant
vector fields `g ↦ g xᵢ/2`.  There is no term with a bracket.

* `HermitianSquares.translate`: the function of a form and a tuple.
* `HermitianSquares.translate_mul`: right translation by a unit.
* `HermitianSquares.translate_extDeriv`: the exterior derivative.

Archimedean step: T3 `HermitianSquares.translate_extDeriv`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms InvariantDerivative
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- **The exterior derivative of a form on the cone in terms of functions on the group.** -/
theorem translate_extDeriv {η : Herm A → Herm A [⋀^Fin n]→L[ℝ] F} {g : Aˣ}
    (hη : DifferentiableAt ℝ η (sandwich (g : A) (star (g : A)) 1)) (v : Fin (n + 1) → Herm A) :
    translate (extDeriv η) v (g : A) = ∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) •
      fderiv ℝ (translate η (i.removeNth v)) g ((2⁻¹ : ℝ) • ((g : A) * v i)) := by
  let q : A := star (↑g⁻¹ : A) * ↑g⁻¹
  have hq : star q = q := by rw [star_mul, star_star]
  have hgq : star (g : A) * q = ↑g⁻¹ := by
    rw [← mul_assoc, ← star_mul, g.inv_mul, star_one, one_mul]
  have hpq : ((sandwich (g : A) (star (g : A)) (1 : Herm A) : Herm A) : A) * q = 1 := by
    rw [sandwich_one, mul_assoc, hgq, g.mul_inv]
  have hqp : q * ((sandwich (g : A) (star (g : A)) (1 : Herm A) : Herm A) : A) = 1 := by
    have h := congrArg star hpq
    rwa [star_mul, hq, star_one, show star _ = _ from
      (sandwich (g : A) (star (g : A)) (1 : Herm A)).2] at h
  let s : Herm A →ₗ[ℝ] A :=
    { toFun := fun x => (2⁻¹ : ℝ) • ((x : A) * q)
      map_add' := fun x y => by rw [Submodule.coe_add, add_mul, smul_add]
      map_smul' := fun c x => by
        rw [Submodule.coe_smul, smul_mul_assoc, smul_comm, RingHom.id_apply] }
  have hs (x y : Herm A) : sandwichDeriv A y (s x) =
      proj A ((2⁻¹ : ℝ) • ((x : A) * q * y + y * q * x)) := by
    rw [sandwichDeriv_apply]
    congr 1
    change (2⁻¹ : ℝ) • ((x : A) * q) * y + y * star ((2⁻¹ : ℝ) • ((x : A) * q)) = _
    rw [star_smul, star_trivial, star_mul, hq, show star (x : A) = x from x.2, smul_mul_assoc,
      mul_smul_comm, smul_add, mul_assoc (y : A)]
  refine (extDeriv_apply_eq (L := fun c : A => sandwich c (star c)) hη hasFDerivAt_sandwich
    sandwich_one_eq s (fun x => ?_) (fun x y => ?_)
    fun j => sandwich (g : A) (star (g : A)) (v j)).trans ?_
  · rw [hs, mul_assoc, hqp, hpq, mul_one, one_mul, ← two_smul ℝ (x : A), smul_smul,
      inv_mul_cancel₀ two_ne_zero, one_smul, proj_coe]
  · rw [hs, hs, add_comm]
  · refine Finset.sum_congr rfl fun i _ => congrArg _ ?_
    refine Eq.trans ?_ (((hasFDerivAt_translate hη (i.removeNth v)).2
      (s (sandwich (g : A) (star (g : A)) (v i)))).symm.trans (congrArg _ ?_))
    · rfl
    · change (2⁻¹ : ℝ) • ((sandwich (g : A) (star (g : A)) (v i) : A) * q) * g = _
      rw [coe_sandwich, smul_mul_assoc, mul_assoc _ (star (g : A)) q, hgq, mul_assoc _ (↑g⁻¹ : A),
        g.inv_mul, mul_one]

end MathlibExt.HermitianSquares
