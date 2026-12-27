import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.SignMulSelfPos

/-!
# Gauss's linking integral under a linear map

An invertible linear map of `ℝ³` multiplies Gauss's linking integral of two disjoint closed curves
by the sign of its determinant (`gaussInt_linear`). An invertible matrix is a product of
transvections, which are deformed to the identity, and of a diagonal matrix, which is deformed to
a diagonal matrix of signs.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real Matrix
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- **An invertible linear map multiplies Gauss's linking integral by the sign of its
determinant.** -/
theorem gaussInt_linear (A : Matrix (Fin 3) (Fin 3) ℝ) (hA : A.det ≠ 0) :
    ∀ {a b : ℝ} {γ η : ℝ → E3}, ClosedCurve a γ → ClosedCurve b η →
      (∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) →
      gaussInt a b (fun s => A *ᵥ γ s) (fun s => A *ᵥ η s) =
        SignType.sign A.det * gaussInt a b γ η := by
  refine Matrix.diagonal_transvection_induction_of_det_ne_zero (fun A => ∀ {a b : ℝ}
    {γ η : ℝ → E3}, ClosedCurve a γ → ClosedCurve b η →
      (∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) →
      gaussInt a b (fun s => A *ᵥ γ s) (fun s => A *ᵥ η s) =
        SignType.sign A.det * gaussInt a b γ η) A hA ?_ ?_ ?_
  · intro D hD a b γ η hγ hη hd
    have hDi : ∀ i, D i ≠ 0 := fun i h => hD (by
      rw [det_diagonal]; exact Finset.prod_eq_zero (Finset.mem_univ i) h)
    let S : Fin 3 → ℝ := fun i => SignType.sign (D i)
    have hS : ∀ i, S i ^ 2 = 1 := fun i => by
      rcases (hDi i).lt_or_gt with h | h <;> simp [S, sign_neg, sign_pos, h]
    let P : ℝ → Matrix (Fin 3) (Fin 3) ℝ := fun τ => diagonal fun i => (1 - τ) * S i + τ * D i
    have hP : Continuous P := by unfold P; fun_prop
    have h1 := gaussInt_path hγ hη hd hP fun τ hτ => by
      rw [det_diagonal]
      refine Finset.prod_ne_zero_iff.2 fun i _ h => ?_
      have h2 : 0 < S i * D i := sign_mul_self_pos (hDi i)
      have h3 := hS i
      have h4 : (1 - τ) + τ * (S i * D i) = 0 := by linear_combination S i * h - (1 - τ) * h3
      rcases hτ.1.eq_or_lt with h5 | h5
      · rw [← h5] at h4; norm_num at h4
      · have := mul_pos h5 h2
        linarith [hτ.2]
    have e0 : P 0 = diagonal S := by simp [P]
    have e1 : P 1 = diagonal D := by simp [P]
    rw [e0, e1] at h1
    rw [← h1, gaussInt_signs hγ hη hS, det_diagonal, det_diagonal]
    congr 1
    simp only [S, Fin.prod_univ_three, sign_mul, SignType.coe_mul]
  · intro t a b γ η hγ hη hd
    let P : ℝ → Matrix (Fin 3) (Fin 3) ℝ := fun τ => 1 + τ • Matrix.single t.i t.j t.c
    have hP : Continuous P := by unfold P; fun_prop
    have hPt : ∀ τ, P τ = transvection t.i t.j (τ * t.c) := fun τ => by
      simp [P, transvection, Matrix.smul_single]
    have h1 := gaussInt_path hγ hη hd hP fun τ _ => by
      rw [hPt, det_transvection_of_ne _ _ t.hij]; exact one_ne_zero
    have e0 : P 0 = 1 := by simp [P]
    have e1 : P 1 = t.toMatrix := by rw [hPt, one_mul]; rfl
    rw [e0, e1] at h1
    simp only [one_mulVec] at h1
    rw [← h1, TransvectionStruct.det, sign_one, SignType.coe_one, one_mul]
  · intro A B hA hB iA iB a b γ η hγ hη hd
    have h1 := iA (closedCurve_mulVec hγ B) (closedCurve_mulVec hη B)
      fun s hs t ht => mulVec_ne hB (hd s hs t ht)
    simp only [mulVec_mulVec] at h1
    rw [h1, iB hγ hη hd, det_mul, sign_mul, SignType.coe_mul, mul_assoc]

end MathlibExt.KhesinClosed
