import QOU.Core.PeriodConjectureCuts
import QOU.Core.OddPowerStep

/-!
# QOU.Core.PeriodTranscendenceCuts — GKZ statements for `π` and the volume periods, on cuts

**Owner ruling, 2026-12-04 21:01Z** (Carl's own tap, "Adopt all families as
drafted"): conjectures are stated on cuts, primary form. Bean `qou-tnz2`.
Family: **Periods** (governing conjecture Grothendieck–Kontsevich–Zagier).

Cuts: `piCut` (Euler's `π = 4(arctan ½ + arctan ⅓)`, the bridges thread's
`piStep`), `clausenThirdCut` (`S`, `Vol(4₁) = √3·S`), `catalanCut` (`G`,
`Vol(Borromean) = 8G`).

* `FigureEightVolumeTranscendentalCut`: every nonzero `P ∈ ℚ[X]` is apart from
  `0` at `S` (so `Vol(4₁)` is transcendental). Open.
* `BorromeanVolumeTranscendentalCut`: the same at `G`. Open.
* `PiFigureEightAlgIndepCut`, `PiBorromeanAlgIndepCut`: `π` and `S` (resp. `G`)
  are algebraically independent, the two-period case of GKZ for
  `qouFourKnotMotiveWitness`. Open.
* `CDTCut`: every nonzero rational `a + bX₀² + cX₁` is apart from `0` at
  `(π, S)`, i.e. `1, π², S` are `ℚ`-linearly independent. This is a **theorem in
  the literature** (Calegari–Dimitrov–Tang, arXiv 2408.15403, for
  `1, π², L(2,χ₋₃)`, and `S = (3/2)·L(2,χ₋₃)`), not formalized here; it is a
  named `Prop` and nothing assumes it.

`Bridges/Periods/PeriodTranscendence.lean` proves each is equivalent to the
real-number statement. No `[Coev]`: all cuts are located by their rates.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.PeriodTranscendenceCuts

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.ConjectureCutForms
open QOU.Core.AlternatingSeriesStep QOU.Core.PeriodConjectureCuts QOU.Core.OddPowerStep

/-- Euler's `π` cut. -/
noncomputable def piCut : Cut ℚ := piStep.realCut

theorem piCut_located : piCut.Located := piStep.located

/-- **`Vol(4₁)` transcendental, on cuts (open).** -/
def FigureEightVolumeTranscendentalCut : Prop := AlgIndepCuts ![clausenThirdCut]

/-- **`Vol(Borromean)` transcendental, on cuts (open).** -/
def BorromeanVolumeTranscendentalCut : Prop := AlgIndepCuts ![catalanCut]

/-- **GKZ, `π` and `Vol(4₁)`, on cuts (open).** -/
def PiFigureEightAlgIndepCut : Prop := AlgIndepCuts ![piCut, clausenThirdCut]

/-- **GKZ, `π` and `Vol(Borromean)`, on cuts (open).** -/
def PiBorromeanAlgIndepCut : Prop := AlgIndepCuts ![piCut, catalanCut]

/-- The form `a + b X₀² + c X₁`. -/
noncomputable def cdtForm (a b c : ℚ) : MvPolynomial (Fin 2) ℚ :=
  MvPolynomial.C a + MvPolynomial.C b * MvPolynomial.X (0 : Fin 2) ^ 2 +
    MvPolynomial.C c * MvPolynomial.X (1 : Fin 2)

/-- **CDT on cuts** (a theorem in the literature, named here, not assumed):
`1, π², S` are `ℚ`-linearly independent. -/
def CDTCut : Prop :=
  ∀ a b c : ℚ, (a, b, c) ≠ (0, 0, 0) → PolyApart (cdtForm a b c) ![piCut, clausenThirdCut]

end QOU.Core.PeriodTranscendenceCuts
