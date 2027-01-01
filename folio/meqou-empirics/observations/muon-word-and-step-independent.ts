import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:muon-word-and-step-independent",
  title: "The muon's word and its step from the electron are independent",
  lean: { ref: "qou:QOU.Archimedean.MuonClassIndependence.classes_independent" },
  uses: [
    "meqou-foundations:prop:pre-bloch-pentagon-quotient",
    "meqou-standard-model:prop:lepton-connector-monodromy",
  ],
  proofs: ["prf:muon-word-and-step-independent"],
  tags: ["muon-mass"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 19:27Z, \"Keep Selected, open a PR\". Items 1 and 2 are the two conjuncts of `classes_independent` in `QOU/Transcendental/MassTheory/MuonClassIndependence.lean`; the irreducible cubic is in `QOU/MassTheory/MuonShapeCubic.lean` and the map on pre-Bloch groups in `QOU/MassTheory/PreBlochHomMap.lean`. The shapes are those of `muSolution` in `QOU/MassTheory/LeptonBundleNahm.lean`. Compiled on Lean 4.35, sorry-free, axioms propext, Classical.choice, Quot.sound. No measured value enters. Bean qou-sd9s." },
  ],
});
