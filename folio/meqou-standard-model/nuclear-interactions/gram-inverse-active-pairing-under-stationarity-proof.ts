import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gram-inverse-active-pairing-under-stationarity",
  of: "prop:gram-inverse-active-pairing-under-stationarity",
  title: "Proof of the Gram-inverse pairing under stationarity",
  uses: ["prop:gram-inverse-active-pairing-under-stationarity"],
  lean: { ref: "qou:QOU.ParticleInteractions.confinement_frobenius_reciprocity" },
});
