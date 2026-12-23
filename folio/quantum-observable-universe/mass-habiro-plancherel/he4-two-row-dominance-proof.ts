import { proof } from "../../schema/builders";

export default proof({
  label: "prf:he4-two-row-dominance",
  title: "Proof that the two-row stratum carries the whole $^4\\mathrm{He}$ Markov trace",
  uses: [
    "prop:he4-two-row-dominance",
    "def:two-row-stratum",
    "thm:jones-markov-trace",
    "prop:convention-d-kills-antisymmetriser",
  ],
  cites: ["wenzl1988"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "(Superseded 2026-12-23: the weights are proved in `thm:jones-markov-trace`.) Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"which is cited; its Lean statement is pending.\"" },
  ],
});
