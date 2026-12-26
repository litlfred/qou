import { proof } from "../../schema/builders";

export default proof({
  label: "prf:harmonic-modes-flat-twist",
  of: "prop:harmonic-modes-flat-twist",
  title: "Proof: A flat twist cannot remove the undamped modes on a surface of negative Euler characteristic",
  uses: ["prop:harmonic-modes-flat-twist"],
  lean: { ref: "qou:QOU.FluidDynamics.TwistedHarmonic.bring_twisted_H1_pos" },
});
