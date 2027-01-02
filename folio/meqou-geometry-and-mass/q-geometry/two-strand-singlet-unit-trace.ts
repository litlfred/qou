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
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Lean for the last step of the scale: MathlibExt.CrossingOfAPair.scale_sq (r is the inverse of u, so (r^2 q)^2 = 1 is u^4 = q^2), over any commutative ring; MathlibExt.CrossingOfAPair.slide gives a b = 1 and the loop value from sliding a strand past the cup, under the two cancellation hypotheses stated there." },
  ],
  tags: ["spectral-completeness", "singlet", "two-strand", "unit-object", "ring-first"],
});
