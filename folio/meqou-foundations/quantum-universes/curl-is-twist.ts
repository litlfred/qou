import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:curl-is-twist",
  title: "Pivotal structures are twists, and the curl is the twist",
  tags: ["category-theory", "braid", "ribbon", "pivotal", "twist", "markov", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0CharacterTwist.pivotal_structures_are_twists",
    validation: "not_checked",
  },
  uses: ["thm:markov-moves-trace-identities", "def:categorical-trace", "def:rigid-monoidal-category"],
  proofs: ["prf:curl-is-twist"],
  cites: ["joyal1993", "turaev1994", "egno2015"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Issue #20871, bean qou-pvtw. Lean: `T0CharacterTwist.pivotal_structures_are_twists` states all five items; item 1 comes from `T0PivotalTwist.pivotalEquivBalanced`, items 2 to 4 from `curl_is_twist`, item 5 from `exists_balanced_not_ribbon`. The earlier `T0KinkLemma` and `T0NegativeKinkLemma` have the curls for the pivotal structure of a given twist, the second under the ribbon condition." },
  ],
});
