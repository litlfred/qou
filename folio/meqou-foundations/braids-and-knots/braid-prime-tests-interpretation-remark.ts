import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:braid-prime-tests-are-frobenius-tests",
  label: "rem:braid-prime-tests-interpretation",
  title: "Braid prime tests add no primality criterion",
  uses: ["prop:braid-prime-tests-are-frobenius-tests"],
  cites: ["bailliewagstaff1980"],
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidPrimeRingFirst.stern_brocot_not_conj" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the Interpretation paragraph of prop:braid-prime-tests-are-frobenius-tests (owner standing rule 2026-12-11, rule 3). Not formalised: the splitting of f mod p for (17/p) = +1, membership in the Baillie-Wagstaff Lucas-type family (cited as bailliewagstaff1980, added 2026-12-11), and the torus-link criterion for two-bridge links b(N, q).",
    },
    { kind: "note", date: "2026-12-14", body: "The non-conjugacy step is computed but not formalised ring-first; bean qou-rpjz tracks it (moved from prose)." },
    { kind: "status", date: "2026-12-15", body: "Braid-matrix and non-conjugacy paragraphs formalised ring-first in QOU/BraidsAndKnots/BraidPrimeTestsRingFirst.lean (bean qou-rpjz): a hand-rolled 2x2 structure M2 over a commutative ring, no Matrix. Cayley-Hamilton (cayley_hamilton, sq_of_trace_det), trace a conjugacy invariant on units (trace_conj), the representation rho : B3 -> (M2 Z)^x via PresentedGroup.toGroup, the images of the Stern-Brocot braids (rho_braid37, rho_braid41, traces 40 and 36) and stern_brocot_not_conj. 0 sorry; axioms propext, Classical.choice, Quot.sound. The splitting of f mod p, the Baillie-Wagstaff membership and the torus-link criterion remain cited, not formalised." },
  ],
  tags: ["primality", "frobenius-test", "two-bridge-link"],
});
