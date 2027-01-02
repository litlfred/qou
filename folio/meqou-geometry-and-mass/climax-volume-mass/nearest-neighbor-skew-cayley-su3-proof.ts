import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nearest-neighbor-skew-cayley-su3",
  title: "Proof of nearest-neighbor cleared skew-Cayley $\\mathrm{SU}(3)$ unitarity and determinant positivity",
  of: "thm:nearest-neighbor-skew-cayley-su3",
  uses: ["thm:nearest-neighbor-skew-cayley-su3"],
  lean: { ref: "qou:QOU.StandardModel.StrongCPNearestNeighborSU3.strong_cp_nearest_neighbor_su3_package" },
});
