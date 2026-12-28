import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:temperley-lieb-three-traces-and-the-axial-clause",
  title: "Traces on the three strand Temperley Lieb algebra form a two dimensional space with a unique Markov state, and the axial clause of the axial Cabibbo conjecture is five thirds of a Jones Wenzl trace",
  lean: { ref: "qou:QOU.StandardModel.WeakAxialCabibboCayleyStructure.tl3_markov_trace_unique" },
  uses: ["conj:weak-axial-cabibbo-cayley"],
  tags: ["temperley-lieb", "markov-trace", "jones-wenzl", "axial-coupling"],
  proofs: ["prf:temperley-lieb-three-traces-and-the-axial-clause"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers WeakAxialCabibboCayleyStructure. Any commutative ring with the stated unit hypotheses; consequences of a class with no instance. Sorry-free, no measured value." },
  ],
});
