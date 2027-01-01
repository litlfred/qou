import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strand-prefixes-not-stable",
  title: "On three strands covering by finite joins is not stable",
  tags: ["braid", "positive-braid-monoid", "weak-order", "grothendieck-topology", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.TraceMonoid.three_strand_prefixes",
    validation: "not_checked",
  },
  uses: ["prop:trace-prefix-causal-site"],
  proofs: ["prf:three-strand-prefixes-not-stable"],
  cites: ["garside1969", "bjorner-brenti2005"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Issue #18316: the computation stood in rem:trace-monoid-braid-words as a check by hand and is now a proved proposition. The join is the join among the prefixes of the given braid (IsJoinBelow). Lean module QOU.PreTranscription.TraceMonoid.PositiveBraids; the monoid N is Nil3, the homomorphism is toNil." },
  ],
});
