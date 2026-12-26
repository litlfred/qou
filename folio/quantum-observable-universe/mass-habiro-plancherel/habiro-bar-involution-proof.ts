import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-bar-involution",
  title: "Proof: the bar involution $q \\mapsto q^{-1}$ of the Habiro completion",
  uses: ["prop:habiro-bar-involution", "prop:habiro-cyclotomic-series"],
});
