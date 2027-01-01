import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sign-of-q-from-lepton-relation",
  title: "What distinguishes $q$ from $-q$",
  lean: { ref: "qou:QOU.PreTranscription.T2SignOfQ.sign_of_q" },
  uses: [
    "conj:muon-lepton-relation",
    "meqou-foundations:def:f-bor-borromean-observable",
    "meqou-standard-model:prop:em-coupling-projection",
    "meqou-foundations:prop:positive-trace-real-parameter",
    "meqou-foundations:def:quantum-planck-constant",
  ],
  proofs: ["prf:sign-of-q-from-lepton-relation"],
  tags: ["calibration", "hecke", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 22:45:24Z, option \"Add proof and wording\" on \"Add the proof on the sign of q0 and update row F35?\". Issue #21051. The sign of q0 rests on the lepton relation, a conjecture, and on the hypothesis that the mass ratio exceeds the volume, which is an observation and not part of the Lean. Not shown: that the proton relation alone fixes the sign. No number changes." },
  ],
});
