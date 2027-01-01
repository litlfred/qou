import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperreal-standard-part-transfer",
  renamedFrom: ["prf:hyperreal-limit-transfer"],
  title: "Proof of hyperreal standard-part limit transfer and order preservation",
  of: "thm:hyperreal-standard-part-transfer",
  uses: ["thm:hyperreal-standard-part-transfer"],
  cites: ["robinson1966"],
});
