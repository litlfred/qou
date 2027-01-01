import { proof } from "../../schema/builders";

export default proof({
  of: "prop:vacuum-ring-strand",
  label: "prf:vacuum-ring-strand",
  title: "Proof: the strand of degree two over the vacuum ring",
  lean: {
    ref: "qou:BraidKnotOctonion.VacuumRingStrand.vacuum_ring_strand_every_item",
    validation: "leanok",
  },
  uses: ["prop:vacuum-ring-strand", "def:aether-parameter"],
});
