import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-cp-readings-exponent-sum-and-photon",
  title: "Conjugacy to the mirror forces exponent sum zero, the CP image of the photon representative keeps its shape, and the bar even part reading separates no word",
  lean: { ref: "qou:QOU.StandardModel.HiggsCPReadings.not_isConj_mirror_of_expSum" },
  uses: ["prop:higgs-candidates-fail-self-conjugacy-tests"],
  tags: ["cp", "mirror", "photon", "bar-involution"],
  proofs: ["prf:higgs-cp-readings-exponent-sum-and-photon"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers HiggsCPReadings. Groups, rings with q q^{-1} = 1 and a central h. Sorry-free, no measured value." },
  ],
});
