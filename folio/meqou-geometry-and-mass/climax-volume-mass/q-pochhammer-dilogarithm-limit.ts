import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:q-pochhammer-dilogarithm-limit",
  title: "Uniform convergence of the rescaled $q$-Pochhammer logarithm to $\\mathrm{Li}_2$ across the branch point",
  lean: {
    ref: "qou:QOU.Archimedean.dilogarithm_limit",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:q-pochhammer-dilogarithm-limit"],
  cites: ["faddeev1994", "kashaev1997", "zagier1986"],
  tags: ["q-pochhammer", "dilogarithm", "archimedean", "saddle-point"],
});
