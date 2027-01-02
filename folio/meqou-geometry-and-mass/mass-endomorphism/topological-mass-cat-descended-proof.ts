import { proof } from "../../schema/builders";

export default proof({
  label: "prf:topological-mass-cat-descended",
  title: "Proof of the trace identity for the descended term",
  uses: ["lem:topological-mass-cat-descended", "prop:descended-integrand-density"],
});
