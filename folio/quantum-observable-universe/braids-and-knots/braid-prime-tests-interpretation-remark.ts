import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:braid-prime-tests-are-frobenius-tests",
  label: "rem:braid-prime-tests-interpretation",
  title: "Braid prime tests add no primality criterion",
  uses: ["prop:braid-prime-tests-are-frobenius-tests"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the Interpretation paragraph of prop:braid-prime-tests-are-frobenius-tests (owner standing rule 2026-12-11, rule 3). Not formalised: the splitting of f mod p for (17/p) = +1, membership in the Baillie-Wagstaff Lucas-type family (no bib entry yet), and the torus-link criterion for two-bridge links b(N, q).",
    },
  ],
  tags: ["primality", "frobenius-test", "two-bridge-link"],
});
