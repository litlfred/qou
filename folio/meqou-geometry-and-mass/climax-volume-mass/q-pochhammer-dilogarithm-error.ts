import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:q-pochhammer-dilogarithm-error",
  renamedFrom: ["thm:dilogarithm-limit-error"],
  title: "The dilogarithm limit with an explicit two-sided error",
  lean: {
    ref: "qou:QOU.Archimedean.dilogarithm_limit_error",
    validation: "leanok",
  },
  uses: ["thm:q-pochhammer-dilogarithm-limit"],
  proofs: ["prf:q-pochhammer-dilogarithm-error"],
  cites: ["zagier1986"],
  tags: ["q-pochhammer", "dilogarithm", "archimedean", "error-bound"],
});
