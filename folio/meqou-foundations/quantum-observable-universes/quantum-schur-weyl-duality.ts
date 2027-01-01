import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-schur-weyl-duality",
  title: "Quantum Schur--Weyl duality between $\\mathcal{U}_q(\\mathfrak{gl}_N)$ and $H_n(q)$",
  lean: { ref: "qou:QOU.SchurWeyl.QuantumGL.quantum_schur_weyl_duality", validation: "leanok" },
  cites: ["jimbo1986"],
  proofs: ["prf:quantum-schur-weyl-duality"],
  tags: ["schur-weyl", "jimbo", "hecke-algebra", "quantum-group", "classical"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "DRAFT for the owner's card: items 1 and 3 are new, item 2 is the old statement. Lean for item 1: `isHom_iff_mem_crossings`, `exists_basis_bc`, `bijective_baseChange`, `rho_eq_zero_iff`, `rho_injective`; for item 3: `nonempty_basis_hookAlg`, `bijective_extend`, `qtr_mem`, `g_mem_hookAlg_iff` (all `CompactQuantumMetrics`, namespace `QOU.AlgebraicSubstrate.OqMat`). The Lean crossing `g` is $-\\sigma^{-1}$, so its hook $g + q^{-1}$ is $q - \\sigma$, the $e$ of the text. `lean.ref` still names item 2 only. Before landing: one Lean theorem that states every item, including two links that no Lean theorem states yet, the count $\\sum_\\lambda (\\dim S^\\lambda)^2$ of the pairs of lattice words, and the antisymmetriser as the sum $\\sum_w (-q)^{-\\ell(w)} T_w$." },
    { kind: "status", date: "2026-12-23", body: "The plain dimension of $M_\\lambda$ is now in Lean too: [prop:weyl-module-dimension](#prop:weyl-module-dimension)." },
    { kind: "status", date: "2026-12-22", body: "Proved here, where it was cited to Jimbo 1986 before. Lean over any field, for every $q \\neq 0$ that is not a root of unity (`QOU.SchurWeyl.QuantumGL.quantum_schur_weyl_duality`, in `BraidKnotOctonion/QuantumGLNotRootOfUnity.lean`): the images of $\\mathcal{U}_q(\\mathfrak{gl}_N)$ and $H_n(q)$ on $V^{\\otimes n}$ are each other's commutants; $V^{\\otimes n} \\cong \\bigoplus_\\lambda M_\\lambda \\otimes S_\\lambda$, equivariant for both; $M_\\lambda = 0$ exactly when $\\lambda$ has more than $N$ rows; the nonzero $M_\\lambda$ are simple and pairwise non-isomorphic; and $\\mathrm{tr}(K^{\\otimes n}|M_\\lambda) = s_\\lambda(1, q^2, \\dots, q^{2(N-1)})$. In characteristic $0$, `mult_highestWeight` (`BraidKnotOctonion/QuantumGLHighestWeight.lean`): $M_\\lambda$ has one highest-weight vector up to scalars, of weight $\\lambda$, so it is the $V_\\lambda^{\\mathfrak{gl}_N}$ of the statement. Earlier Lean needed an ordered field, or $q$ transcendental over $\\mathbb{Q}$. Not in Lean: the plain dimension of $M_\\lambda$, which the statement does not claim." },
  ],
});
