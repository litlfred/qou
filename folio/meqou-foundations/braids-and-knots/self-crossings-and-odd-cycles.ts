import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:self-crossings-and-odd-cycles",
  title: "Components without net self-crossing have an odd number of strands",
  lean: { ref: "qou:QOU.MassTheory.NeutralWordOddCycles.odd_of_mem_cycleType" },
  proofs: ["prf:self-crossings-and-odd-cycles"],
  uses: ["prop:braid-closure-geometry"],
  tags: ["braid-closure", "writhe", "permutation", "parity"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 5). Lean (QOU/MassTheory/NeutralWordOddCycles.lean): even_cross_iff is (a). selfCross_zmod and neg_one_pow_invOn_cycleOf are the two halves of the congruence in (b), for cycles of length at least 2; for a fixed point both sides are 0. odd_of_mem_cycleType is the second sentence of (b). perm_eq_one_of_selfNeutral_reading3 is (c). The sentence on characters of S_6 is proved in BraidKnotOctonion/TwoRowYoungRule.lean. The examples are checked on this page only." },
  ],
});
