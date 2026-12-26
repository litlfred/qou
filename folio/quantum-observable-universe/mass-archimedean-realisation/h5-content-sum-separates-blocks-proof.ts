import { proof } from "../../schema/builders";

export default proof({
  label: "prf:h5-content-sum-separates-blocks",
  of: "prop:h5-content-sum-separates-blocks",
  title: "Proof of the content sum of a partition of five separates and orders the seven blocks of the Hecke algebra on five strands",
  lean: { ref: "qou:QOU.StandardModel.F15F16QuarkYukawaHierarchyAndH5PartitionBridge.h5_all_seven_consecutive_gaps" },
  uses: ["prop:h5-content-sum-separates-blocks"],
});
