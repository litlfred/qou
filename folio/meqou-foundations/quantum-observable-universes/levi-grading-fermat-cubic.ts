import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:levi-grading-fermat-cubic",
  renamedFrom: ["prop:hypercharge-fermat-cubic"],
  title: "Rational cubic balance on a $(3, 2)$ split exterior module reduces to Fermat's cubic",
  lean: {
    ref: "qou:QOU.StandardModel.AnomalyFreeHypercharge.hypercharge_fermat_cubic",
  },
  uses: ["prop:exclusion-channel-exterior-square"],
  proofs: ["prf:levi-grading-fermat-cubic"],
  cites: ["lohitsiri-tong2020-hypercharge-flt", "geng-marshak1989", "minahan-ramond-warner1990"],
  tags: ["levi-grading", "cubic-balance", "number-theory", "split-bundle", "key-result"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref names one theorem that states every item of the block: QOU.StandardModel.AnomalyFreeHypercharge.hypercharge_fermat_cubic. Axioms propext, Classical.choice, Quot.sound at most. Issue #21117." },
    { kind: "status", date: "2026-12-07", body: "Lean, standard axioms only: `cubic_eq_fermat`, `gaugeAnomalyFree_iff_rat`, `anomGrav_of_gaugeAnomalyFree_rat` in `QOU/StandardModel/HyperchargeFermatCubic.lean`, using mathlib's `fermatLastTheoremThree`." },
  ],
});
