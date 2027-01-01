import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetrahedral-drift-sweedler-euler",
  renamedFrom: ["prf:tetrahedral-drift-sweedler-mean-and-euler-operator"],
  title: "Proof: tetrahedral drift cancellation, geometric mean uniqueness, and the Euler derivation",
  uses: ["prop:tetrahedral-drift-sweedler-euler"],
});
