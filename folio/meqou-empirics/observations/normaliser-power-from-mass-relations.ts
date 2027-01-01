import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:normaliser-power-from-mass-relations",
  title: "The two mass relations exclude the normaliser $[3]_q!$",
  lean: { ref: "qou:QOU.PreTranscription.T2NormaliserPower.normaliser_power" },
  uses: [
    "conj:muon-lepton-relation",
    "meqou-standard-model:conj:proton-borromean-assembly",
    "meqou-foundations:def:f-bor-borromean-observable",
    "meqou-standard-model:prop:three-scalings-of-the-singlet",
  ],
  proofs: ["prf:normaliser-power-from-mass-relations"],
  tags: ["calibration", "proton-mass", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Owner card tap 2026-12-28 05:40:54Z, option \"Add proof and wording\" on \"Add the proof on the normaliser and update row F32?\". Issue #21211. Both mass relations are conjectures. The two inequalities between the masses are observations; they are hypotheses of the statement and not part of the proof. PR #21199 shows that invariance under inversion of q selects [3]_q!, the power excluded here. No number changes." },
  ],
});
