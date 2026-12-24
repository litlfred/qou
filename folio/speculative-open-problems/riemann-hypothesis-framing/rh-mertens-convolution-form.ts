import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-mertens-convolution-form",
  title: "The Riemann hypothesis as a growth bound in the Dirichlet convolution ring",
  interprets: "conj:classical-riemann-hypothesis",
  uses: [
    "conj:classical-riemann-hypothesis",
    "conj:macroscopic-stability-equivalence",
  ],
  lean: {
    ref: "qou:QOU.Transcendental.Zeta.MertensForm.riemannHypothesis_iff_tail",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Owner request (thread \"Restate RH inside QOU in Lean\", 2026-12-04): state RH non-analytically as far as possible. Integer side sorry-free in MathlibExt.MertensConvolutionBound; Littlewood's equivalence is the cited conditional class LittlewoodMertens (not formalised)." },
    { kind: "status", date: "2026-12-22", body: "Littlewood's equivalence is proved, as the instance QOU.Transcendental.Zeta.MertensForm.littlewoodMertens; the general form is SummatoryContinuation.LFunction_ne_zero_iff." },
  ],
  cites: ["littlewood1912", "titchmarsh1986", "vonkoch1901"],
  tags: ["riemann-hypothesis", "mertens", "dirichlet-convolution", "non-analytic"],
});
