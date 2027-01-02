import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:q-pochhammer-dilogarithm-limit",
  renamedFrom: ["thm:dilogarithm-archimedean-limit", "conj:dilogarithm-archimedean-limit"],
  title:
    "The rescaled logarithm of the $q$-Pochhammer partial product tends to $\\mathrm{Li}_2$",
  lean: {
    ref: "qou:QOU.Archimedean.dilogarithm_limit",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:q-pochhammer-dilogarithm-limit"],
  cites: ["faddeev1994", "kashaev1997", "zagier1986"],
  tags: [
    "tier:keystone",
    "q-pochhammer",
    "dilogarithm",
    "bloch-wigner",
    "archimedean",
    "saddle-point",
  ],
});
