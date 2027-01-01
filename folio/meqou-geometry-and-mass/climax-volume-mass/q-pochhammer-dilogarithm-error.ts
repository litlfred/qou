import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:q-pochhammer-dilogarithm-error",
  title: "Two-sided finite-$q$ error bounds for the $q$-Pochhammer dilogarithm limit and Euler reflection",
  lean: {
    ref: "qou:QOU.Archimedean.dilogarithm_limit_error",
    validation: "leanok",
  },
  uses: ["thm:q-pochhammer-dilogarithm-limit"],
  proofs: ["prf:q-pochhammer-dilogarithm-error"],
  cites: ["zagier1986"],
  tags: ["q-pochhammer", "dilogarithm", "archimedean", "error-bound"],
});
