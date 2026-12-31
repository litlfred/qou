import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hypercharge-fermat-cubic",
  title: "Gauge anomalies and Fermat's cubic",
  lean: { ref: "qou:QOU.StandardModel.AnomalyFreeHypercharge.hypercharge_fermat_cubic" },
  uses: ["meqou-foundations:prop:levi-grading-fermat-cubic", "conj:sm-hypercharge-invariant"],
  cites: ["lohitsiri-tong2020-hypercharge-flt", "geng-marshak1989", "minahan-ramond-warner1990"],
  tags: ["appendix", "standard-model", "hypercharge", "anomaly", "number-theory", "key-result"],
  proofs: ["prf:hypercharge-fermat-cubic"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.AnomalyFreeHypercharge.hypercharge_fermat_cubic. Axioms propext, Classical.choice, Quot.sound at most. Issue #21117." },
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Lean, standard axioms only: `cubic_eq_fermat`, `gaugeAnomalyFree_iff_rat`, `anomGrav_of_gaugeAnomalyFree_rat` in `QOU/StandardModel/HyperchargeFermatCubic.lean`, using mathlib's `fermatLastTheoremThree`. Builds on `AnomalyFreeHyperchargeUniqueness.lean` (PR #9729), which imposes the gravitational anomaly as well. PR #12788.",
    },
  ],
});
