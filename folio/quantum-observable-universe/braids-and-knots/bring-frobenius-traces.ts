import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-frobenius-traces",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration bring_hasse_table proves the strict Hasse inequality a_p² < 4p at the ten listed pairs (ec50a1Trace_table checks the pairs against the point counts); the root statement for (1 − a_pT + pT²)⁴ through J(B) ~ E⁴ is not formalised." },
  ],
  title: "Frobenius traces of Cremona $50\\mathrm{a}1$ and strict Hasse inequality for $7 \\le p \\le 41$",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.bring_hasse_table",
    validation: "leanok",
  },
  uses: [
    "speculative-open-problems:def:local-q-zeta-function",
    "speculative-open-problems:thm:hasse-weil-bound",
  ],
  tags: ["frobenius", "hasse-weil", "elliptic-curve", "brings-surface"],
});
