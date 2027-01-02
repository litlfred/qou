import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-young-symmetrisers-in-the-annulus",
  of: "prop:closed-young-symmetrisers-in-the-annulus",
  title: "Proof: Closed Young symmetrisers are eigenvectors of the meridian map",
  uses: ["prop:closed-young-symmetrisers-in-the-annulus", "prop:young-symmetrisers-over-any-ring"],
  lean: { ref: "qou:QOU.OrientedSkein.OS.lukac_idempotent_meridian" },
});
