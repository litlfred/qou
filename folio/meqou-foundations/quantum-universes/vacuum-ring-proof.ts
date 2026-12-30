import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vacuum-ring",
  title: "Proof of the vacuum ring corollary",
  lean: { ref: "qou:QOU.BraidKnotOctonion.VacuumRingModule.vacuum_ring_every_item" },
  uses: ["cor:vacuum-ring", "prop:vacuum-monoid"],
});
