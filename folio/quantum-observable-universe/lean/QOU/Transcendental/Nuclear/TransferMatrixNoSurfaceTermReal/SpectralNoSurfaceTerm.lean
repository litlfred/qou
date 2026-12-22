import QOU.Transcendental.Nuclear.TransferMatrixNoSurfaceTermReal.NoSurfaceTerm
import QOU.Nuclear.TransferMatrixNoSurfaceTerm
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `TransferMatrixNoSurfaceTermReal`, step 4 of 5: `spectral_no_surface_term`

Split from `QOU.Transcendental.Nuclear.TransferMatrixNoSurfaceTermReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 spectral_no_surface_term
-/


namespace QOU.Nuclear.TransferMatrixNoSurfaceTerm

open Filter Topology Finset


/-- **A dominant-eigenvalue log trace has no surface term.** -/
theorem spectral_no_surface_term {m : ℕ} (c lam : Fin m → ℝ) (i₀ : Fin m) (hlam : 0 < lam i₀)
    (hc : 0 < c i₀) (hdom : ∀ i, i ≠ i₀ → |lam i| < lam i₀) (a b c' : ℝ) (η : ℕ → ℝ)
    (hη : Tendsto η atTop (𝓝 0))
    (h : ∀ A : ℕ, Real.log (∑ i, c i * lam i ^ A) = a * A - b * (A : ℝ) ^ ((2 : ℝ) / 3) + c' + η A) :
    a = Real.log (lam i₀) ∧ b = 0 := by
  have ht := log_spectral_sum_sub_tendsto c lam i₀ hlam hc hdom
  set ε : ℕ → ℝ := fun A => Real.log (∑ i, c i * lam i ^ A) - A * Real.log (lam i₀)
    - Real.log (c i₀) with hεdef
  have hε : Tendsto ε atTop (𝓝 0) := by
    have := ht.sub_const (Real.log (c i₀))
    simpa [hεdef] using this
  exact no_surface_term (Real.log (lam i₀)) (Real.log (c i₀)) a b c' ε η hε hη
    (Eventually.of_forall fun A => by rw [← h A]; simp only [hεdef]; ring)


end QOU.Nuclear.TransferMatrixNoSurfaceTerm
