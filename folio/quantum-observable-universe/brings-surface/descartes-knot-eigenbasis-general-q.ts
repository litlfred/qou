import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:descartes-knot-eigenbasis-general-q",
  title: "Knot eigenbasis completeness at a general non-root-of-unity parameter",
  tracking: ["qou-qy9v"],
  cites: ["jimbo1986"],
  uses: ["cor:descartes-knot-eigenbasis"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Split from cor:descartes-knot-eigenbasis (owner standing rule 2026-12-11, rule 4: keep the proved part, move the rest into a conjecture with a bean), after independent review R9: the corollary's Lean proves the real case $q > 0$, $q \\neq 1$ only, with $V_\\lambda$ simple over the $U_q(\\mathfrak{gl}_2)$ image. Part (1) is Jimbo's theorem \\cite{jimbo1986} in the literature; it stays a conjecture here until formalised. In the Lean library the decomposition and the graded character (`QuantumGL.isotypicDecomp`, `QuantumGL.trace_kOp_mult`) already hold over any field with $q$ not a root of unity, while the vanishing (`QuantumGL.mult_eq_bot_iff`) and the double centraliser (`uqImage_eq_centralizer_ordered`) need an ordered field, or characteristic $0$ with $q$ transcendental (`uqImage_eq_centralizer_generic`). Part (2) needs the $U_q(\\mathfrak{gl}_2)$ and $U_q(\\mathfrak{sl}_2)$ images on $V^{\\otimes n}$ to coincide, which is not formalised. Tracking bean qou-qy9v." },
  ],
  tags: ["archimedean-universe", "knot-invariant", "hecke-algebra", "schur-weyl"],
});
