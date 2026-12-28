import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:double-crossing-cayley-and-commutator-cube",
  title: "The double crossing is a Cayley transform with parameter h over the quantum two, the commutator of adjacent crossings cubes to minus the quantum three times itself, and no ordered quotient has a square root of minus one",
  lean: { ref: "qou:QOU.StandardModel.WeakComparisonGap.commutator_cube" },
  uses: ["conj:weak-axial-cabibbo-cayley"],
  tags: ["cabibbo", "cayley", "hecke-algebra", "rotation"],
  proofs: ["prf:double-crossing-cayley-and-commutator-cube"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers WeakComparisonGap. Rings with a central h; ordered commutative rings for the last part. Sorry-free, no measured value." },
  ],
});
