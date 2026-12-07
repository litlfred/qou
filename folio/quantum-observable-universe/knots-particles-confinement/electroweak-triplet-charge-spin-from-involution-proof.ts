import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ew-triplet-charge-spin-from-involution",
  of: "thm:ew-triplet-charge-spin-from-involution",
  title: "Proof that the sector label and charge are computed by the spin involution",
  uses: ["thm:ew-triplet-charge-spin-from-involution", "def:spin-involution", "prop:self-dual-higgs-real-volume"],
  lean: { ref: "qou:QOU.ParticleInteractions.ew_charge_spin_forced" },
});
