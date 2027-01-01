import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-pochhammer-todd-expansion",
  title: "The Todd expansion of the logarithm of the infinite q-Pochhammer product",
  lean: { ref: "qou:QOU.QBeta.ToddDilogExpansion.hbarLogPoch_eq_todd_expansion" },
  proofs: ["prf:q-pochhammer-todd-expansion"],
  uses: ["meqou-geometry-and-mass:prop:q-pochhammer-todd-series", "thm:divided-power-generating-functions"],
  cites: ["zagier-dilogarithm"],
  tags: ["dilogarithm", "bernoulli-numbers", "todd-series"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, Todd cluster). Lean, sorry-free: `ToddDilogExpansion.hbarLogPoch_eq_todd_expansion` (double series), `coeff_hbarLogPochCoeff` (coefficients), `hbarLogPochCoeff_spec` (equation) and `hbarLogPochCoeff_unique` (uniqueness). The link with log (x;q)_∞ is a remark and is not in Lean; the docstrings had the opposite sign, corrected on 2026-12-26. The same file has a form without denominators over a commutative ring with divided powers, `toddPochClearedDoubleDP_eq_expansion`." },
  ],
});
