import { proposition } from "../../schema/builders";

/**
 * Every subgroup of index five (order 24) in S5 is the stabiliser of a point.
 */
export default proposition({
  label: "prop:index-five-subgroups-are-point-stabilisers",
  title: "Index-five subgroups of S5 are point stabilisers",
  uses: ["prop:strands-are-bring-elliptic-quotients"],
  lean: {
    ref: "qou:QOU.StandardModel.IndexFive.index_five_every_item",
  },
  tags: ["appendix", "standard-model", "brings-surface"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.IndexFive.index_five_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21242." },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`OrderTwentyFourSubgroupsArePointStabilisers.lean`). Closes the cited " +
        "uniqueness step of prop:strands-are-bring-elliptic-quotients. Bean qou-h0zz.",
    },
  ],
});
