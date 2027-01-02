import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bond-share-closed-strands",
  of: "prop:bond-share-closed-strands",
  title: "Proof that the share depends only on the number of strands",
  uses: ["prop:bond-share-closed-strands"],
  lean: { ref: "qou:BraidKnotOctonion.CupCapTrace.bond_share_closed_strands" },
});
