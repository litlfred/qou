import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-carrier-component-counts",
  of: "prop:weak-carrier-component-counts",
  title: "Proof of component counts of the two weak carriers: the closure of the square of a full twist on two strands has two components and the closure of the fifth power of the three-strand cycle has one",
  lean: { ref: "qou:QOU.StandardModel.WeakCarrierComponents.t35Perm_cycleType" },
  uses: ["prop:weak-carrier-component-counts"],
});
