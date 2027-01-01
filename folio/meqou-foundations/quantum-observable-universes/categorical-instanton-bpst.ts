import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-instanton-bpst",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalInstantonBPSTClass",
    validation: "leanok",
  },
  title: "Descent of the classical instanton",
  uses: ["def:categorical-instanton", "prop:categorical-instanton-exists"],
  tracking: ["qou-vqbn"],
  cites: ["belavin-polyakov-schwartz-tyupkin1975"],
  tags: ["existence", "instanton", "descent"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalInstantonBPSTClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `bpst_instanton_action_pos`." },
  ],
});
