import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:germ-commutator-q-curvature-conjecture",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.GermCommutatorQCurvatureClass",
    validation: "leanok",
  },
  title: "Independent fermionic observations at a point disagree",
  uses: ["prop:germ-commutator-q-curvature", "def:observation", "rem:two-observer-parallelogram"],
  tags: ["observation", "q-connection", "curvature", "fermion", "conditional"],
  tracking: ["qou-a0bs"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.GermCommutatorQCurvatureClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `germ_commutator_reverse_ne_zero`." },
  ],
});
