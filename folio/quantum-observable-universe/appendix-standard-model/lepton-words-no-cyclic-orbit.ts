import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-words-no-cyclic-orbit",
  title: "At q = 1 the three charged-lepton words do not lie on one orbit of a cyclic shift",
  lean: { ref: "qou:QOU.StandardModel.LeptonWordPermutationOrbit.no_cyclic_shift" },
  uses: ["def:mass-identity"],
  tags: ["leptons", "koide", "permutation", "braid-group"],
  proofs: ["prf:lepton-words-no-cyclic-orbit"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers LeptonWordPermutationOrbit. Sorry-free, no measured value." },
  ],
});
