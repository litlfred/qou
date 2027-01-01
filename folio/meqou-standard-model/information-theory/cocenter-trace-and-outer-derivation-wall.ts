import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cocenter-trace-and-outer-derivation-wall",
  title:
    "Hochschild cocenter factorisation of cyclic traces, conjugation quantifier blindness, and the outer-derivation decision criterion",
  lean: {
    ref: "qou:QOU.Information.cocenter_trace_and_outer_derivation_wall",
    validation: "leanok",
  },
  proofs: ["prf:cocenter-trace-and-outer-derivation-wall"],
  uses: [
    "meqou-foundations:prop:hochschild-cocenter-cyclic-trace-factorisation", "meqou-geometry-and-mass:prop:block-rigidity",
    "prop:bounded-width-trace-cost",
  ],
  cites: [
    "weibel1994",
    "geckpfeiffer2000",
    "jones1987",
    "aaronsonwigderson2009",
  ],
  tags: [
    "hochschild-homology",
    "cocenter",
    "markov-trace",
    "outer-derivation",
    "counting-vs-decision",
    "surreal-birthday",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-16",
      body: "Exposes the compiled 0-sorry algebraic spine of QOU.InformationTheory.{CocenterTraceFactor, MagnitudeTraceCommutator, MagnitudeAxisBoundary, OuterDerivationResidue} over generic [CommRing R] (§7c: 0 ℝ, 0 Matrix, 0 Classical). Anchors speculative-open-problems P-vs-NP framing (#meqou-standard-model:prop:cocenter-trace-and-outer-derivation-wall).",
    },
  ],
});
