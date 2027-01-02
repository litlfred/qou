import QOU.Transcendental.MassTheory.Fig8PeriodConjecture
import Mathlib.NumberTheory.Real.Irrational
/-!
# `Fig8SmallStatements`, step 1 of 5: `Fig8NoRelationDeg.mono`

Split from `QOU.Transcendental.MassTheory.Fig8SmallStatements` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8SmallStatements.lean`.

Archimedean step: T3 Fig8NoRelationDeg.mono
-/

namespace QOU.Archimedean.Fig8Motive

open MvPolynomial

/-- No nonzero rational polynomial of total degree `≤ d` vanishes at `(π, Vol(4₁))`. -/
def Fig8NoRelationDeg (d : ℕ) : Prop :=
  ∀ p : MvPolynomial (Option Unit) ℚ, p.totalDegree ≤ d →
    aeval (piWith QOU.Knot.FigureEightVolume.VOL_4_1) p = 0 → p = 0

/-- Degree `e` rules out every relation of degree `d ≤ e`. -/
theorem Fig8NoRelationDeg.mono {d e : ℕ} (hde : d ≤ e) (h : Fig8NoRelationDeg e) :
    Fig8NoRelationDeg d :=
  fun p hp hz => h p (hp.trans hde) hz

end QOU.Archimedean.Fig8Motive
