import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weyl-module-dimension",
  title: "Dimension of the irreducible $\\mathcal{U}_q(\\mathfrak{gl}_N)$-modules",
  uses: ["prop:quantum-schur-weyl-duality"],
  lean: { ref: "qou:QOU.SchurWeyl.QuantumGL.weyl_module_dimension", validation: "leanok" },
  proofs: ["prf:weyl-module-dimension"],
  tags: ["schur-weyl", "hecke-algebra", "quantum-group", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The hook-content formula was cited to Fulton 1997 in [prop:schur-weyl-eightfold](#prop:schur-weyl-eightfold); it is proved here instead. Lean (`BraidKnotOctonion/QuantumGLNotRootOfUnity.lean`, `BraidKnotOctonion/BoundedTableauCount.lean`) is over any field, for every $q \\neq 0$ that is not a root of unity, and is stated for the multiplicity spaces $M_\\lambda$ of the duality; `mult_highestWeight` identifies them with $V_\\lambda^{\\mathfrak{gl}_N}$ in characteristic $0$. Classical source: Macdonald, Symmetric Functions and Hall Polynomials, I.3, Example 4." },
  ],
});
