import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:angle-structure-vertex-criterion",
  title: "Edge angles with a full turn around every vertex exist exactly when the vertex criterion holds",
  lean: { ref: "qou:QOU.Optimization.exists_angleStructure_iff",
    validation: "not_checked",
  },
  uses: ["prop:ordered-ring-farkas"],
  cites: ["rivin2003", "farkas1902", "schrijver1986theory"],
  proofs: ["prf:angle-structure-vertex-criterion"],
  tags: ["angle-structures", "farkas-lemma", "ordered-ring", "linear-programming", "integer-weights", "rivin"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/AngleStructureExistence.lean (namespace QOU.Optimization; the structure AngleStructure is in AngleStructureFeasibility.lean, same namespace), no sorry and no axiom. Part 1 is exists_angleStructure_iff (named by lean.ref), assembled from VertexCriterion.of_angleStructure (necessity, any ordered commutative ring; the summed identity is sum_edgeWeight_mul) and exists_int_angleStructure (sufficiency, from ToricConicOpt.OrderedRing.exists_pos_of_no_certificate over ℤ). Part 2 is exists_angleStructure_of_criterion with AngleStructure.scale. Part 3 is vertexCriterion_iff_sign (with edgeWeight_graphStar and max_layer) and exists_angleStructure_graph_iff. The example is tetrahedron_angleStructure. The closing remark on counting edges is not_exists_angleStructure_of_expansion (nestedStars) in AngleStructureFeasibility.lean. Rivin's characterisation of ideal polyhedra is cited, not formalised; its primary paper (Annals of Mathematics 143 (1996)) is not in references.bib, so the survey rivin2003 is cited." },
  ],
});
