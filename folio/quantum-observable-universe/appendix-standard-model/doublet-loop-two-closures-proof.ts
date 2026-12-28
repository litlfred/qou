import { proof } from "../../schema/builders";

export default proof({
  label: "prf:doublet-loop-two-closures",
  of: "prop:doublet-loop-two-closures",
  title: "Proof of the rank two doublet has two closures, the antisymmetric snake with loop value minus the quantum two and the pivotal closure with plus the quantum two, and only the pivotal one is invariant under a hypercharge scalar",
  lean: { ref: "qou:QOU.StandardModel.VevDoubletLoopClosure.eps_closure_hypercharge" },
  uses: ["prop:doublet-loop-two-closures"],
});
