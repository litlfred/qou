import { proof } from "../../schema/builders";

export default proof({
  label: "prf:taylor-series-from-values-at-roots-of-unity",
  of: "prop:taylor-series-from-values-at-roots-of-unity",
  title: "Proof: The Taylor series at $q = 1$ from the values at roots of unity",
  uses: ["prop:taylor-series-from-values-at-roots-of-unity", "prop:habiro-cyclotomic-series", "meqou-geometry-and-mass:thm:torus-knot-n-dim-jones"],
  cites: ["habiro2004cyclotomic"],
  lean: { ref: "qou:QOU.BraidKnot.QHabiro.jet_eq_of_values" },
});
