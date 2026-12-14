import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.TendstoEulerOrderedProdIsFundSol

/-!
# `AnalyticChenKZODE`, step 9 of 12: `kzHalfTurnFundReal_isFundSol`

Split from `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AnalyticChenKZODE.lean`.

Archimedean step: T1 kzHalfTurnFundReal_isFundSol
-/

set_option autoImplicit false
open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge
namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

/-! ## §2. Continuous KZ Half-Turn ODE Fundamental Solution & Exact KZ–Hecke Trace Agreement -/

section ContinuousKZMonodromy

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- Exact continuous fundamental solution `Φ_S(η, t) = cosh(η t) I + sinh(η t) S` on `[0, 1]`
    for any involutive residue matrix `S` (`S * S = 1`) at real hyperbolic parameter `η₀`. -/
noncomputable def kzHalfTurnFundReal {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℝ) (η₀ t : ℝ) : Matrix n n ℝ :=
  ((Real.exp (η₀ * t) + Real.exp (-(η₀ * t))) / 2) • (1 : Matrix n n ℝ) +
    ((Real.exp (η₀ * t) - Real.exp (-(η₀ * t))) / 2) • S

/-- **Continuous ODE Proof (`IsLinearFundSol`) at Real Hyperbolic `q₀ = exp(η₀)`:**
    `kzHalfTurnFundReal S η₀` solves `Φ'(t) = (η₀ • S) * Φ(t)`, `Φ(0) = I`, on `[0, 1]`. -/
theorem kzHalfTurnFundReal_isFundSol {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℝ) (hS : S * S = 1) (η₀ : ℝ) :
    IsLinearFundSol (fun _ => η₀ • S) (kzHalfTurnFundReal S η₀) := by
  refine ⟨by simp [kzHalfTurnFundReal], fun t _ => ?_⟩
  have hd1 : HasDerivAt (fun s : ℝ => Real.exp (η₀ * s)) (η₀ * Real.exp (η₀ * t)) t := by
    simpa [mul_comm] using ((hasDerivAt_id t).const_mul η₀).exp
  have hd2 : HasDerivAt (fun s : ℝ => Real.exp (-(η₀ * s))) (-(η₀ * Real.exp (-(η₀ * t)))) t := by
    simpa [mul_comm] using ((hasDerivAt_id t).const_mul η₀).neg.exp
  have hc : HasDerivAt (fun s : ℝ => (Real.exp (η₀ * s) + Real.exp (-(η₀ * s))) / 2)
      (η₀ * ((Real.exp (η₀ * t) - Real.exp (-(η₀ * t))) / 2)) t := by
    convert (hd1.add hd2).div_const 2 using 1; ring
  have hs : HasDerivAt (fun s : ℝ => (Real.exp (η₀ * s) - Real.exp (-(η₀ * s))) / 2)
      (η₀ * ((Real.exp (η₀ * t) + Real.exp (-(η₀ * t))) / 2)) t := by
    convert (hd1.sub hd2).div_const 2 using 1; ring
  have htot := ((hc.smul_const (1 : Matrix n n ℝ)).add (hs.smul_const S)).hasDerivWithinAt
    (s := Icc (0 : ℝ) 1)
  refine htot.congr_deriv ?_
  unfold kzHalfTurnFundReal
  rw [Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_one,
      Matrix.smul_mul, Matrix.mul_smul, hS, smul_smul, smul_smul, add_comm]

end ContinuousKZMonodromy
end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
