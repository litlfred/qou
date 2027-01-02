import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-beta-eigenphase-hecke-obstruction",
  renamedFrom: ["meqou-standard-model:prop:q-beta-eigenphase-hecke-obstruction"],
  lean: {
    ref: "qou:QOU.Transcendental.CosResummationNoGo.no_two_cos_alpha_every_item",
  },
  title:
    "No element of $H_3(q)$ with coefficients rational in $q$ has eigenvalues $e^{\\pm i(z-1)h/2}$ on $V_{(2,1)}$",
  uses: ["meqou-foundations:def:hecke-normal-form"],
  proofs: ["prf:q-beta-eigenphase-hecke-obstruction"],
  tags: ["q-beta", "eigenphase", "obstruction", "hecke-algebra", "transcendence"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Transcendental.CosResummationNoGo.no_two_cos_alpha_every_item (QOU/Transcendental/Nuclear/CosResummationNoGo/EveryItem.lean); before, it named no_hecke_element_trace_eq only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
  ],
});
