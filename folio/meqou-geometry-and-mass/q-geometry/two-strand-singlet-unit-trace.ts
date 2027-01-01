import { remark } from "../../schema/builders";

export default remark({
  label: "rem:two-strand-singlet-unit-trace",
  title: "Categorical unit trace of the exclusion-channel singlet idempotent",
  lean: {
    ref: "qou:QOU.PreTranscription.T2SingletUnitObject.trace_singlet_eq_one",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:quantum-observable-universe"],
  tags: ["spectral-completeness", "singlet", "two-strand", "unit-object", "exclusion-channel"],
});
