import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:all-solutions-come-from-representations",
  title: "The proper solutions of degree k are those of representations",
  lean: { ref: "qou:MathlibExt.TileIntegral.Degree.solutions_from_representations", validation: "leanok" },
  proofs: ["prf:all-solutions-come-from-representations"],
  uses: ["thm:solutions-from-representations", "thm:link-diagram-of-degree-k"],
  cites: ["cho2014-existence", "yoon2018-potential"],
  tags: ["nahm-equation", "link-diagram", "link-group", "transvection", "leading-minors"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `Degree.solutions_from_representations` in `MathlibExt/TileIntegral/DegreeAll.lean`. `Plane` is the connected diagram with its arcs and two more regions than crossings, `Proper` the three conditions on the point, and `Wirt` the relation at a crossing. Steps: `Inside.toCell` and `inside_solved` (one crossing), `all_solutions` (whole diagram, if and only if), `Cell.rank_two` and `Local.toMatrices` (matrices at one crossing), `strand_unique` and `Plane.vertex_closed` (gluing). `Solution.proper` shows that the points of thm:solutions-from-representations are proper. By hand only: that the matrices are in general position, that the quanta of the point are those of the matrices, that the relations at the crossings are those of the link group, and the remarks on the conditions 2 and 3." },
  ],
});
