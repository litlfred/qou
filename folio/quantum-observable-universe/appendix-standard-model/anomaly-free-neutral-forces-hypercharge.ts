import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:anomaly-free-neutral-forces-hypercharge",
  title: "Anomaly freedom and one neutral lepton force the hypercharges",
  lean: { ref: "qou:QOU.StandardModel.AnomalyFreeHypercharge.anomalyFree_neutral_forces_hypercharge" },
  uses: ["prop:hypercharge-fermat-cubic", "conj:sm-hypercharge-invariant"],
  cites: ["geng-marshak1989", "minahan-ramond-warner1990"],
  tags: ["appendix", "standard-model", "hypercharge", "anomaly"],
  proofs: ["prf:anomaly-free-neutral-forces-hypercharge"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers AnomalyFreeHyperchargeUniqueness. Inputs: the SU(3) x SU(2) representation content of one generation and the four anomaly conditions, both assumed; the neutral lepton is the third input. Coefficient ring: commutative; classification over a domain with 18 nonzero; scale over a characteristic-zero domain with 6 a unit. Sorry-free." },
  ],
});
