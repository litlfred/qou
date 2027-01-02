import { proof } from "../../schema/builders";

export default proof({
  label: "prf:plane-partitions-in-a-box",
  of: "prop:plane-partitions-in-a-box",
  title: "Proof: Plane partitions in a box",
  uses: ["prop:plane-partitions-in-a-box"],
  cites: ["stanley1999"],
  lean: { ref: "qou:QOU.Mathlib.MacMahonBox.qEhrhart_grid" },
});
