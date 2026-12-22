import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:descartes-knot-eigenbasis-general-q",
  title: "Knot eigenbasis completeness at a general non-root-of-unity parameter",
  tracking: ["qou-qy9v"],
  cites: ["jimbo1986"],
  uses: ["cor:descartes-knot-eigenbasis"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Most of both parts is now in Lean over any field, for every $q \\neq 0$ that is not a root of unity. Part (1): the decomposition, the vanishing, simplicity and non-isomorphism (`QOU.SchurWeyl.QuantumGL.quantum_schur_weyl_duality`, at $d = 2$). Part (2): the images of $U_q(\\mathfrak{gl}_2)$ and $U_q(\\mathfrak{sl}_2)$ coincide (`adjoin_sl2GensEnd_eq_uqImage`), and the $V_\\lambda$ are simple and pairwise non-isomorphic over $U_q(\\mathfrak{sl}_2)$ (`quantum_schur_weyl_duality_sl2`). In characteristic $0$ the highest weight $\\lambda_1 - \\lambda_2$ of part (2) is proved as well (`mult_spin`). Not yet in Lean: the detection and spanning clauses of part (1) for a general field, and that highest weight in characteristic $p$. The block stays a conjecture until they are. Tracking bean qou-qy9v." },
    { kind: "status", date: "2026-12-18", body: "Split from cor:descartes-knot-eigenbasis (owner standing rule 2026-12-11, rule 4: keep the proved part, move the rest into a conjecture with a bean), after independent review R9: the corollary's Lean proves the real case $q > 0$, $q \\neq 1$ only, with $V_\\lambda$ simple over the $U_q(\\mathfrak{gl}_2)$ image. Part (1) is Jimbo's theorem \\cite{jimbo1986} in the literature; it stays a conjecture here until formalised. In the Lean library the decomposition and the graded character (`QuantumGL.isotypicDecomp`, `QuantumGL.trace_kOp_mult`) already hold over any field with $q$ not a root of unity, while the vanishing (`QuantumGL.mult_eq_bot_iff`) and the double centraliser (`uqImage_eq_centralizer_ordered`) need an ordered field, or characteristic $0$ with $q$ transcendental (`uqImage_eq_centralizer_generic`). Part (2) needs the $U_q(\\mathfrak{gl}_2)$ and $U_q(\\mathfrak{sl}_2)$ images on $V^{\\otimes n}$ to coincide, which is not formalised. Tracking bean qou-qy9v." },
  ],
  tags: ["archimedean-universe", "knot-invariant", "hecke-algebra", "schur-weyl"],
});
