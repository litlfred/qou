import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higher-dilogarithm-terms-fail-five-term",
  title: "No non-zero higher term of the quantum dilogarithm satisfies the five-term relation",
  lean: { ref: "qou:QOU.MassTheory.FiveTermPoleExclusion.polynomial_eq_zero_of_fiveTerm" },
  proofs: ["prf:higher-dilogarithm-terms-fail-five-term"],
  uses: ["thm:rogers-abel-five-term", "lem:rogers-dilogarithm-reflection", "prop:q-pochhammer-todd-series"],
  cites: ["suslin1991"],
  tags: ["dilogarithm", "five-term-relation", "quantum-dilogarithm", "bloch-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 7). Lean (QOU/MassTheory/FiveTermPoleExclusion.lean): polynomial_eq_zero_of_fiveTerm is (a) for a commutative ring with a subring S of regular elements, an invertible element e of the ring that lies in S, and a subring C of constants such that no non-zero constant is a multiple of e in S. The page is the case of k(x), with S the functions without a pole at x = 1 and C = k. shape_inverses has the arguments and order_coeff_eq_zero_of_fiveTerm is (b), with the five orders as hypotheses. The expansion is in the Lean of prop:q-pochhammer-todd-series. The remarks on triangulations and on the Rogers dilogarithm are not in this file." },
  ],
});
