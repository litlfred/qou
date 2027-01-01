import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:nearest-neighbor-skew-cayley-su3",
  renamedFrom: ["thm:nearest-neighbor-complex-cayley-su3"],
  title: "Nearest-neighbor cleared skew-Cayley $\\mathrm{SU}(3)$ unitarity and strictly positive bi-unitary determinant",
  uses: ["meqou-foundations:def:gauge-action-groupoid"],
  lean: { ref: "qou:QOU.StandardModel.StrongCPNearestNeighborSU3.strong_cp_nearest_neighbor_su3_package" },
  tags: ["algebra", "skew-cayley", "su3", "unitary-matrix", "commutative-ring"],
  proofs: ["prf:nearest-neighbor-skew-cayley-su3"],
  computation: {
    engine: "python+mpmath",
    script: "computations/standard_model/sm_row36_thetabar_n47_probe.py",
    witness: "computations/standard_model/sm-row36-thetabar-n47.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
});
