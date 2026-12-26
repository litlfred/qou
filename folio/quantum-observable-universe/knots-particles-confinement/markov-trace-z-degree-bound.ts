import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-z-degree-bound",
  title: "Any Markov trace on a Hecke-type braid tower has z-degree at most the word length minus the strand number plus one, with equality on positive words",
  lean: { ref: "qou:QOU.StandardModel.MFWBraidedTraceDegree.trace_word_mem" },
  uses: ["prop:crossing-energy-word-functional"],
  tags: ["markov-trace", "hecke-algebra", "homfly", "morton-franks-williams"],
  proofs: ["prf:markov-trace-z-degree-bound"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers MFWBraidedTraceDegree. Commutative ring with an abstract z-filtration; the Laurent-polynomial filtration is supplied in the same module. The homogeneous two-sign case is in MFWHomogeneousColumns (not this block). Sorry-free, no measured value." },
  ],
});
