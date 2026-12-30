import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:trace-normal-form",
  title: "Normal form of a trace, and positive braids",
  tags: ["trace-monoid", "normal-form", "concurrency", "positive-braid-monoid", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.TraceMonoid.trace_normal_form",
    validation: "not_checked",
  },
  uses: ["prop:trace-prefix-causal-site"],
  proofs: ["prf:trace-normal-form"],
  cites: ["cartier-foata1969", "garside1969"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Issue #18316: the normal form was cited (Cartier-Foata) in rem:trace-monoid-braid-words and is now proved over any alphabet. Lean modules QOU.PreTranscription.TraceMonoid.NormalForm and QOU.PreTranscription.TraceMonoid.PositiveBraids; PosBraid n has n generators, so n + 1 strands." },
  ],
});
