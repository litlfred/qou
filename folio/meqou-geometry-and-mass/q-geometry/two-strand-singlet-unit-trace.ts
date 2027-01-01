import { remark } from "../../schema/builders";

export default remark({
  label: "rem:two-strand-singlet-unit-trace",
  renamedFrom: ["rem:em-spectral-singlet-unit-object"],
  title: "The exclusion singlet summand $V_-$ and the unit object",
  uses: ["meqou-foundations:def:quantum-observable-universe"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2SingletUnitObject.trace_singlet_eq_one",
    validation: "leanok",
  },
  tags: ["spectral-completeness", "singlet", "two-strand", "unit-object", "ring-first"],
});
