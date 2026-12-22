import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-involution-plancherel",
  of: "prop:bar-involution-plancherel",
  title: "Bar and transpose invariance of the Plancherel weights",
  uses: ["prop:bar-involution-plancherel"],
});
