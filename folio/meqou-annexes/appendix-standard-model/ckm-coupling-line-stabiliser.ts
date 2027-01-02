import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:ckm-three-plus-one-lines",
  label: "rem:ckm-coupling-line-stabiliser",
  title: "Which symmetry breaking can mark the coupling line",
  tracking: ["qou-juqp"],
  lean: {
    ref: "qou:QOU.StandardModel.CkmCouplingLineStabiliser.labelled_pair_acts_trivially",
  },
  uses: ["conj:ckm-three-plus-one-lines"],
  cites: ["diiura-hagedorn-meloni2015"],
  tags: [
    "appendix",
    "standard-model",
    "ckm",
    "flavor",
    "brings-surface",
    "generations",
  ],
  computation: {
    engine: "python",
    script: "computations/probes/ckm_coupling_line_stabiliser_probe.py",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-19",
      body: "Added on owner card 2026-12-19 13:12:49Z (card cmsg_011bkBLBMGfXd4kzKFRJBWKuJepZssPx5iUgXv9PTJfsgc), verbatim option \"Yes, remark plus Lean\" on \"Add the coupling-line stabiliser table as a remark with a Lean check?\"; docs/coordination/owner-rulings.md. Lean: `QOU/StandardModel/CkmCouplingLineStabiliser.lean` checks every row (`mulPerm_conj`, `fourOne_split_realises_all`, `even_normaliser_acts_by_pm_one`, `tau_even`, `threeTwo_split_acts_by_pm_one`, `threeTwo_split_realises_minus_one`, `labelled_pair_acts_trivially`; owner 2026-12-19 15:22Z \"lean prove all\"), sorry-free, axioms propext, Classical.choice, Quot.sound. Audit docs/audits/2026-12-19-ckm-coupling-line-stabiliser.md; bean qou-juqp; PR #15808. The candidate rule (the zeta^k-eigenline of the C5 element sending the up strand to the down strand) is not derived and stays out of the statement.",
    },
  ],
});
