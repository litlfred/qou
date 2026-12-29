import { proof } from "../../schema/builders";

export default proof({
  label: "prf:full-pole-structure-mass-trace",
  title: "Proof: Cyclotomic expansion of the cleared mass trace",
  uses: ["prop:full-pole-structure-mass-trace"],
  cites: ["jones1987", "habiro2004cyclotomic"],
  citedSteps: [{ cite: "habiro2004cyclotomic" }],
});
