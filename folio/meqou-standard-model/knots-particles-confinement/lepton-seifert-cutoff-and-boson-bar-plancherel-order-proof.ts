import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lepton-seifert-cutoff-and-boson-bar-plancherel-order",
  of: "thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order",
  title:
    "Three-strand Seifert cycle induction, Chebyshev--Adams semigroup injectivity at $x = 3$, bar-involution eigenspace intersection, and Laurent step positivity",
  uses: [
    "thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order",
    "ident:electroweak-higgs-torus-link-triplet",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.LeptonLadderSeifertRibbonGenusCutoffN5.n5_charged_lepton_cutoff_at_g_eq_3_iff",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/StandardModel/LeptonLadderSeifertRibbonGenusCutoffN5.lean` and `QOU/StandardModel/BosonLadderWeinbergBarGradingAndPlancherelN12.lean`.",
    },
  ],
});
