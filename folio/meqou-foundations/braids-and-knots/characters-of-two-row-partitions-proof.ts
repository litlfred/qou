import { proof } from "../../schema/builders";

export default proof({
  label: "prf:characters-of-two-row-partitions",
  of: "prop:characters-of-two-row-partitions",
  title: "Proof: Characters of two-row partitions count invariant subsets",
  uses: ["prop:characters-of-two-row-partitions", "prop:self-crossings-and-odd-cycles"],
  cites: ["sagan2001"],
  lean: { ref: "qou:QOU.BraidKnot.TwoRowYoungRule.spechtRep_trace_eq_ak" },
});
