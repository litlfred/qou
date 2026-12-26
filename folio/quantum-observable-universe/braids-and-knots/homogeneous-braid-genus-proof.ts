import { proof } from "../../schema/builders";

export default proof({
  label: "prf:homogeneous-braid-genus",
  title: "Proof: the genus of closed homogeneous braids",
  uses: ["prop:homogeneous-braid-genus", "prop:positive-braid-genus"],
});
