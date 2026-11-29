import { proof } from "../../schema/builders";

export default proof({
  label: "prf:plk-fixed-strand-unknot",
  title: "Proof that a fixed strand closes to an unknot",
  uses: ["thm:plk-fixed-strand-unknot"],
});
