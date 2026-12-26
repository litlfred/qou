import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-ohtsuki-expansion",
  title: "Proof: expansion of the Habiro completion at $q = 1 + h$",
  uses: ["prop:habiro-ohtsuki-expansion", "prop:habiro-cyclotomic-series"],
});
