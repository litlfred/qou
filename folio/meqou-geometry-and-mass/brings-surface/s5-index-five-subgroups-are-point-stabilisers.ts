import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s5-index-five-subgroups-are-point-stabilisers",
  renamedFrom: ["prop:index-five-subgroups-are-point-stabilisers"],
  title: "Index-five subgroups of S₅ are point stabilisers",
  uses: ["prop:strands-as-bring-elliptic-quotients"],
  lean: {
    ref: "qou:QOU.StandardModel.IndexFive.index_five_every_item",
  },
  proofs: ["prf:s5-index-five-subgroups-are-point-stabilisers"],
  tags: ["brings-surface", "symmetric-group", "stabilisers", "elliptic-quotients"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.IndexFive.index_five_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21242." },
    {
      kind: "status",
      date: "2026-11-28",
      body: "Sorry-free (`OrderTwentyFourSubgroupsArePointStabilisers.lean`: `eq_stab_of_index_five`). Closes the uniqueness step of prop:strands-as-bring-elliptic-quotients.",
    },
  ],
});
