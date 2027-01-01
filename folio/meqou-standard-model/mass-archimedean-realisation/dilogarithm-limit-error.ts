import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:dilogarithm-limit-error",
  title: "The dilogarithm limit with an explicit two-sided error",
  lean: {
    ref: "qou:QOU.Archimedean.dilogarithm_limit_error",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:q-pochhammer-dilogarithm-error", "def:q-pochhammer-partial-product", "thm:dilogarithm-archimedean-limit"],
  proofs: ["prf:dilogarithm-limit-error"],
  cites: ["zagier1986"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Bean qou-524t. Proved in Lean with the standard axioms: QOU.Archimedean.dilogarithm_limit_error collects log_partialProduct_bounds (part 1), log_qPochhammer_infinite_bounds (part 2) and log_qPochhammer_reflection_bounds (part 3). The remark that 1/12 is the best constant is proved in the narrative only.",
    },
  ],
  tags: ["q-pochhammer", "dilogarithm", "archimedean", "error-bound"],
});
