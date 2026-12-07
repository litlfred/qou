import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperreal-limit-transfer",
  of: "thm:hyperreal-limit-transfer",
  title: "Proof of limit transfer at the hyperreals",
  uses: ["thm:hyperreal-limit-transfer"],
});
