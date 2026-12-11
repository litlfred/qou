import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-frobenius-traces",
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Fail-drain 2026-12-11: lean.ref is now `bring_frobenius_traces` (`lean/QOU/Transcendental/BringsSurface/BringFrobeniusTracesLocalZeta.lean`, one archimedean statement per module; the local zeta datum stays in `BringHasseLocalZeta.lean`), which bundles all three parts at the ten pairs: `ec50a1Trace_table` (point counts give $a_p$), `bring_hasse_table` ($a_p^2 < 4p$), `hasseLocalZeta_charPoly` (characteristic polynomial $(X^2 - a_pX + p)^4$), the non-real conjugate pair (from `hasseRoot_im`: the imaginary part is $\\sqrt{4p - a_p^2}/2 > 0$) and `hasseLocalZeta_norm` (modulus $p^{1/2}$). The isogeny $J(\\mathcal{B}) \\sim E^4$ and Weil rationality stay cited; they are what makes this local factor the one of Bring's curve." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration bring_hasse_table proves the strict Hasse inequality a_p² < 4p at the ten listed pairs (ec50a1Trace_table checks the pairs against the point counts); the root statement for (1 − a_pT + pT²)⁴ through J(B) ~ E⁴ is not formalised." },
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
