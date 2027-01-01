import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wedderburn-weight-canonical",
  title: "Proof of the canonical Wedderburn-block weight and its BW and LP scalings",
  uses: [
    "prop:wedderburn-weight-canonical",
    "prop:wedderburn-as-noncomm-fourier",
    "meqou-foundations:prop:split-hecke-plancherel-weights",
    "meqou-geometry-and-mass:rem:markov-z-reconciliation",
  ],
  cites: ["wenzl1988"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The closed form of the Markov weights is proved for every $z$ in `QOU.SchurWeyl.SeminormalRep.eq_ocneanuWtrace_of_markov`." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"This closed form is cited from \\cite{wenzl1988}; its Lean statement is pending.\"" },
  ],
});
