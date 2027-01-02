import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bond-share-largest-group",
  of: "prop:bond-share-largest-group",
  title: "Proof that the share depends only on a common neighbour",
  uses: ["prop:bond-share-largest-group", "prop:bond-share-closed-strands"],
  lean: { ref: "qou:QOU.Nuclear.BondLargestGroup.bond_largest_group" },
});
