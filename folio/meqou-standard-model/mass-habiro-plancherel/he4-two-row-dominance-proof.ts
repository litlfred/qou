import { proof } from "../../schema/builders";

export default proof({
  label: "prf:he4-two-row-dominance",
  title: "Proof that the two-row stratum carries the whole $^4\\mathrm{He}$ Markov trace",
  uses: [
    "prop:he4-two-row-dominance",
    "def:two-row-stratum",
    "meqou-foundations:prop:wenzl-markov-trace-weights",
    "meqou-foundations:prop:macdonald-hook-content-telescope",
    "meqou-geometry-and-mass:prop:convention-d-kills-antisymmetriser",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"which is cited; its Lean statement is pending.\"" },
  ],
});
