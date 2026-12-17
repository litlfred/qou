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
      body: "Five-class half-twist identities machine-checked in `QOU/Nuclear/HalfTwistDihedralFramingAndPionSphereLadder.lean`; layer polynomials and simplex projections verified symbolically and at 95/85 decimal places in `computations/nuclear/ntable_tier2_n44_fcc_cluster_n47_f4_probe.py`.",
    },
  ],
});
