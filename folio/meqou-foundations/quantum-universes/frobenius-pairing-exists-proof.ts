import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-pairing-exists",
  title: "Proof of existence of the Frobenius pairing",
  lean: { ref: "qou:QOU.FrobeniusPairing.frobenius_pairing_every_item" },
  uses: [
    "prop:frobenius-pairing-exists",
    "def:quantum-universe",
    "def:snake-identity",
  ],
});
