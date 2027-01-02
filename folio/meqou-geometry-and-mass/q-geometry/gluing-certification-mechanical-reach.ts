import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:gluing-certification-mechanical-reach",
  title:
    "Edge equations of twenty-seven census triangulations, to shape-field degree 14 and 14 tetrahedra, hold at every root of the shape-field polynomial",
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
    "cusp-equations",
    "ideal-triangulation",
    "shape-field",
    "codegen",
    "certificates",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.Backing.GluingCertificationMechanicalReach.gluing_certification_mechanical_reach",
    validation: "leanok",
  },
  uses: ["thm:gluing-equations-do-not-detect-hyperbolicity"],
  proofs: ["prf:gluing-certification-mechanical-reach"],
  cites: ["thurston1978", "neumann-zagier1985"],
});
