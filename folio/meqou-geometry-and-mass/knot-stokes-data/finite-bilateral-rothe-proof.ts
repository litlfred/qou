import { proof } from "../../schema/builders";

export default proof({
  label: "prf:finite-bilateral-rothe",
  title: "Proof of the finite form of the triple product",
  uses: ["lem:finite-bilateral-rothe"],
});
