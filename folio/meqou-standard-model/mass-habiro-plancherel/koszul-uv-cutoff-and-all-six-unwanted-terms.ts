import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:koszul-uv-cutoff-and-all-six-unwanted-terms",
  title:
    "Alternating binomial and Cauchy $q$-product moment vanishing, syzygy multiplicity balance, and non-vanishing physical degree-of-freedom supertrace counts",
  lean: {
    ref: "qou:QOU.Algebra.KoszulUVCutoffAndAllSixUnwantedTermsBridge.koszul_uv_cutoff_and_all_six_unwanted_terms_package",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/koszul_uv_cutoff_and_all6_unwanted_terms_probe.py",
    witness: [
      "computations/standard_model/koszul-uv-cutoff-and-all6-unwanted-terms.witness.json",
    ],
  },
  uses: [
    "meqou-foundations:prop:graded-trace-additive-cutoff",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "osterwalder1973",
    "osterwalder1975",
    "weibel1994",
    "polishchuk-positselski2005",
  ],
  proofs: ["prf:koszul-uv-cutoff-and-all-six-unwanted-terms"],
  tags: [
    "koszul-resolution",
    "supertrace",
    "uv-cutoff",
    "q-binomial",
    "reflection-positivity",
    "gs-filtration",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strict linearly ordered commutative ring `R` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global instances, standard axioms `[propext, Classical.choice, Quot.sound]`) in `QOU/Algebra/KoszulUVCutoffAndAllSixUnwantedTermsBridge.lean` (`koszul_uv_cutoff_and_all_six_unwanted_terms_package`, with constructive rational model `smAllSixUnwantedTerms_vol3_rat_model`). Dual 120-dps numerical audit and honest finite-residual / Veltman obstruction comparison live in Volume IV (`rem:koszul-uv-cutoff-and-all-six-unwanted-terms-comparison`).",
    },
  ],
});
