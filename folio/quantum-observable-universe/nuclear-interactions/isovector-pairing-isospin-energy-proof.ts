import { proof } from "../../schema/builders";

export default proof({
  label: "prf:isovector-pairing-isospin-energy",
  of: "prop:isovector-pairing-isospin-energy",
  title: "Proof: Isovector pairing on one shell costs $T(T+1)$",
  uses: ["prop:isovector-pairing-isospin-energy"],
  lean: { ref: "qou:QOU.Nuclear.IsovectorPairing.pairing_energy" },
});
