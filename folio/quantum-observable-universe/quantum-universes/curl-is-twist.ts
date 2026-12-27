import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:curl-is-twist",
  title: "Pivotal structures are twists, and the curl is the twist",
  tags: ["category-theory", "braid", "ribbon", "pivotal", "twist", "markov", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0PivotalTwist.curl_is_twist",
    validation: "not_checked",
  },
  uses: ["thm:markov-moves-trace-identities", "def:categorical-trace", "def:rigid-monoidal-category"],
  proofs: ["prf:curl-is-twist"],
  cites: ["joyal1993", "turaev1994", "egno2015"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Issue #20871, bean qou-pvtw. Lean: item 1 is `T0PivotalTwist.pivotalEquivBalanced`; items 2 to 4 are `curl_is_twist` (from `ptrRight_braiding`, `mate_ptrRight_braiding_inv`, `ptrRight_braiding_inv_iff`); item 5 is `T0CharacterTwist.exists_balanced_not_ribbon`. The earlier `T0KinkLemma` and `T0NegativeKinkLemma` have the curls for the pivotal structure of a given twist, the second under the ribbon condition." },
  ],
});
