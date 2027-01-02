import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bloch-class-under-the-moves",
  title: "The Bloch class of a diagram is kept by the Reidemeister moves",
  lean: { ref: "qou:QOU.Archimedean.DiagramBlochClass.diagramClass_moves", validation: "leanok" },
  proofs: ["prf:bloch-class-under-the-moves"],
  uses: ["thm:region-equations-of-a-link-diagram", "thm:links-from-braid-words"],
  cites: ["cho-murakami2015"],
  tags: ["bloch-group", "reidemeister-moves", "link-diagram", "five-term-relation"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `diagramClass_moves`, from `diagramClass_turn`, `diagramClass_kink`, `diagramClass_bigon` and `diagramClass_triangle`. The other signs of the third move, in the text after the statement, are `diagramClass_neg`, `regNum_neg`, `diagramClass_triangle_rot` and `diagramClass_triangle_rot_rot`. The equalities are exact: `q_mul` (the sum [z] + [1/z] is multiplicative in z) removes the factor 2 of an earlier version. The six pairs of the third move were found by a linear program over the products of the given units; the proof does not depend on the search." },
  ],
});
