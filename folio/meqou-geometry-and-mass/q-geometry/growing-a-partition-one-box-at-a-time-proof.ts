import { proof } from "../../schema/builders";

export default proof({
  label: "prf:growing-a-partition-one-box-at-a-time",
  of: "prop:growing-a-partition-one-box-at-a-time",
  title: "Proof: Growing a partition one box at a time",
  uses: ["prop:growing-a-partition-one-box-at-a-time"],
  lean: { ref: "qou:QOU.QPlancherelProcess.feray_meliot_proposition_2_1" },
});
