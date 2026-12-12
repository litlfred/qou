import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-frobenius-traces",
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "lean.ref is `bring_frobenius_traces` (sibling `.lean`), which bundles the three parts: the point counts give the listed a_p (ec50a1Trace_table), a_p² < 4p (bring_hasse_table), and the eight roots of (X² − a_pX + p)⁴ pair as α ↦ p/α and have modulus p^{1/2} (hasseLocalZeta_charPoly, IsWeilZeta, hasseLocalZeta_norm). The isogeny J(B) ~ E⁴ is cited, as the statement says. Replaces the 2026-11-29 caveat." },
  ],
  title: "Frobenius traces of Cremona $50\\mathrm{a}1$ and strict Hasse inequality for $7 \\le p \\le 41$",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.bring_frobenius_traces",
    validation: "leanok",
  },
  uses: [
    "speculative-open-problems:def:local-q-zeta-function",
    "speculative-open-problems:thm:hasse-weil-bound",
  ],
  tags: ["frobenius", "hasse-weil", "elliptic-curve", "brings-surface"],
});
