import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:formal-q-exponential-ladder-mode-obstructions",
  renamedFrom: ["prop:ladder-kernel-constraints"],
  title: "Mode-number and $q$-Bessel obstructions for formal ladders with $(c_0, c_1, c_2) = (1, 0, -1)$",
  lean: {
    ref: "qou:QOU.QBeta.LadderKernelConstraints.ladder_kernel_constraints",
    validation: "leanok",
  },
  uses: ["prop:q-difference-coefficient-recursions"],
  proofs: ["prf:formal-q-exponential-ladder-mode-obstructions"],
  tags: ["q-exponential", "precision-ladder", "recursion", "q-bessel"],
});
