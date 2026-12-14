import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.KzHalfTurnFundRealIsFundSol

/-!
# `AnalyticChenKZODE`, step 10 of 12: `kzLocalMonodromyReal_hecke_quad`

Split from `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AnalyticChenKZODE.lean`.

Archimedean step: T1 kzLocalMonodromyReal_hecke_quad
-/

set_option autoImplicit false
open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge
namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
section ContinuousKZMonodromy
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- Local KZ half-turn monodromy `M_KZ(η₀) = S · Φ_S(η₀, 1)` at real hyperbolic `q₀ = exp(η₀)`. -/
noncomputable def kzLocalMonodromyReal {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℝ) (η₀ : ℝ) : Matrix n n ℝ :=
  S * kzHalfTurnFundReal S η₀ 1

/-- **Exact Hecke Quadratic for the Real Hyperbolic KZ Monodromy (`q₀ = exp(η₀)`):**
    `(M_KZ(η₀) - q₀ I)(M_KZ(η₀) + q₀⁻¹ I) = 0`. -/
theorem kzLocalMonodromyReal_hecke_quad {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℝ) (hS : S * S = 1) (η₀ : ℝ) :
    let q₀ := Real.exp η₀
    (kzLocalMonodromyReal S η₀ - q₀ • 1) * (kzLocalMonodromyReal S η₀ + q₀⁻¹ • 1) = 0 := by
  intro q₀
  have hM : kzLocalMonodromyReal S η₀ =
      ((Real.exp η₀ - Real.exp (-η₀)) / 2) • (1 : Matrix n n ℝ) +
        ((Real.exp η₀ + Real.exp (-η₀)) / 2) • S := by
    unfold kzLocalMonodromyReal kzHalfTurnFundReal
    rw [mul_one, Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_one, hS, add_comm]
  have hqi : q₀⁻¹ = Real.exp (-η₀) := (Real.exp_neg η₀).symm
  rw [hM, hqi]
  have hL : ((Real.exp η₀ - Real.exp (-η₀)) / 2) • (1 : Matrix n n ℝ) +
      ((Real.exp η₀ + Real.exp (-η₀)) / 2) • S - Real.exp η₀ • 1 =
      (-(Real.exp η₀ + Real.exp (-η₀)) / 2) • (1 - S) := by
    ext i j; simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]; ring
  have hR : ((Real.exp η₀ - Real.exp (-η₀)) / 2) • (1 : Matrix n n ℝ) +
      ((Real.exp η₀ + Real.exp (-η₀)) / 2) • S + Real.exp (-η₀) • 1 =
      ((Real.exp η₀ + Real.exp (-η₀)) / 2) • (1 + S) := by
    ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
  have hdiff : (1 - S) * (1 + S) = 0 := by
    rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_add, Matrix.mul_one, hS]
    abel
  rw [hL, hR, Matrix.smul_mul, Matrix.mul_smul, hdiff, smul_zero, smul_zero]

end ContinuousKZMonodromy
end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
