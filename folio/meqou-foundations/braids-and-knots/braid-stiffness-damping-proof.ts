import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-stiffness-damping",
  of: "prop:braid-stiffness-damping",
  title: "Proof of the stiffness and damping identities",
  uses: ["prop:braid-stiffness-damping"],
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidMechanics.no_resonance" },
});
