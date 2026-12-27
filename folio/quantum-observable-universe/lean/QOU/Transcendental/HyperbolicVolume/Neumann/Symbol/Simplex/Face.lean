import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DiagAt
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralPartial

/-!
# The faces of a tetrahedron

Archimedean step: T3 exists_hasFDerivAt_face
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set
open QOU.Archimedean.HyperbolicManifoldVolume

/-- The integral of `h ∧ dl` over the triangle, for a map `B` from the triangle to `SL(2, ℂ)`. -/
noncomputable def faceInt (B : (Fin 2 → ℝ) → SL2C) (l : (Fin 2 → ℝ) → ℂ) : ℂ :=
  ∫ r in corner ℝ 2, (diagAt B r (Pi.single 0 1) * fderiv ℝ l r (Pi.single 1 1) - diagAt B r (Pi.single 1 1) * fderiv ℝ l r (Pi.single 0 1))

/-- The derivative of a face. -/
theorem exists_hasFDerivAt_face (i : Fin 4) : ∃ L : (Fin 2 → ℝ) →L[ℝ] Fin 3 → ℝ, (∀ r, HasFDerivAt (face i) L r) ∧
    ∀ k, L (Pi.single k 1) = faceEdge i k := by
  have hasFDerivAt_vecThree : ∀ {f₀ f₁ f₂ : (Fin 2 → ℝ) → ℝ} {L₀ L₁ L₂ : (Fin 2 → ℝ) →L[ℝ] ℝ} {r : Fin 2 → ℝ}, HasFDerivAt f₀ L₀ r →
      HasFDerivAt f₁ L₁ r → HasFDerivAt f₂ L₂ r → HasFDerivAt (fun r => ![f₀ r, f₁ r, f₂ r]) (ContinuousLinearMap.pi ![L₀, L₁, L₂]) r :=
    fun h₀ h₁ h₂ => hasFDerivAt_pi.2 fun j => by
      fin_cases j
      exacts [h₀, h₁, h₂]
  have pi_single_two : ∀ {L₀ L₁ L₂ : (Fin 2 → ℝ) →L[ℝ] ℝ} (k : Fin 2),
      ContinuousLinearMap.pi ![L₀, L₁, L₂] (Pi.single k 1) = ![L₀ (Pi.single k 1), L₁ (Pi.single k 1), L₂ (Pi.single k 1)] := fun k => by
    funext j; fin_cases j <;> rfl
  let X : Fin 2 → (Fin 2 → ℝ) →L[ℝ] ℝ := fun k => ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 2 => ℝ) k
  have hX : ∀ k r, HasFDerivAt (fun q : Fin 2 → ℝ => q k) (X k) r := fun k r => hasFDerivAt_apply k r
  have hX' : ∀ k l, X k (Pi.single l 1) = if k = l then 1 else 0 := fun k l => Pi.single_apply _ _ _
  have v0 : (Pi.single 0 1 : Fin 3 → ℝ) = ![1, 0, 0] := by funext j; fin_cases j <;> rfl
  have v1 : (Pi.single 1 1 : Fin 3 → ℝ) = ![0, 1, 0] := by funext j; fin_cases j <;> rfl
  have v2 : (Pi.single 2 1 : Fin 3 → ℝ) = ![0, 0, 1] := by funext j; fin_cases j <;> rfl
  fin_cases i
  · refine ⟨_, fun r => hasFDerivAt_vecThree (((hX 0 r).const_sub 1).sub (hX 1 r)) (hX 0 r) (hX 1 r), fun k => ?_⟩
    rw [pi_single_two]
    fin_cases k <;> simp [faceEdge, v0, v1, v2, hX']
  · refine ⟨_, fun r => hasFDerivAt_vecThree (hasFDerivAt_const 0 r) (hX 0 r) (hX 1 r), fun k => ?_⟩
    rw [pi_single_two]
    fin_cases k <;> simp [faceEdge, v1, v2, hX']
  · refine ⟨_, fun r => hasFDerivAt_vecThree (hX 0 r) (hasFDerivAt_const 0 r) (hX 1 r), fun k => ?_⟩
    rw [pi_single_two]
    fin_cases k <;> simp [faceEdge, v0, v2, hX']
  · refine ⟨_, fun r => hasFDerivAt_vecThree (hX 0 r) (hX 1 r) (hasFDerivAt_const 0 r), fun k => ?_⟩
    rw [pi_single_two]
    fin_cases k <;> simp [faceEdge, v0, v1, hX']

end QOU.HyperbolicVolume.Neumann
