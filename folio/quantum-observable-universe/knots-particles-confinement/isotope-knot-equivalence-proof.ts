import { proof } from "../../schema/builders";

export default proof({
  label: "prf:isotope-knot-equivalence",
  title: "Proof of a reflexive, symmetric, transitive isotope relation is an equivalence",
  uses: ["prop:isotope-knot-equivalence"],
});
