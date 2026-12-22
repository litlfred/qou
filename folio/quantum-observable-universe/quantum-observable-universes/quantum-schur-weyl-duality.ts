import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-schur-weyl-duality",
  title: "Quantum Schur--Weyl duality between $\\mathcal{U}_q(\\mathfrak{gl}_N)$ and $H_n(q)$",
  lean: { ref: "qou:QOU.SchurWeyl.QuantumGL.quantum_schur_weyl_duality", validation: "not_checked" },
  cites: ["jimbo1986"],
  provedIn: { cite: "jimbo1986", locator: "main theorem: the Hecke action through the R-matrix and the U_q(gl_N) action on V^{⊗n} are each other's commutants" },
  tags: ["schur-weyl", "jimbo", "hecke-algebra", "quantum-group", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean over any field, for every $q \\neq 0$ that is not a root of unity (`QOU.SchurWeyl.QuantumGL.quantum_schur_weyl_duality`, in `BraidKnotOctonion/QuantumGLNotRootOfUnity.lean`): the images of $\\mathcal{U}_q(\\mathfrak{gl}_N)$ and $H_n(q)$ on $V^{\\otimes n}$ are each other's commutants; $V^{\\otimes n} \\cong \\bigoplus_\\lambda M_\\lambda \\otimes S_\\lambda$, equivariant for both; $M_\\lambda = 0$ exactly when $\\lambda$ has more than $N$ rows; the nonzero $M_\\lambda$ are simple and pairwise non-isomorphic; and $\\mathrm{tr}(K^{\\otimes n}|M_\\lambda) = s_\\lambda(1, q^2, \\dots, q^{2(N-1)})$. Earlier Lean needed an ordered field, or $q$ transcendental over $\\mathbb{Q}$." },
    { kind: "caveat", date: "2026-12-22", body: "Not in Lean: that the highest weight of $M_\\lambda$ is $\\lambda$, i.e. that $M_\\lambda$ is the module $V_\\lambda^{\\mathfrak{gl}_N}$ of the statement (only its graded trace is proved), and the plain dimension of $M_\\lambda$. `provedIn` (Jimbo 1986) covers these. Bean qou-gl34." },
  ],
});
