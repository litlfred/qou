import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hyperbolic-knot-shape-fields",
  title:
    "Shape fields of hyperbolic knot triangulations, with the edge equations verified exactly",
  computation: {
    engine: "sympy",
    script:
      "computations/probes/qbeta_route75_multiknot_gluing_symbolic_probe.py",
    witness:
      "computations/qbeta-route75-multiknot-gluing-symbolic.witness.json",
    status: "verified",
  },
  tags: [
    "hyperbolic-volume",
    "gluing-equations",
    "shape-field",
    "invariant-trace-field",
    "ideal-triangulation",
    "number-field",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.Backing.HyperbolicKnotShapeFields.hyperbolic_knot_shape_fields",
    validation: "leanok",
  },
  uses: ["prop:thurston-volume-additivity"],
  proofs: ["prf:hyperbolic-knot-shape-fields"],
  cites: ["thurston1978", "neumann-zagier1985", "martelli2016"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 3 and 4): the statement is narrowed to the identities the Lean proves, at every root of the tabulated polynomial (edge equations for all four knots, both cusp equations for 4_1). New bundle Backing.HyperbolicKnotShapeFields.hyperbolic_knot_shape_fields is the lean.ref (the old ref K61.edge_0 was one edge identity). Irreducibility, discriminants and the degree remark moved to rem:hyperbolic-knot-shape-field-degrees.",
    },
  ],
});
