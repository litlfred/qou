import { proof } from "../../schema/builders";

export default proof({
  label: "prf:koide-balance-not-rational",
  of: "prop:koide-balance-not-rational",
  title: "Proof of no nonzero triple of root masses whose squares are rational, or rational in the deformation parameter and the volume, satisfies Koide's balance",
  lean: { ref: "qou:QOU.StandardModel.N5KoideS3CirculantAndRadiativeStabilityBridge.n5_koide_diophantine_irrationality_over_Z" },
  uses: ["prop:koide-balance-not-rational"],
});
