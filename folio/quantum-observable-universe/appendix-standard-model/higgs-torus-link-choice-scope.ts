import { remark } from "../../schema/builders";

export default remark({
  label: "rem:higgs-torus-link-choice-scope",
  title: "What tree-level relations and torus links do not decide about the Higgs",
  lean: { ref: "qou:QOU.EightfoldWay.TauHeckeChainHiggsT28LevelAndPhaseInvariance.higgs_quartic_and_trace_ratio_underdetermined" },
  uses: ["rem:sm-params-higgs-mass"],
  tags: ["standard-model", "higgs", "torus-link", "quartic-coupling", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 9). Covers Section 2 of TauHeckeChainHiggsT28LevelAndPhaseInvariance. HiggsT28LevelSelectionPremise has no instance. The module names two other polynomials, 2 + h² and 2 + 5h² + h⁴, 2P₂ and 2P₄; they are not the 2P_m of the paper, so the block quotes the ordering from QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12 instead. Sorry-free." },
  ],
});
