import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:normaliser-at-the-two-roots",
  title: "The powers $q^{-3}$ and $q^3$ are one normaliser at the two roots",
  lean: { ref: "qou:QOU.PreTranscription.T2NormaliserRoot.normaliser_root" },
  uses: [
    "conj:muon-lepton-relation",
    "meqou-standard-model:conj:proton-borromean-assembly",
    "meqou-foundations:def:f-bor-borromean-observable",
    "meqou-standard-model:def:labelled-mass-trace",
    "meqou-foundations:def:quantum-planck-constant",
    "prop:normaliser-power-from-mass-relations",
    "meqou-standard-model:prop:three-scalings-of-the-singlet",
  ],
  proofs: ["prf:normaliser-at-the-two-roots"],
  tags: ["calibration", "proton-mass", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "N32 is now a convention, the name q of one of the two roots. That the normaliser and hbar_q are read at the same root is an assumption of row F32, no longer part of N32 (docs/audits/2026-12-29-antiparticle-is-the-dual.md)." },
    { kind: "status", date: "2026-12-28", body: "Owner card tap 2026-12-28 12:55:34Z, option \"Add proof and wording\" on \"Tie the last choice in row F32 to row N32, with proof?\". Issue #21265. That the normaliser and hbar_q are read at one root is the reading of N32 and is not proved. Both mass relations are conjectures; the inequalities between the masses are observations, used as hypotheses. No number changes." },
  ],
});
