import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pure-gauge-pairing-zero-modes",
  title: "Proof: invariant directions, and the coevaluation killing the mate generators",
  lean: { ref: "qou:QOU.Variational.pure_gauge_zero_modes" },
  uses: ["prop:pure-gauge-pairing-zero-modes"],
});
