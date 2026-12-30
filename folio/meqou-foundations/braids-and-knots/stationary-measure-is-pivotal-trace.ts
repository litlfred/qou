import { remark } from "../../schema/builders";

export default remark({
  label: "rem:stationary-measure-is-pivotal-trace",
  title: "The stationary measure is the normalised pivotal trace",
  interprets: "rem:exclusion-forces-convention-d",
  uses: ["rem:exclusion-forces-convention-d"],
  cites: ["reshetikhin-turaev1990", "kassel1995", "jones1987"],
  lean: {
    ref: "qou:QOU.QBeta.MarkovLensBernoulliTwist.pivotalTrace_div_eq_expectation_three",
  },
  tags: ["exclusion-process", "two-row-markov-trace", "markov-trace", "pivotal-trace", "monte-carlo"],
  authorNotes: [
    { kind: "note", date: "2026-12-05", body: "Added on the owner's request in the Markov-lens thread (\"write this up as a remark, with a Lean statement that the stationary measure equals the normalised pivotal trace on V^⊗3\"; bean qou-jm0v, PR #11253). Lean: `QOU/Nuclear/MarkovLensBernoulliTwist.lean`, section Pivotal, proved for every n over a generic field; `_three` is the n = 3 case. The negative-diagonal obstruction is `tnn_diag_neg` in the same file. No number changes." },
  ],
});
