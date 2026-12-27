import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quaternion-right-complex-structure-breaks-to-su2-u1",
  of: "prop:quaternion-right-complex-structure-breaks-to-su2-u1",
  title: "Proof of fixing a complex structure on the right of the quaternions keeps all left multiplications but only complex right multiplications, and the left factor moves the chirality label",
  lean: { ref: "qou:QOU.StandardModel.QuaternionSidedSymmetry.leftMul_comm_chiralGammaU_iff" },
  uses: ["prop:quaternion-right-complex-structure-breaks-to-su2-u1"],
});
