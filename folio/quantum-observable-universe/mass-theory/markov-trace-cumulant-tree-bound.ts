import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-cumulant-tree-bound",
  title: "Tree-graph bound on the cumulants of the centred Temperley–Lieb generator sum",
  lean: { ref: "qou:QOU.Observations.QCltMarkovTreeGraph.abs_kap_mom_le_fmn",
    validation: "not_checked",
  },
  uses: ["prop:markov-trace-cumulants-eventually-affine"],
  cites: ["feray-meliot-nikeghbali2019"],
  proofs: ["prf:markov-trace-cumulant-tree-bound"],
  tags: ["q-clt", "cumulant", "markov-trace", "temperley-lieb", "tree-graph-bound", "cluster-expansion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/QCltMarkovTreeGraph.lean, with lean/QOU/Observations/QCltMarkovTreeBound.lean and QCltMarkovCumulantBound.lean; no sorry and no axiom. Over ℝ (δ ε : ℝ), as in the Lean. Item 4 is abs_kap_mom_le_fmn (lean.ref), which applies QCltMarkovTreeBound.abs_kap_mom_le_fmn_of_treeGraphBound to treeGraphBound; the intermediate form n·r^r·6^(r−1)·A^r is QCltMarkovTreeBound.abs_kap_mom_le_of_treeGraphBound. Item 1 is QCltMarkovCumulantBound.abs_M_le (A is AB δ ε). Item 2 is treeGraphBound, which discharges the hypothesis TreeGraphBound of QCltMarkovTreeBound; the abstract form is kap_bound (from kap_cluster, E_phi_le, top_count), and the Temperley–Lieb input is mS_eq_E, mS_fac and abs_mS_le. Item 3 is QCltMarkovTreeBound.sum_card_trees. The weaker bound with an extra (r−1)!, QCltMarkovCumulantBound.abs_kap_mom_le, is not stated." },
  ],
});
