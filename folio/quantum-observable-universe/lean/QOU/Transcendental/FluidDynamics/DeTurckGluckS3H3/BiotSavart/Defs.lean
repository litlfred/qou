import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus

/-!
# DeTurck–Gluck, Theorem 2: the Biot–Savart integrals on the 3-sphere and in hyperbolic 3-space: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics

namespace S3

/-- **The Biot–Savart integral on `S³` with left translation**, which is the identity in the frame. -/
noncomputable def leftBS (V : S3 → T3) (y : S3) : T3 :=
  ∫ x, DeTurckGluck.cross (V x) (deriv (fun α => -(1 / (4 * π ^ 2)) * (π - α) * cot α) (dist x y) • gradDist x y) ∂vol
    - (1 / (4 * π ^ 2)) • ∫ x, V x ∂vol
    + (2 : ℝ) • grad (fun y => ∫ x, inner ℝ (V x)
        (deriv (fun α => -(1 / (16 * π ^ 2)) * α * (2 * π - α)) (dist x y) • gradDist x y) ∂vol) y

/-- **The Biot–Savart integral on `S³` with parallel transport.** -/
noncomputable def BS (V : S3 → T3) : S3 → T3 := DeTurckGluck.biotSavartM DeTurckGluck.sphereSpace univ V

/-- `∫ div V(x) ϕ₀(x, y) dx`. -/
noncomputable def pot (V : S3 → T3) (y : S3) : ℝ := ∫ x, div V x * (-(1 / (4 * π ^ 2)) * (π - dist x y) * cot (dist x y)) ∂vol

end S3

end QOU.FluidDynamics

open MeasureTheory Set Real

namespace QOU.FluidDynamics

namespace H3

/-- **The Biot–Savart integral on `H³` with parallel transport.** -/
noncomputable def BS (V : H3 → T3) : H3 → T3 := DeTurckGluck.biotSavartM DeTurckGluck.hyperbolicSpace univ V

/-- `∫ div V(x) ϕ₀(x, y) dx`, `ϕ₀(α) = -coth α / (4π)`. -/
noncomputable def pot (V : H3 → T3) (y : H3) : ℝ := ∫ x, div V x * (-(1 / (4 * π)) * (cosh (dist x y) / sinh (dist x y))) ∂vol

end H3

end QOU.FluidDynamics

open MeasureTheory Set Real

namespace QOU.FluidDynamics

namespace DeTurckGluck

/-- **DeTurck–Gluck, Theorem 2, on `S³`.** -/
def BiotSavartS3 : Prop :=
  (∀ (n : ℕ∞) (V : S3 → S3.T3), 1 ≤ n → S3.CDiff n V →
    S3.CDiff n (S3.BS V) ∧ MemLp (S3.BS V) 2 S3.vol ∧ (∀ y, S3.div (S3.BS V) y = 0) ∧
    ((∃ f : S3 → ℝ, S3.CDiff 1 f ∧ ∀ x, V x = S3.grad f x) → ∀ y, S3.BS V y = 0) ∧
    S3.CDiff 1 (S3.pot V) ∧ (∀ y, S3.curl (S3.BS V) y = V y - S3.grad (S3.pot V) y) ∧
    ((∀ x, S3.div V x = 0) → ∀ y, S3.curl (S3.BS V) y = V y) ∧
    ∀ y, S3.leftBS V y = S3.BS V y) ∧
  ∀ A : (S3 → S3.T3) → S3 → S3.T3,
    (∀ V W, S3.CDiff ⊤ V → S3.CDiff ⊤ W → A (V + W) = A V + A W) → (∀ V, S3.CDiff ⊤ V → S3.CDiff 1 (A V)) →
    (∀ V, S3.CDiff ⊤ V → ∀ y, S3.div (A V) y = 0) → (∀ f : S3 → ℝ, S3.CDiff ⊤ f → A (S3.grad f) = 0) →
    (∀ V, S3.CDiff ⊤ V → (∀ x, S3.div V x = 0) → ∀ y, S3.curl (A V) y = V y) →
    ∀ V, S3.CDiff ⊤ V → A V = S3.BS V

/-- **DeTurck–Gluck, Theorem 2, on `H³`**, corrected as the header explains. -/
def BiotSavartH3 : Prop :=
  ∀ (n : ℕ∞) (V : H3 → H3.T3), 1 ≤ n → H3.CDiff n V → HasCompactSupport V →
    H3.CDiff n (H3.BS V) ∧ (∀ y, H3.div (H3.BS V) y = 0) ∧
    ((∃ f : H3 → ℝ, H3.CDiff 1 f ∧ ∀ x, V x = H3.grad f x) → ∀ y, H3.BS V y = 0) ∧
    H3.CDiff 1 (H3.pot V) ∧ (∀ y, H3.curl (H3.BS V) y = V y - H3.grad (H3.pot V) y) ∧
    ((∀ x, H3.div V x = 0) →
      MemLp (H3.BS V) 2 H3.vol ∧ (∀ y, H3.curl (H3.BS V) y = V y) ∧
      ∀ W : H3 → H3.T3, H3.CDiff 1 W → MemLp W 2 H3.vol → (∀ y, H3.div W y = 0) → (∀ y, H3.curl W y = V y) → W = H3.BS V)

/-- **DeTurck–Gluck, Theorem 2.** -/
def BiotSavartIntegrals : Prop := BiotSavartS3 ∧ BiotSavartH3

end DeTurckGluck

end QOU.FluidDynamics
