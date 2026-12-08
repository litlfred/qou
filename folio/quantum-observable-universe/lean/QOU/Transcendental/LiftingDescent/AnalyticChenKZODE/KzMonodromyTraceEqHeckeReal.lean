import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.KzLocalMonodromyRealHeckeQuad

/-!
# `AnalyticChenKZODE`, step 11 of 12: `kzMonodromy_trace_eq_hecke_real`

Split from `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AnalyticChenKZODE.lean`.

Archimedean step: T1 kzMonodromy_trace_eq_hecke_real
-/

set_option autoImplicit false
open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge
namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
section ContinuousKZMonodromy
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- **Exact Real-Hyperbolic KZ–Hecke Monodromy Trace Agreement on `B_3` (`[2,1]`) and `B_4` (`[2,2]`):**
    at `q₀ = exp(η₀)`, the continuous KZ half-turn monodromy trace around every elementary braid
    generator agrees identically with the Hecke representation trace `q₀ - q₀⁻¹`. -/
theorem kzMonodromy_trace_eq_hecke_real (η₀ : ℝ) :
    let q₀ := Real.exp η₀
    Matrix.trace (kzLocalMonodromyReal (kzOmega01 : Matrix (Fin 2) (Fin 2) ℝ) η₀) =
      Matrix.trace (heckeB3_21_T0 q₀ q₀⁻¹) ∧
    Matrix.trace (kzLocalMonodromyReal (kzOmega12 : Matrix (Fin 2) (Fin 2) ℝ) η₀) =
      Matrix.trace (heckeB3_21_T1 q₀ q₀⁻¹) ∧
    Matrix.trace (kzLocalMonodromyReal (kzOmega01 : Matrix (Fin 2) (Fin 2) ℝ) η₀) =
      Matrix.trace (heckeB4_22_T2 q₀ q₀⁻¹) := by
  intro q₀
  have hprops := kzOmega_involutive_traceless_and_4T (R := ℝ)
  have htr : ∀ (S : Matrix (Fin 2) (Fin 2) ℝ), S * S = 1 → Matrix.trace S = 0 →
      Matrix.trace (kzLocalMonodromyReal S η₀) = q₀ - q₀⁻¹ := by
    intro S hS hSt
    unfold kzLocalMonodromyReal kzHalfTurnFundReal
    rw [mul_one, Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_one, hS,
      Matrix.trace_add, Matrix.trace_smul, Matrix.trace_smul, hSt, Matrix.trace_one,
      Fintype.card_fin, Nat.cast_ofNat, smul_eq_mul, smul_eq_mul, mul_zero, zero_add,
      Real.exp_neg]
    dsimp [q₀]; ring
  rw [htr _ hprops.1 hprops.2.2.2.1, htr _ hprops.2.1 hprops.2.2.2.2.1,
    (heckeB3_21_trace_gen q₀ q₀⁻¹).1, (heckeB3_21_trace_gen q₀ q₀⁻¹).2,
    (heckeB4_22_trace_gen q₀ q₀⁻¹).2.2]
  exact ⟨rfl, rfl, rfl⟩

end ContinuousKZMonodromy
end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
