import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closed-diagram-observer-independence",
  title: "Closed diagrams read out the same under monoidally related functors",
  tags: ["category-theory", "monoidal-functor", "gauge", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0ClosedDiagramGauge.closed_diagram_gauge_invariance",
    validation: "not_checked",
    mathlibLinks: ["CategoryTheory.NatTrans.IsMonoidal"],
  },
  uses: ["prop:vacuum-monoid", "meqou-annexes:rem:glossary-monoidal-functor"],
  proofs: ["prf:closed-diagram-observer-independence"],
  cites: ["egno2015", "deligne1990"],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "The unit statement is the existing `QOU.PreTranscription.T0RingFree.monoidalNatEnd_app_unit_eq_id`. Deliberately not stated: that open diagrams change under a monoidal automorphism of a single functor (false: naturality makes them commute with it), or that closing is the only map to the vacuum monoid (false: left and right traces and partial closures paired with other cups also land there)." },
  ],
});
