import QOU.Core.GammaMonomialCuts
import QOU.Transcendental.Realisation.MonomialAlgebraicRealisation
import QOU.Transcendental.Bridges.Gamma.GammaRat
import QOU.Transcendental.Bridges.Gamma.GammaRat.GammaAddOneOfCuts
import QOU.Transcendental.Bridges.Periods.Pi
import Mathlib.RingTheory.Algebraic.Integral

/-!
# QOU.Transcendental.Bridges.Gamma.GammaMonomial — the Γ-monomial cut form names `√π^b ∏ Γ(aⱼ)^{mⱼ}`

Bean `qou-tnz2`; owner rulings 2026-12-04 (21:01Z, 21:56Z). A naming bridge of the
Gamma family (governing conjecture Rohrlich–Lang, not used or assumed here). Only
another bridge or the root imports this file.

Human statement (`gammaMonomialAlgebraicCut_iff`): *for positive rationals `aⱼ`,
the cut statement `GammaMonomialAlgebraicCut b a m` holds exactly when the real number
`√π^b · ∏ Γ(aⱼ)^{mⱼ}` is algebraic over `ℚ`.* This is the hypothesis side of
Rohrlich–Lang for positive arguments, read on cuts.

Proof: the real points of the tuple are `π` (`pi_eq_value`) and `Γ(aⱼ)`
(`gamma_eq_value`), all positive; `monomialAlgebraicCut_iff` turns the cut statement
into algebraicity of `π^b ∏ Γ(aⱼ)^{2mⱼ} = (√π^b ∏ Γ(aⱼ)^{mⱼ})²`; and a number is
algebraic iff its square is (`IsAlgebraic.pow`, `IsAlgebraic.of_pow`).

Archimedean step: T2 gammaMonomialAlgebraicCut_iff

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Gamma.GammaMonomial

open QOU.Core.LawvereCut QOU.Core.GammaStep QOU.Core.GammaMonomialCuts
open QOU.Core.MonomialAlgebraicCut QOU.Core.PeriodTranscendenceCuts
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation
open QOU.Transcendental.Realisation.MonomialAlgebraicRealisation

variable {k : ℕ}

theorem realise_gammaCut (a : ℚ) (ha : 0 < a) :
    realise (gammaCut a ha) (gammaCut_located a ha) = Real.Gamma a := by
  exact (GammaRat.gamma_eq_value a _ _ ha a.den_pos (den_mul_eq_natAbs_num ha)).symm

theorem realiseTuple_piGamma_zero (a : Fin k → ℚ) (ha : ∀ j, 0 < a j) :
    realiseTuple (piGammaCuts a ha) (piGammaCuts_located a ha) 0 = Real.pi :=
  (Periods.Pi.pi_eq_value).symm

theorem realiseTuple_piGamma_succ (a : Fin k → ℚ) (ha : ∀ j, 0 < a j) (j : Fin k) :
    realiseTuple (piGammaCuts a ha) (piGammaCuts_located a ha) j.succ = Real.Gamma (a j) :=
  realise_gammaCut (a j) (ha j)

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
