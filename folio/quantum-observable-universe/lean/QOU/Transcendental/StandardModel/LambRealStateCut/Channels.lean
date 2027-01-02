import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import QOU.StandardModel.LambTraceNumerators

/-!
# The two cuts of the Lamb electron factor

Definitions only. In units `m_e = 1` and with `t = w²`, `realStateCut w` is the jump of the electron
factor built from its real intermediate states, and `litCut w` is the jump read off the published
electron factor. Each channel is the average over the directions of its two-body phase space of a
rational function. The double pole of the spanning photon is the derivative of the pair average in the
squared mass of one line, at `1`.

LaTeX label: `thm:lamb-real-state-cut`
-/

set_option autoImplicit false

open Complex intervalIntegral

namespace QOU.StandardModel.LambRealStateCut

/-- Electron and photon on shell, `w = √t`, `s = 1 + w²`, `c` the cosine of the angle. -/
noncomputable def photonIntegrand (w : ℝ) (c : ℝ) : ℂ :=
  let s : ℂ := 1 + w ^ 2
  let l0 : ℂ := w ^ 2 / (2 * s) * (1 + I * w * c)
  let l3 : ℂ := w ^ 2 / (2 * s) * (I * w + c)
  let P : ℂ := w ^ 4 / (4 * s) * (1 - c ^ 2)
  2 * vertexNum (I * w) l0 l3 P / (-2 * l0) / w ^ 2 + spanNum (I * w) l0 l3 P / (-2 * l0) ^ 2

/-- The electron–photon channel: two-body phase space times the average over directions. -/
noncomputable def photonCut (w : ℝ) : ℂ :=
  (w ^ 2 / (1 + w ^ 2) : ℂ) * ((1 / 2) * ∫ c in (-1 : ℝ)..1, photonIntegrand w c)

/-- Momentum of the pair, one line with squared mass `M`. -/
noncomputable def pairMom (w M : ℝ) : ℝ := √(((1 - M - w ^ 2) / (2 * w)) ^ 2 - M)

/-- Average of the numerator `N` over the directions of a pair, one line with squared mass `M`. -/
noncomputable def pairAverage (N : ℂ → ℂ → ℂ → ℂ → ℂ) (w M : ℝ) : ℂ :=
  let r : ℂ := pairMom w M
  (2 * r / w) * ((1 / 2) * ∫ c in (-1 : ℝ)..1,
    N (I * w) (1 - I * r * c) (-I * ((1 - M - w ^ 2) / (2 * w))) (r ^ 2 * (1 - c ^ 2))
      / (1 + M - 2 * I * r * c))

/-- The electron–positron channel: two vertex diagrams and the spanning photon. -/
noncomputable def pairCut (w : ℝ) : ℂ :=
  2 * pairAverage vertexNum w 1 / w ^ 2 + deriv (pairAverage spanNum w) 1

/-- The electron–photon cut of the self-energy on the inner line. -/
noncomputable def selfCut (w : ℝ) : ℂ :=
  let s : ℂ := 1 + w ^ 2
  let β : ℂ := w ^ 2 / s
  selfNum (I * w) (-β * (s + 1) / (4 * s)) β / w ^ 4

/-- The real-state cut, `t = w²`. -/
noncomputable def realStateCut (w : ℝ) : ℂ :=
  (w ^ 2 / 4) * ((photonCut w + if 2 < w then pairCut w else 0) / 4 + selfCut w)

/-- The coefficient of the arctangent, `c(t) = 1/2 - t/8 + 2/t`. -/
noncomputable def cutCoeff (t : ℝ) : ℝ := 1 / 2 - t / 8 + 2 / t

/-- The cut of the published electron factor at `t = w²`. -/
noncomputable def litCut (w : ℝ) : ℝ :=
  let t := w ^ 2
  t * (1 / 2 - t / (8 * (1 + t)) + 2 / t - cutCoeff t * Real.arctan w / w)
  + if 2 < w then
      t * ((-1 / 2 + 1 / (4 - t) - 3 / (2 * t)) * √((t - 4) / t)
        + cutCoeff t * Real.arctan (√(t - 4) / 2) / w)
    else 0

/-- The integrand of `pairAverage`. -/
noncomputable def pairIntegrand (N : ℂ → ℂ → ℂ → ℂ → ℂ) (w M r c : ℝ) : ℂ :=
  N (I * w) (1 - I * r * c) (-I * ((1 - M - w ^ 2) / (2 * w))) ((r : ℂ) ^ 2 * (1 - c ^ 2))
    / (1 + M - 2 * I * r * c)

/-- The spanning pair average as a function of the squared mass `M`. -/
noncomputable def spanClosed (w M : ℝ) : ℝ :=
  1 / w * (-2 * (M ^ 3 - 3 * M ^ 2 + M * w ^ 2 - 5 * M - 3 * w ^ 2 - 1)
      * Real.arctan (2 * pairMom w M / (1 + M))
    + 2 * pairMom w M * (2 * M ^ 2 - 8 * M - 2 + 2 * w ^ 2 - 8 * pairMom w M ^ 2 / 3))

end QOU.StandardModel.LambRealStateCut
