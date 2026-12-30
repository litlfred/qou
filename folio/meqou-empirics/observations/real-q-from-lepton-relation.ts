import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:real-q-from-lepton-relation",
  title: "The lepton relation makes $q$ real",
  lean: { ref: "qou:QOU.PreTranscription.T2RealQ.real_q" },
  uses: [
    "conj:muon-lepton-relation",
    "meqou-foundations:def:quantum-planck-constant",
    "meqou-foundations:prop:positive-trace-real-parameter",
  ],
  proofs: ["prf:real-q-from-lepton-relation"],
  tags: ["calibration", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Owner card tap 2026-12-28 04:12:28Z, option \"Add proof and wording\" on \"Add the proof that q0 is real and update row F35?\". Issue #21169. The lepton relation is a conjecture (row F33). The Lean writes an element of F[i] as its two coordinates. No number changes." },
  ],
});
