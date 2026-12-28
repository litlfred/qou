import { proof } from "../../schema/builders";

export default proof({
  label: "prf:unitarity-does-not-fix-frobenius-positivity",
  of: "prop:unitarity-does-not-fix-frobenius-positivity",
  title: "Proof that unitarity does not fix the sign of the Frobenius pairing",
  uses: ["prop:unitarity-does-not-fix-frobenius-positivity"],
  lean: { ref: "qou:QOU.IndefinitePairing.unitarity_does_not_fix_positivity_every_item" },
});
