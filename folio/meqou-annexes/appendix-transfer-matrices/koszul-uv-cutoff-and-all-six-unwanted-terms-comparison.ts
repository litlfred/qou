import { remark } from "../../schema/builders";

export default remark({
  label: "rem:koszul-uv-cutoff-and-all-six-unwanted-terms-comparison",
  title:
    "85-dps audit of alternating binomial / $q$-product residuals, physical supertrace non-cancellation, and open $a_0, a_2$ status",
  interprets:
    "meqou-standard-model:thm:koszul-uv-cutoff-and-all-six-unwanted-terms",
  uses: [
    "meqou-standard-model:thm:koszul-uv-cutoff-and-all-six-unwanted-terms",
    "rem:witness-computation-method",
  ],
  cites: [
    "osterwalder1973",
    "osterwalder1975",
    "weibel1994",
    "polishchuk-positselski2005",
    "codata2022",
  ],
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/koszul_uv_cutoff_and_all6_unwanted_terms_probe.py",
    witness: [
      "computations/standard_model/koszul-uv-cutoff-and-all6-unwanted-terms.witness.json",
    ],
  },
  tags: [
    "koszul-resolution",
    "supertrace",
    "uv-cutoff",
    "witness",
    "comparison",
    "appendix",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/standard_model/koszul-uv-cutoff-and-all6-unwanted-terms.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, dual 120-dps python-flint arb + mpmath -> 85-dps output, max rel diff `3.06e-130`).",
    },
  ],
});
