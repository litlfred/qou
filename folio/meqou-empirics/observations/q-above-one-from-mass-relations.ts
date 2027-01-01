import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-above-one-from-mass-relations",
  title: "The two mass relations give $q > 1$",
  lean: { ref: "qou:QOU.PreTranscription.T2QAboveOne.q_above_one" },
  uses: [
    "conj:muon-lepton-relation",
    "meqou-standard-model:conj:proton-borromean-assembly",
    "meqou-foundations:def:f-bor-borromean-observable",
    "prop:sign-of-q-from-lepton-relation",
  ],
  proofs: ["prf:q-above-one-from-mass-relations"],
  tags: ["calibration", "proton-mass", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Owner card tap 2026-12-28 01:43:28Z, option \"Add proof and wording\" on \"Add the proof that q0 > 1 and update row F35?\". Issue #21125. Both mass relations are conjectures, and the normaliser of F_Bor is the choice in row F32. The two inequalities between the masses are observations; they are hypotheses of the statement and not part of the proof. No number changes." },
  ],
});
