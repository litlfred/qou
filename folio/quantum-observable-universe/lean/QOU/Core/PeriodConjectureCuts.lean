import QOU.Core.AlternatingSeriesStep
import QOU.Core.ConjectureCutForms
import Mathlib.Algebra.MvPolynomial.CommRing

/-!
# QOU.Core.PeriodConjectureCuts — volume-period conjectures, stated on cuts

**Owner ruling, 2026-12-04 21:01Z** (Carl's own tap, card "Adopt the cut forms as
the main statements of the conjectures?", option "Adopt all families as
drafted"): the cut forms are the primary statements; the older real-number
statements stay as proved-equivalent views. Bean `qou-tnz2`. Family:
**Periods** (governing conjecture Grothendieck–Kontsevich–Zagier).

Every statement here is about rational probes of a located cut; no `ℝ`, no
`√3`. The cuts are `catalanStep` (Catalan's `G`) and `clausenThirdStep`
(`S`, with `Cl₂(π/3) = (√3/2)·S`).

* `BorromeanVolumeIrrationalCut`: `Vol(Borromean) = 8G` is irrational, i.e. the
  Catalan cut contains no rational.
* `FigureEightVolumeIrrationalCut`: `Vol(4₁) = 2 Cl₂(π/3) = √3·S` is irrational,
  i.e. `3X² − q²` is apart from `0` at `S` for every rational `q`
  (`√3·S = ±q` exactly when `3S² = q²`).
* `FigureEightBorromeanLinIndepCut`: `Vol(4₁)` and `Vol(Borromean)` are
  `ℚ`-linearly independent, i.e. `3u²X₀² − 64v²X₁²` is apart from `0` at
  `(S, G)` for every rational `(u, v) ≠ 0`.

These are **open conjectures**, stated as `Prop`s; nothing assumes them. No
`[Coev]`: the cuts are located by their alternating-series rates.
`Bridges/Periods/Catalan.lean` and `Bridges/Periods/ClausenPiThird.lean` prove
each is equivalent to the older statement in
`QOU.Transcendental.Volumes` (`BorromeanVolumeIrrational`,
`FigureEightVolumeIrrational`, `FigureEightBorromeanLinIndep`).

Still to restate (need bridges not yet built): the four-period GKZ statement
(`π`, `Vol(5₂)`), CDT (`π²`), the volume conjecture (`log`), Schanuel (`exp`
over `ℂ`), Rohrlich–Lang (`Γ` at rationals).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.PeriodConjectureCuts

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.ConjectureCutForms
open QOU.Core.AlternatingSeriesStep

/-- The Catalan cut. -/
noncomputable def catalanCut : Cut ℚ := catalanStep.realCut

/-- The figure-eight cut `S`. -/
noncomputable def clausenThirdCut : Cut ℚ := clausenThirdStep.realCut

theorem catalanCut_located : catalanCut.Located := catalanStep.located

theorem clausenThirdCut_located : clausenThirdCut.Located := clausenThirdStep.located

/-- `3X² − q²` in one variable. -/
noncomputable def sqrtThreeTest (q : ℚ) : MvPolynomial (Fin 1) ℚ :=
  (MvPolynomial.C 3 : MvPolynomial (Fin 1) ℚ) * MvPolynomial.X (0 : Fin 1) ^ 2 - MvPolynomial.C (q ^ 2)

/-- `3u²X₀² − 64v²X₁²` in two variables. -/
noncomputable def volPairTest (u v : ℚ) : MvPolynomial (Fin 2) ℚ :=
  (MvPolynomial.C (3 * u ^ 2) : MvPolynomial (Fin 2) ℚ) * MvPolynomial.X (0 : Fin 2) ^ 2 - MvPolynomial.C (64 * v ^ 2) * MvPolynomial.X (1 : Fin 2) ^ 2

/-- **Borromean volume irrational, on cuts (open).** -/
def BorromeanVolumeIrrationalCut : Prop := IsIrrationalCut catalanCut

/-- **Figure-eight volume irrational, on cuts (open).** -/
def FigureEightVolumeIrrationalCut : Prop :=
  ∀ q : ℚ, PolyApart (sqrtThreeTest q) ![clausenThirdCut]

/-- **Figure-eight and Borromean volumes `ℚ`-independent, on cuts (open).** -/
def FigureEightBorromeanLinIndepCut : Prop :=
  ∀ u v : ℚ, (u, v) ≠ (0, 0) → PolyApart (volPairTest u v) ![clausenThirdCut, catalanCut]

end QOU.Core.PeriodConjectureCuts
