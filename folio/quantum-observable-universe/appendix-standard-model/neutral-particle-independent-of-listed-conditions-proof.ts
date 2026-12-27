import { proof } from "../../schema/builders";

export default proof({
  label: "prf:neutral-particle-independent-of-listed-conditions",
  of: "prop:neutral-particle-independent-of-listed-conditions",
  title: "Proof of the integrality, isospin and volume conditions on the five line charges neither prove nor refute that a nucleon or a doublet lepton is neutral",
  lean: { ref: "qou:QOU.StandardModel.NeutralParticleIndependence.neutral_forms" },
  uses: ["prop:neutral-particle-independent-of-listed-conditions"],
});
