import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.SignedPermutation

/-!
# Gauss's linking integral under a linear map

An invertible linear map of `ℝ³` multiplies Gauss's linking integral of two disjoint closed curves
by the sign of its determinant (`gaussInt_linear`). The images of the three basis vectors are
replaced one after the other by basis vectors, up to sign, along segments on which the determinant
keeps its sign. This deforms the map to an isometry, for which the integral is computed.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- **An invertible linear map multiplies Gauss's linking integral by the sign of its
determinant.** -/
theorem gaussInt_linear (f : E3 →ₗ[ℝ] E3) (hf : LinearMap.det f ≠ 0) {a b : ℝ} {γ η : ℝ → E3}
    (hγ : ClosedCurve a γ) (hη : ClosedCurve b η)
    (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) :
    gaussInt a b (fun s => f (γ s)) (fun s => f (η s)) =
      SignType.sign (LinearMap.det f) * gaussInt a b γ η := by
  let c : Fin 3 → E3 := fun i => f (Pi.single i 1)
  have hc : colMap c = f := colMap_columns f
  rw [← hc] at hf ⊢
  obtain ⟨j₀, s₀, h0, p0⟩ := exists_basis_vector c 0 hf
  have g0 := gaussInt_update hγ hη hd c 0 _ p0
  obtain ⟨j₁, s₁, h1, p1⟩ := exists_basis_vector _ 1 (right_ne_zero_of_mul p0.ne')
  have g1 := gaussInt_update hγ hη hd _ 1 _ p1
  obtain ⟨j₂, s₂, h2, p2⟩ := exists_basis_vector _ 2 (right_ne_zero_of_mul p1.ne')
  have g2 := gaussInt_update hγ hη hd _ 2 _ p2
  have e : Function.update (Function.update (Function.update c 0 (s₀ • (Pi.single j₀ 1 : E3))) 1
      (s₁ • (Pi.single j₁ 1 : E3))) 2 (s₂ • (Pi.single j₂ 1 : E3)) =
      fun i => ![s₀, s₁, s₂] i • (Pi.single (![j₀, j₁, j₂] i) 1 : E3) := by
    funext i; fin_cases i <;> simp [Function.update]
  have hD := right_ne_zero_of_mul p2.ne'
  have hS : 0 < LinearMap.det (colMap c) * LinearMap.det (colMap (Function.update
      (Function.update (Function.update c 0 (s₀ • (Pi.single j₀ 1 : E3)))
        1 (s₁ • (Pi.single j₁ 1 : E3))) 2 (s₂ • (Pi.single j₂ 1 : E3)))) := by
    have h3 := mul_pos (mul_pos p0 p1) p2
    have h4 : 0 < (LinearMap.det (colMap (Function.update c 0 (s₀ • (Pi.single j₀ 1 : E3)))) *
      LinearMap.det (colMap (Function.update (Function.update c 0 (s₀ • (Pi.single j₀ 1 : E3))) 1
        (s₁ • (Pi.single j₁ 1 : E3))))) ^ 2 := pow_pos (abs_pos.2 p1.ne') 2 |>.trans_eq (sq_abs _)
    refine pos_of_mul_pos_left (b := (LinearMap.det (colMap (Function.update c 0
      (s₀ • (Pi.single j₀ 1 : E3)))) * LinearMap.det (colMap (Function.update (Function.update c 0
        (s₀ • (Pi.single j₀ 1 : E3))) 1 (s₁ • (Pi.single j₁ 1 : E3))))) ^ 2) ?_ h4.le
    refine h3.trans_eq ?_
    ring
  rw [g0, g1, g2]
  rw [e] at hD hS ⊢
  obtain ⟨iso, sq⟩ := signed_permutation (j := ![j₀, j₁, j₂]) (s := ![s₀, s₁, s₂])
    (fun i => by fin_cases i <;> assumption) hD
  rw [gaussInt_isometry hγ hη iso]
  congr 1
  rcases mul_self_eq_one_iff.1 ((pow_two _).symm.trans sq) with h | h
  · rw [h, mul_one] at hS
    rw [h, sign_pos hS, SignType.coe_one]
  · rw [h, mul_neg_one, neg_pos] at hS
    rw [h, sign_neg hS, SignType.coe_neg_one]

end MathlibExt.KhesinClosed
