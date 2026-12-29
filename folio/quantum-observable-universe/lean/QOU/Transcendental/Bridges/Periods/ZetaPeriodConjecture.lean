/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.ZetaPeriodConjectureCuts
import QOU.Transcendental.Bridges.Periods.Zeta
import QOU.Transcendental.Bridges.Periods.Pi
import QOU.Transcendental.Realisation.ConjectureCutRealisation

/-!
# QOU.Transcendental.Bridges.Periods.ZetaPeriodConjecture — the odd-zeta cut form means what it says

Naming bridge (Periods family). Only another bridge or the root imports this file.

Human statement: the cut form `OddZetaPiAlgIndepCut k` (`QOU.Core.ZetaPeriodConjectureCuts`)
holds exactly when the real numbers `π, ζ(3), ζ(5), …, ζ(2k+1)` are algebraically independent
over `ℚ`. Here `π` is `Real.pi` and `ζ` is Mathlib's `riemannZeta` (`oddZetaPiAlgIndepCut_iff`).
The proof realises each cut once: `π` by `Pi.pi_eq_value`, `ζ(n)` by `Zeta.riemannZeta_eq_value`.
The conjecture is open and nothing here assumes it.

Archimedean step: T3 oddZetaPiAlgIndepCut_iff

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.ZetaPeriodConjecture

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.ConjectureCutForms
open QOU.Core.PolylogStep QOU.Core.PeriodTranscendenceCuts QOU.Core.ZetaPeriodConjectureCuts
open QOU.Transcendental.Realisation.CutRealisation QOU.Transcendental.Realisation.ConjectureCutRealisation
open QOU.Transcendental.Bridges.Periods.Zeta QOU.Transcendental.Bridges.Periods.Pi

/-- **The odd-zeta period conjecture: cut form ⇔ real form.** For every `k`, the cuts of
`π, ζ(3), …, ζ(2k+1)` are algebraically independent over `ℚ` exactly when the real numbers are:
for every tuple `t` with `t 0 = π` and `t (i+1) = ζ(2i+3)`, `t` is algebraically independent. -/
theorem oddZetaPiAlgIndepCut_iff (k : ℕ) :
    OddZetaPiAlgIndepCut k ↔ ∀ t : Fin (k + 1) → ℝ, t 0 = Real.pi →
      (∀ i : Fin k, (t i.succ : ℂ) = riemannZeta (2 * (i : ℕ) + 3 : ℕ)) →
      AlgebraicIndependent ℚ t := by
  have key : ∀ t : Fin (k + 1) → ℝ, t 0 = Real.pi →
      (∀ i : Fin k, (t i.succ : ℂ) = riemannZeta (2 * (i : ℕ) + 3 : ℕ)) →
      realiseTuple (oddZetaPiCuts k) (oddZetaPiCuts_located k) = t := by
    intro t h0 hs
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · rw [h0, pi_eq_value]; rfl
    · have h := (hs j).symm
      rw [riemannZeta_eq_value _ (by omega)] at h
      exact Complex.ofReal_injective h
  rw [OddZetaPiAlgIndepCut, algIndepCuts_iff _ (oddZetaPiCuts_located k)]
  constructor
  · intro h t h0 hs
    rw [← key t h0 hs]
    exact h
  · intro h
    refine h _ ?_ fun j => ?_
    · show realise piCut piCut_located = Real.pi
      rw [pi_eq_value]; rfl
    · show ((realise (zetaCut (2 * (j : ℕ) + 3) _) _ : ℝ) : ℂ) = _
      rw [riemannZeta_eq_value _ (by omega)]; rfl

end QOU.Transcendental.Bridges.Periods.ZetaPeriodConjecture
