import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.KzMonodromyTraceEqHeckeReal

/-!

The earlier steps of this file are a chain of modules under `AnalyticChenKZODE/`, one
archimedean step each (issue #12834).

Archimedean step: T1 kzMonodromy_trace_eq_hecke_complex
-/

set_option autoImplicit false
open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge
namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
section ContinuousKZMonodromy
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- Complex KZ half-turn fundamental solution `Φ_S(ħ_KZ, t) = cosh(iπħ_KZ t) I + sinh(iπħ_KZ t) S`
    for `q = exp(i π ħ_KZ)`. -/
noncomputable def kzHalfTurnFundComplex {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℂ) (ħKZ : ℂ) (t : ℝ) : Matrix n n ℂ :=
  let θ := Complex.I * Real.pi * ħKZ
  ((Complex.exp (θ * t) + Complex.exp (-(θ * t))) / 2) • (1 : Matrix n n ℂ) +
    ((Complex.exp (θ * t) - Complex.exp (-(θ * t))) / 2) • S

/-- Complex KZ half-turn monodromy `M_KZ(ħ_KZ) = S · Φ_S(ħ_KZ, 1)`. -/
noncomputable def kzLocalMonodromyComplex {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℂ) (ħKZ : ℂ) : Matrix n n ℂ :=
  S * kzHalfTurnFundComplex S ħKZ 1

/-- **Exact Complex KZ–Hecke Monodromy Trace Agreement at `q = exp(i π ħ_KZ)`**
    across all elementary generators of `B_3` (`[2,1]`) and `B_4` (`[2,2]`). -/
theorem kzMonodromy_trace_eq_hecke_complex (ħKZ : ℂ) :
    let q := Complex.exp (Complex.I * Real.pi * ħKZ)
    Matrix.trace (kzLocalMonodromyComplex (kzOmega01 : Matrix (Fin 2) (Fin 2) ℂ) ħKZ) =
      Matrix.trace (heckeB3_21_T0 q q⁻¹) ∧
    Matrix.trace (kzLocalMonodromyComplex (kzOmega12 : Matrix (Fin 2) (Fin 2) ℂ) ħKZ) =
      Matrix.trace (heckeB3_21_T1 q q⁻¹) ∧
    Matrix.trace (kzLocalMonodromyComplex (kzOmega01 : Matrix (Fin 2) (Fin 2) ℂ) ħKZ) =
      Matrix.trace (heckeB4_22_T2 q q⁻¹) := by
  intro q
  have hprops := kzOmega_involutive_traceless_and_4T (R := ℂ)
  have htr : ∀ (S : Matrix (Fin 2) (Fin 2) ℂ), S * S = 1 → Matrix.trace S = 0 →
      Matrix.trace (kzLocalMonodromyComplex S ħKZ) = q - q⁻¹ := by
    intro S hS hSt
    unfold kzLocalMonodromyComplex kzHalfTurnFundComplex
    simp only [Complex.ofReal_one, mul_one]
    rw [Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_one, hS,
      Matrix.trace_add, Matrix.trace_smul, Matrix.trace_smul, hSt, Matrix.trace_one,
      Fintype.card_fin, Nat.cast_ofNat, smul_eq_mul, smul_eq_mul, mul_zero, zero_add,
      Complex.exp_neg]
    dsimp [q]; ring
  rw [htr _ hprops.1 hprops.2.2.2.1, htr _ hprops.2.1 hprops.2.2.2.2.1,
    (heckeB3_21_trace_gen q q⁻¹).1, (heckeB3_21_trace_gen q q⁻¹).2,
    (heckeB4_22_trace_gen q q⁻¹).2.2]
  exact ⟨rfl, rfl, rfl⟩

end ContinuousKZMonodromy

end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
