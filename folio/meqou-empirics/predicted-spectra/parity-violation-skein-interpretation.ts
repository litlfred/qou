import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:parity-violation-skein",
  label: "rem:parity-violation-skein-interpretation",
  cites: ["wu1957parity"],
  title: "Physical interpretation: maximal parity violation and CP",
  uses: ["meqou-standard-model:prop:parity-violation-skein", "meqou-standard-model:def:beta-decay-skein"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`QOU.StandardModel.AntiparticleDualWeightTrace.trace_dual_weight`)" },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21): relabelled the electron from the trefoil T_{2,3} to the word sigma_0 sigma_1 sigma_0 in B_3 (closure: Hopf link). Wording only; no number moved." },
  ],
});
