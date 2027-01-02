import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bloch-class-under-the-moves",
  title: "The Bloch class of a diagram is kept by the Reidemeister moves, up to 2",
  lean: { ref: "qou:QOU.Archimedean.DiagramBlochClass.two_smul_moves", validation: "leanok" },
  proofs: ["prf:bloch-class-under-the-moves"],
  uses: ["thm:region-equations-of-a-link-diagram", "thm:links-from-braid-words"],
  cites: ["cho-murakami2015"],
  tags: ["bloch-group", "reidemeister-moves", "link-diagram", "five-term-relation"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `two_smul_moves`, from `two_smul_turn`, `two_smul_kink`, `two_smul_bigon_of_good` and `two_smul_triangle`. The other signs of the third move, in the text after the statement, are `diagramClass_neg`, `regNum_neg`, `two_smul_triangle_rot` and `two_smul_triangle_rot_rot`. The six pairs of the third move were found by a linear program over the products of the given units; the proof does not depend on the search." },
  ],
});
