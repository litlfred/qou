import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-instanton-bpst",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalInstantonBPSTClass",
    validation: "not_checked",
  },
  title: "Descent of the classical instanton",
  uses: ["def:categorical-instanton", "prop:categorical-instanton-exists"],
  tracking: ["qou-vqbn"],
  cites: ["landi-pagani-reina2006", "belavin-polyakov-schwartz-tyupkin1975"],
  tags: ["existence", "instanton", "descent"],
  authorNotes: [
    { kind: "refined-framing", date: "2027-01-01", body: "Classical part added (bean qou-vqbn). Lean: AlgebraicBPST.Chart.field_eq, Chart.field_selfDual, affine_field_ne_zero, affine_gauge_not_constant. The class in lean.ref holds four numbers and no connection, so it is not marked as stating the conjecture." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalInstantonBPSTClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `bpst_instanton_action_pos`." },
  ],
});
