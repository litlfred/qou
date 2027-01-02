import { proof } from "../../schema/builders";

export default proof({
  label: "prf:natural-operators",
  title: "Proof: words and passages are natural",
  of: "prop:natural-operators",
  uses: ["prop:natural-operators"],
});
