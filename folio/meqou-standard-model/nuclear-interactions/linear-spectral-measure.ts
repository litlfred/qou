import { definition } from "../../schema/builders";

/**
 * A choice of the model (owner card 2027-01-01), behind Selected rows of the accuracy
 * scorecard. The formal record is a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:linear-spectral-measure",
  renamedFrom: ["conj:linear-spectral-measure"],
  title: "The generator mode carries the electron unit",
  lean: { ref: "qou:QOU.Nuclear.SpectralMeasureUnit.GeneratorModeUnit" },
  tags: ["nuclear-binding"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card tap of 2027-01-01 17:26:50Z, option \"Yes, a definition\": the statement is a choice of the model, because exactly one unit I_0^2 satisfies it for every invertible q with 1 - q^{-1} invertible and every m_e. Kind conjecture -> definition; the accuracy rows that rest on it are Selected (rule of 2026-12-10); no number changed. The Lean class is kept as the formal statement of the choice and has no instance. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-electron-unit/`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `LinearSpectralMeasure` and theorem `pairWeight_eq` in [`ProductionBindingHypotheses.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/ProductionBindingHypotheses.lean); `diracModeWeight_succ`, `dirac_spectral_trunc`, `production_eq_dirac_mul`, `not_linearSpectralMeasure_of_dirac_law` in [`LinearSpectralMeasureReduction.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/LinearSpectralMeasureReduction.lean)." },
    { kind: "note", date: "2026-12-15", body: "Restated as the generator-mode unit premise (owner card 2026-12-15, R1). Lean: class `GeneratorModeUnit`, `linearSpectralMeasure_of_generatorModeUnit`, `generatorModeUnit_of_linearSpectralMeasure`, `linearSpectralMeasure_mode_normalised_iff` in [`SpectralMeasureUnit.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/SpectralMeasureUnit.lean); `linearSpectralMeasure_dirac_iff_q4E0`, `linearSpectralMeasure_dirac_ladder_iff`, `linearSpectralMeasure_dirac_ladder_hbar_iff` in [`LinearSpectralMeasureReduction.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/LinearSpectralMeasureReduction.lean). The class `LinearSpectralMeasure` stays as the production pair-weight statement it implies. Audit: `docs/audits/2026-12-15-spectral-measure-unit.md`." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-e2gh: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
