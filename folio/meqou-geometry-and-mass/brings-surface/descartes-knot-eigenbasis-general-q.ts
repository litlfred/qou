import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:descartes-knot-eigenbasis-general-q",
  title: "Knot eigenbasis completeness at a general parameter, over a commutative ring",
  lean: { ref: "qou:QOU.SchurWeyl.TwoRow.knot_eigenbasis_general", validation: "leanok" },
  cites: ["jimbo1986"],
  uses: ["cor:descartes-knot-eigenbasis", "meqou-foundations:prop:knot-eigenbasis-complete", "meqou-foundations:thm:jones-markov-trace"],
  proofs: ["prf:descartes-knot-eigenbasis-general-q"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-evtw. lean.ref now names one theorem that states every item, in lean/BraidKnotOctonion/TensorTowerGeneral.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-23", body: "Restated and proved over a commutative ring with $q$ and $q^{2k} - 1$ units for $1 \\le k \\le n + 1$ (owner rule 2026-12-23: a proof over a field is redone over a commutative ring): `QOU.SchurWeyl.TwoRow.knot_eigenbasis_general` and, for item 5, `directLimit_eq_sum_proj` (`BraidKnotOctonion/TensorTowerGeneral.lean`); the Markov property of the quantum trace is `qtr_markov` (`TensorTowerTrace.lean`). Contains the characteristic $0$ version below and settles the highest weight in characteristic $p$, which was left open there." },
    { kind: "status", date: "2026-12-22", body: "Was `conj:descartes-knot-eigenbasis-general-q`, over any field. Now proved over any field of characteristic $0$, for every $q \\neq 0$ that is not a root of unity: `QOU.SchurWeyl.QuantumGL.knot_eigenbasis_general` (`BraidKnotOctonion/TensorTowerDetection.lean`), sorry-free. The restriction to characteristic $0$ is needed: detection at the identity braid fails in characteristic $2$ for $\\lambda = (2,1)$. In characteristic $p$ the decomposition, the vanishing, simplicity over both images, the trace formula and spanning are proved in the same file and in `QuantumSl2NotRootOfUnity.lean`; the highest weight is not. Bean qou-qy9v." },
    { kind: "status", date: "2026-12-18", body: "Split from cor:descartes-knot-eigenbasis (owner standing rule 2026-12-11, rule 4: keep the proved part, move the rest into a conjecture with a bean), after independent review R9: the corollary's Lean proves the real case $q > 0$, $q \\neq 1$ only, with $V_\\lambda$ simple over the $U_q(\\mathfrak{gl}_2)$ image." },
  ],
  tags: ["archimedean-universe", "knot-invariant", "hecke-algebra", "schur-weyl"],
});
