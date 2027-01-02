import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:general-position-can-be-reached",
  title: "Every representation with nontrivial pseudo-reflections as meridians gives a solution",
  lean: { ref: "qou:MathlibExt.TileIntegral.Degree.Colouring.general_iff", validation: "leanok" },
  proofs: ["prf:general-position-can-be-reached"],
  uses: ["thm:solutions-from-representations", "thm:link-diagram-of-degree-k"],
  cites: ["cho2014-existence", "yoon2018-potential"],
  tags: ["nahm-equation", "link-diagram", "gluing-equations", "link-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `Colouring.general_iff` (the equivalence) and `Colouring.every_colouring_solves` (the solution) in `MathlibExt/TileIntegral/DegreeGeneralPosition.lean`, for any local ring with infinite residue field, any k >= 2 and any diagram with finitely many crossings and regions; the solution needs a closed diagram. `Colouring.move` is the change by h and h', `Colouring.Unimodular` the second condition, written without coordinates, `mat_pos` the statement at one crossing, and `Matrices.Pos` the list of numbers. The filter of generic points and the lemmas on bases are in `GenericPoints.lean`, the partial sums in `DegreePositions.lean`. By hand only: that over a local ring the second condition means an entry that is a unit, and over a field not zero, that a representation of the link group gives such matrices, and the remarks. Before the proof the claim was tested with random matrices modulo a prime at 20102 single crossings, k = 2 to 5, both signs, with special positions of the vectors included. An independent reader repeated this over a field and over the integers modulo the square of a prime." },
  ],
});
