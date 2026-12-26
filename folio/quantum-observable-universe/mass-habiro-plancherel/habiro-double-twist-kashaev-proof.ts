import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-double-twist-kashaev",
  title: "Proof: Habiro elements of the double twist knots and their values at roots of $\\Phi_N$",
  uses: ["prop:habiro-double-twist-kashaev", "prop:habiro-cyclotomic-series", "prop:habiro-coloured-jones-root-value"],
});
