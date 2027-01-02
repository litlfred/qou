import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-trefoil-cyclotomic-expansion",
  title: "Proof: the Rosso–Jones sum of the trefoil is Habiro's cyclotomic sum",
  uses: ["prop:habiro-trefoil-cyclotomic-expansion", "prop:habiro-coloured-jones-root-value"],
});
