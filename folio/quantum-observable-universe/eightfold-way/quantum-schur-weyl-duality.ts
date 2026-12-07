import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-schur-weyl-duality",
  title: "Quantum Schur--Weyl duality between $\\mathcal{U}_q(\\mathfrak{gl}_N)$ and $H_n(q)$",
  cites: ["jimbo1986"],
  tags: ["schur-weyl", "jimbo", "hecke-algebra", "quantum-group", "classical"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "Lean, both commutant statements, for $q$ transcendental over $\\mathbb{Q}$ in any field of characteristic $0$ (so $\\mathbb{C}$ with $q$ transcendental, and $\\mathbb{Q}(q)$): the Jimbo image of $H_n(q)$ is the commutant of the $\\mathcal{U}_q(\\mathfrak{gl}_N)$ operators (`QOU.SchurWeyl.QuantumGL.range_jimbo_eq_commutant_generic`), and the commutant of the Hecke action is the algebra those operators generate (`commutant_strandBraid_eq_adjoin_gens_generic`), in `BraidKnotOctonion/QuantumGLGenericField.lean`. Over an ordered field (so real $q$) both hold for every $q$ not a root of unity. Still pending: algebraic $q$ off the real line that is not a root of unity, and the isotypic decomposition as stated. Bean qou-gl34." },
  ],
});
