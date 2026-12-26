import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ckm-mirror-is-vacuum-deck",
  of: "prop:ckm-mirror-is-vacuum-deck",
  title: "Proof of the CKM mirror condition is the deck q to q inverse on the rank-two vacuum algebra, and the deck does not fix the sign of the coupling",
  lean: { ref: "qou:QOU.StandardModel.CkmVacuumMirrorDeck.vacuumMirrorCoupling_is_deck" },
  uses: ["prop:ckm-mirror-is-vacuum-deck"],
});
