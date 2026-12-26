import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetraplectic-su2-not-colour",
  of: "prop:tetraplectic-su2-not-colour",
  title: "Proof of three obstructions to reading the tetraplectic SU(2) as colour: a real triplet is self-conjugate, the block SU(2) is not normal, and S5 has trivial centre",
  lean: { ref: "qou:QOU.StandardModel.ColourObstruction.not_mulEquiv_perm5_of_center" },
  uses: ["prop:tetraplectic-su2-not-colour"],
});
