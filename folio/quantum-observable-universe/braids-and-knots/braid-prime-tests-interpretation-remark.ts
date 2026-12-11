import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:braid-prime-tests-are-frobenius-tests",
  label: "rem:braid-prime-tests-interpretation",
  title: "Braid prime tests add no primality criterion",
  uses: [
    "prop:braid-prime-tests-are-frobenius-tests",
    "prop:braid-prime-matrix-specialisation-and-b3-nonconjugacy",
  ],
  cites: ["bailliewagstaff1980"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the Interpretation paragraph of prop:braid-prime-tests-are-frobenius-tests (owner standing rule 2026-12-11, rule 3). Not formalised: the splitting of f mod p for (17/p) = +1, membership in the Baillie-Wagstaff Lucas-type family (cited as bailliewagstaff1980, added 2026-12-11), and the torus-link criterion for two-bridge links b(N, q).",
    },
    {
      kind: "note",
      date: "2026-12-11",
      body: "The Cayley-Hamilton specialisation to integer 2x2 matrices and the B3 non-conjugacy of the two Stern-Brocot braids are now proved ring-first in prop:braid-prime-matrix-specialisation-and-b3-nonconjugacy (bean qou-rpjz); this remark points there.",
    },
  ],
  tags: ["primality", "frobenius-test", "two-bridge-link"],
});
