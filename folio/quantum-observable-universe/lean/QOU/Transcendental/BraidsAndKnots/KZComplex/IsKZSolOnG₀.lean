import QOU.Transcendental.BraidsAndKnots.KZComplex.CseriesKzM0
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `KZComplex`, step 7 of 11: `isKZSolOn_G₀`

Split from `QOU.Transcendental.BraidsAndKnots.KZComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isKZSolOn_G₀
-/


namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

section KZ


theorem isKZSolOn_G₀ (A B : R) (H : ℕ → R) (h0 : H 0 = 1) (hH : IsFormalGauge (kzM0 A B) H) :
    IsKZSolOn A B (G₀ A H) D₀ := by
  rintro z ⟨hz1, hz0⟩
  have hz1 : ‖z‖ < 1 := hz1
  have h := hasDerivAt_csolution (boundedOn_kzM0 A B) (boundedOn_kz_solution A B H h0 hH) hH
    hz0 hz1
  have hzne : z ≠ 0 := Complex.slitPlane_ne_zero hz0
  have h1 : (1 - z) ≠ 0 := by
    intro h; rw [sub_eq_zero] at h; rw [← h, norm_one] at hz1; exact lt_irrefl _ hz1
  have h2 : (z - 1) ≠ 0 := by rw [← neg_sub]; exact neg_ne_zero.2 h1
  unfold G₀
  convert h using 1
  on_goal 1 => (funext u; try (congr 2; try first | rfl | simp [kzM0]))
  rw [cseries_kzM0 A B hz1, ← smul_mul_assoc]
  congr 1
  unfold kzΩ
  rw [smul_sub, smul_smul, sub_eq_add_neg (z⁻¹ • A), ← neg_smul]
  congr 2
  field_simp
  ring


end KZ
end QOU.KZ.KZComplex
