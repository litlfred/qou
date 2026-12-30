import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-cyclotomic-series",
  title: "Proof: cyclotomic series in the Habiro completion and their values at roots of cyclotomic polynomials",
  uses: ["prop:habiro-cyclotomic-series", "meqou-geometry-and-mass:def:habiro-ring"],
});
