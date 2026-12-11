import { proof } from "../../schema/builders";

export default proof({
  label: "prf:topological-mass-cat-descended",
  title: "Proof that the trace of the descended term is the base-level trace",
  uses: ["lem:topological-mass-cat-descended"],
});
