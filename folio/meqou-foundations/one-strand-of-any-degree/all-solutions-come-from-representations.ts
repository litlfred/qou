import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:all-solutions-come-from-representations",
  title: "All solutions of degree k come from representations",
  lean: { ref: "qou:MathlibExt.TileIntegral.Degree.solutions_from_representations", validation: "leanok" },
  proofs: ["prf:all-solutions-come-from-representations"],
  uses: ["thm:solutions-from-representations", "thm:link-diagram-of-degree-k"],
  cites: ["cho2014-existence", "yoon2018-potential"],
  tags: ["nahm-equation", "link-diagram", "link-group", "transvection", "leading-minors"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `Degree.solutions_from_representations` in `MathlibExt/TileIntegral/DegreeAll.lean`. `Plane` is the connected diagram with its arcs and two more regions than crossings, `GoodPoint` says that all tiles are good, and `Wirt` is the relation at a crossing. Steps: `Inside.toCell` and `inside_solved` (one crossing), `all_solutions` (whole diagram, if and only if), `Cell.rank_two` and `Local.toMatrices` (matrices at one crossing), `strand_unique` and `Plane.vertex_closed` (gluing). An earlier version asked for two more conditions on the point, which are not needed. By hand only: that the matrices are in general position, that the quanta of the point are those of the matrices, that the relations at the crossings are those of the link group, and the remarks on k = 2." },
  ],
});
