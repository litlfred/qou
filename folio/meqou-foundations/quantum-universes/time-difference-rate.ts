import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:time-difference-rate",
  title: "The rate of a step is a derivation to first order",
  tags: ["category-theory", "time", "kaehler"],
  lean: {
    ref: "qou:MathlibExt.TimeDifference.rate_statement",
    validation: "not_checked",
  },
  uses: ["def:time-difference", "prop:time-difference-calculus", "prop:time-difference-by-parts"],
  proofs: ["prf:time-difference-rate"],
  cites: [],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "The q-shift example is `MathlibExt.TimeDifference.shift_rate`." },
  ],
});
