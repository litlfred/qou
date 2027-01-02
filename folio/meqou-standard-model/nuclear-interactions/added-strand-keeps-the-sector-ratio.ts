import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:added-strand-keeps-the-sector-ratio",
  title: "A strand added on the right keeps the ratio of the two nucleon sectors",
  lean: { ref: "qou:QOU.QBeta.HydrogenFlavourSplit.left_ratio" },
  proofs: ["prf:added-strand-keeps-the-sector-ratio"],
  uses: ["def:sector-labelled-mass", "def:nuclear-isospin", "prop:colour-factor-nucleon-blind"],
  tags: ["hecke-algebra", "isospin", "nucleon", "partial-trace"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-v1a8, nucleon sectors cluster). Lean, sorry-free, in `HydrogenFlavourSplit`: `left_ratio` (every four-strand word; proved with two explicit intertwiners between the weight blocks), `wR_tp`, `wR_tn`, `wR_defect` (the word with the strand on the left, strands numbered from 0). `QuarkWeightTrace.ptr_intertwines` is the partial-trace step of the written proof over any commutative ring, for one intertwining operator on any two index types, and `QuarkWeightTrace.lowerQuark_det` the determinant. The names p and n in the Lean file follow the earlier label: its `tp` is the sector with two strands of weight K = q, which is the neutron here. `HydrogenCaptureFactor` has closed forms for two capture words." },
  ],
});
