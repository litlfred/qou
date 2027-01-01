import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s5-index-five-subgroups-are-point-stabilisers",
  renamedFrom: ["prop:index-five-subgroups-are-point-stabilisers"],
  title: "Index-five subgroups of S₅ are point stabilisers",
  uses: ["prop:strands-as-bring-elliptic-quotients"],
  lean: {
    ref: "qou:QOU.StandardModel.IndexFive.eq_stab_of_index_five",
  },
  proofs: ["prf:s5-index-five-subgroups-are-point-stabilisers"],
  tags: ["brings-surface", "symmetric-group", "stabilisers", "elliptic-quotients"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body: "Sorry-free (`OrderTwentyFourSubgroupsArePointStabilisers.lean`: `eq_stab_of_index_five`). Closes the uniqueness step of prop:strands-as-bring-elliptic-quotients.",
    },
  ],
});
