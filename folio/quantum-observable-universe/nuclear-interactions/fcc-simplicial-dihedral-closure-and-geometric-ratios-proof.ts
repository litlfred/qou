import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fcc-simplicial-dihedral-closure-and-geometric-ratios",
  of: "thm:fcc-simplicial-dihedral-closure-and-geometric-ratios",
  title:
    "Half-twist $q_{1/2}$ unit cancellation, closed-layer $(t_e, o_e)$ polynomial summation, and $K_4$ barycentric projection",
  uses: [
    "thm:fcc-simplicial-dihedral-closure-and-geometric-ratios",
    "thm:shared-cluster-octupole-alpha-and-spin-projected-beta",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder.tfcg_five_class_boundary_excess",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Five-class half-twist identities machine-checked in `QOU/Nuclear/HalfTwistDihedralFramingAndPionSphereLadder.lean` and closed-layer dihedral polynomials, $2 D_3$ Hafstad--Teller polyhedra, $K_4$ simplex ratios, and $|S_3| = 6$ Weyl-chamber Higgs fold machine-checked in `QOU/Nuclear/FccAlphaClusterSimplicialAndDimensionlessRatiosN44N47F4.lean`.",
    },
  ],
});
