import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pair-approach-riccati-law",
  of: "prop:pair-approach-riccati-law",
  title: "Proof: The approach phase of a vortex pair is an exact Riccati flow",
  uses: ["prop:pair-approach-riccati-law"],
  lean: { ref: "qou:QOU.FluidDynamics.PairPhase1.pair_approach_riccati_law" },
});
