import QOU.Transcendental.Bridges.Gamma.GammaMonomial.RealiseTuplePiGammaSucc
import QOU.Core.GammaMonomialCuts
import QOU.Transcendental.Realisation.MonomialAlgebraicRealisation
import QOU.Transcendental.Bridges.Gamma.GammaRat
import QOU.Transcendental.Bridges.Periods.Pi
import Mathlib.RingTheory.Algebraic.Integral

/-!
# `GammaMonomial`, step 4 of 4: `gammaMonomialAlgebraicCut_iff`

Split from `QOU.Transcendental.Bridges.Gamma.GammaMonomial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gammaMonomialAlgebraicCut_iff
-/


namespace QOU.Transcendental.Bridges.Gamma.GammaMonomial

open QOU.Core.LawvereCut QOU.Core.GammaStep QOU.Core.GammaMonomialCuts
open QOU.Core.MonomialAlgebraicCut QOU.Core.PeriodTranscendenceCuts
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation
open QOU.Transcendental.Realisation.MonomialAlgebraicRealisation
variable {k : ℕ}


/-- **Bridge.** The Γ-monomial cut form is algebraicity of `√π^b ∏ Γ(aⱼ)^{mⱼ}`. -/
theorem gammaMonomialAlgebraicCut_iff (b : ℤ) (a : Fin k → ℚ) (ha : ∀ j, 0 < a j)
    (m : Fin k → ℤ) :
    GammaMonomialAlgebraicCut b a ha m ↔
      IsAlgebraic ℚ (Real.sqrt Real.pi ^ b * ∏ j, Real.Gamma (a j) ^ m j) := by
  have hpos : ∀ i, realiseTuple (piGammaCuts a ha) (piGammaCuts_located a ha) i ≠ 0 := by
    intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · rw [realiseTuple_piGamma_zero]; exact Real.pi_ne_zero
    · rw [realiseTuple_piGamma_succ]
      exact (Real.Gamma_pos_of_pos (by exact_mod_cast ha j)).ne'
  rw [GammaMonomialAlgebraicCut, monomialAlgebraicCut_iff _ _ _ hpos, Fin.prod_univ_succ]
  simp only [squaredExponents, Fin.cons_zero, Fin.cons_succ, realiseTuple_piGamma_zero,
    realiseTuple_piGamma_succ]
  have hsq : Real.pi ^ b * ∏ j, Real.Gamma (a j) ^ (2 * m j) =
      (Real.sqrt Real.pi ^ b * ∏ j, Real.Gamma (a j) ^ m j) ^ 2 := by
    rw [mul_pow, ← Finset.prod_pow]
    congr 1
    · rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast,
        Real.sq_sqrt Real.pi_pos.le]
    · refine Finset.prod_congr rfl fun j _ => ?_
      rw [← zpow_natCast, ← zpow_mul, mul_comm]; norm_num
  rw [hsq]
  exact ⟨fun h => h.of_pow two_pos, fun h => IsAlgebraic.pow h 2⟩


end QOU.Transcendental.Bridges.Gamma.GammaMonomial
