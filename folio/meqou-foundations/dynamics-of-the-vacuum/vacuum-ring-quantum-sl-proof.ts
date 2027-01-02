import { proof } from "../../schema/builders";

export default proof({
  of: "prop:vacuum-ring-quantum-sl",
  label: "prf:vacuum-ring-quantum-sl",
  title: "Proof: quantum $SL_n$ over the vacuum ring",
  lean: {
    ref: "qou:BraidKnotOctonion.VacuumRingStrand.vacuum_ring_quantum_sl_every_item",
    validation: "leanok",
  },
  uses: ["prop:vacuum-ring-quantum-sl", "prop:vacuum-ring-strand", "def:aether-parameter"],
});
