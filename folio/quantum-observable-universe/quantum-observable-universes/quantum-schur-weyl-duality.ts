import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-schur-weyl-duality",
  title: "Quantum Schur--Weyl duality between $\\mathcal{U}_q(\\mathfrak{gl}_N)$ and $H_n(q)$",
  cites: ["jimbo1986"],
  provedIn: { cite: "jimbo1986", locator: "main theorem: the Hecke action through the R-matrix and the U_q(gl_N) action on V^{⊗n} are each other's commutants" },
  tags: ["schur-weyl", "jimbo", "hecke-algebra", "quantum-group", "classical"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Added `provedIn` naming Jimbo 1986, the cited paper whose main theorem is the stated duality; the Lean in the caveat below covers transcendental and real non-root-of-unity $q$, not the whole statement." },
    { kind: "caveat", date: "2026-12-07", body: "Lean, both commutant statements, for $q$ transcendental over $\\mathbb{Q}$ in any field of characteristic $0$ (so $\\mathbb{C}$ with $q$ transcendental, and $\\mathbb{Q}(q)$): the Jimbo image of $H_n(q)$ is the commutant of the $\\mathcal{U}_q(\\mathfrak{gl}_N)$ operators (`QOU.SchurWeyl.QuantumGL.range_jimbo_eq_commutant_generic`), and the commutant of the Hecke action is the algebra those operators generate (`commutant_strandBraid_eq_adjoin_gens_generic`), in `BraidKnotOctonion/QuantumGLGenericField.lean`. Over an ordered field (so real $q$) both hold for every $q$ not a root of unity. The isotypic decomposition as stated is also proved (`BraidKnotOctonion/QuantumGLIsotypic.lean`): $V^{\otimes n} \cong \bigoplus_\lambda M_\lambda \otimes S_\lambda$, equivariant for $H_n(q)$ (`isotypicDecomp`, `jimbo_isotypicDecomp`); the $\mathcal{U}_q$ image is $\prod_\lambda \mathrm{End}(M_\lambda)$ in both regimes above, so each nonzero $M_\lambda$ is simple and distinct $\lambda$ give non-isomorphic ones (`uqImageEquivOrdered`, `uqImageEquivGeneric`); $\mathrm{tr}(K^{\otimes n}|M_\lambda) = s_\lambda(1, q^2, \dots, q^{2(N-1)})$ (`trace_kOp_mult`); over an ordered field $M_\lambda = 0$ exactly when $\lambda$ has more than $N$ rows (`mult_eq_bot_iff`). The abstract decomposition is stated over any commutative ring with the Wedderburn split as hypothesis (`MathlibExt/SplitIsotypic.lean`). Still pending: algebraic $q$ off the real line that is not a root of unity, and the plain dimension of $M_\lambda$. Bean qou-gl34." },
  ],
});
