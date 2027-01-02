import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lagrangian-dual-function",
  renamedFrom: ["meqou-annexes:prf:lagrangian-dual-function"],
  title: "Proof: the Lagrangian dual function of a finite candidate set over an ordered ring",
  lean: { ref: "qou:QOU.Optimization.LagrangianCollisionFlow.lagrangian_dual_function" },
  uses: ["prop:lagrangian-dual-function"],
});
