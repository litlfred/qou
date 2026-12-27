/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.PolylogStep
import QOU.Core.PeriodTranscendenceCuts

/-!
# QOU.Core.ZetaPeriodConjectureCuts — the odd zeta values, stated on cuts

Bean `qou-tnz2` (conjectures on cuts; owner's tap 2026-12-04 21:01Z, "Adopt all families as
drafted"). Family: Periods.

The value `ζ(n)` at an integer `n ≥ 2` is the real point of the located cut `zetaCut n` of the
partial sums `Σ_{k<m} 1/(k+1)ⁿ`, with tail rate `2/(m+1)` (`PolylogStep.zetaStep`). Like `π`
(`PeriodTranscendenceCuts.piCut`), it is a period, reached with no analysis.

**The statement** (`OddZetaPiAlgIndepCut k`): the cuts of `π, ζ(3), ζ(5), …, ζ(2k+1)` are
algebraically independent over `ℚ`. That is, every nonzero rational polynomial in `k + 1`
variables stays apart from `0` on a probe box around them (`ConjectureCutForms.AlgIndepCuts`).
This is the conjecture that the odd zeta values and `π` satisfy no polynomial relation over `ℚ`.
It follows from Grothendieck's period conjecture for mixed Tate motives over `ℤ`, and it is open
for every `k ≥ 1`. Even `ζ(3)` is known to be irrational only (Apéry 1979), and nothing is
known about its algebraic independence from `π`. The even values add nothing new: `ζ(2n)` is a
rational multiple of `π^{2n}` (Euler; in divided-power form,
`QOU.Transcendental.Bridges.Periods.ZetaIntegerFE`), so they are left out.

The real-number form is `oddZetaPiAlgIndepCut_iff` in
`QOU/Transcendental/Bridges/Periods/ZetaPeriodConjecture.lean`: the cut statement holds exactly
when `π, ζ(3), …, ζ(2k+1)` (Mathlib's `Real.pi` and `riemannZeta`) are algebraically independent.

No `sorry`, no axiom, no `[Coev]`, no empirical input.
-/

namespace QOU.Core.ZetaPeriodConjectureCuts

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.ConjectureCutForms
open QOU.Core.PolylogStep QOU.Core.PeriodTranscendenceCuts

/-- The cut of `ζ(n)`, for an integer `n ≥ 2`. -/
noncomputable def zetaCut (n : ℕ) (hn : 2 ≤ n) : Cut ℚ := (zetaStep n hn).realCut

theorem zetaCut_located (n : ℕ) (hn : 2 ≤ n) : (zetaCut n hn).Located := (zetaStep n hn).located

/-- The cuts of `π, ζ(3), ζ(5), …, ζ(2k+1)`. -/
noncomputable def oddZetaPiCuts (k : ℕ) : Fin (k + 1) → Cut ℚ :=
  Fin.cons piCut fun i : Fin k => zetaCut (2 * i + 3) (by omega)

theorem oddZetaPiCuts_located (k : ℕ) (i : Fin (k + 1)) : (oddZetaPiCuts k i).Located := by
  refine Fin.cases ?_ (fun j => ?_) i
  · exact piCut_located
  · exact zetaCut_located _ _

/-- **`π, ζ(3), ζ(5), …, ζ(2k+1)` are algebraically independent, on cuts** (open for `k ≥ 1`). -/
def OddZetaPiAlgIndepCut (k : ℕ) : Prop := AlgIndepCuts (oddZetaPiCuts k)

/-- **All odd zeta values and `π` are algebraically independent, on cuts** (open). -/
def OddZetaPiAlgIndepCutAll : Prop := ∀ k, OddZetaPiAlgIndepCut k

end QOU.Core.ZetaPeriodConjectureCuts
