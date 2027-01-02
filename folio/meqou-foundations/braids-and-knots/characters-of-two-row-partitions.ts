import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:characters-of-two-row-partitions",
  title: "Characters of two-row partitions count invariant subsets",
  lean: { ref: "qou:QOU.BraidKnot.TwoRowYoungRule.spechtRep_trace_eq_ak" },
  proofs: ["prf:characters-of-two-row-partitions"],
  uses: ["prop:self-crossings-and-odd-cycles"],
  cites: ["sagan2001", "james1978"],
  tags: ["symmetric-group", "specht-module", "characters", "permutations"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 11). Lean: BraidKnotOctonion/TwoRowYoungRule.lean. Item 1 is spechtRep_trace_eq_ak, with a_k computed from the cycle lengths, and spechtRep_trace_eq_subsetSums with a labelling of the cycles; item 2 is succ_le_two_pow_of_character_nonneg; the kernel is specht_eq_ker; the invariant subsets are fixedSubsets_eq; the statement on six strands is perm_eq_one_of_character_nonneg. The same rule for permutations of n letters, with n fixed in advance, is spechtRepAt_trace_eq_ak. Lean writes the partition as (m, j + 1) with j + 1 at most m, so k = j + 1 and n = m + j + 1. Not in Lean: the examples. The product formula is not a theorem in Lean; the sums over sets of cycles are used directly." },
  ],
});
