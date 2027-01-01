import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-expansion-atomic",
  title: "Proof of Atomic-braid Habiro expansion: integrality and termination",
  uses: ["cor:habiro-expansion-atomic"],
  citedSteps: [{ cite: "jones1987" }],
});
