import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-laplacian-diagonal-by-degree",
  title: "The $q$-Laplacian on the quantum plane is diagonal by degree",
  lean: { ref: "qou:QOU.QuantumGroup.QuantumPlaneCovariant.q_laplacian_diagonal_by_degree",
    validation: "leanok",
  },
  uses: [
    "def:covariant-q-laplacian",
    "prop:quantum-plane-module-algebra",
    "def:quantum-plane-covariant-action",
  ],
  proofs: ["prf:q-laplacian-diagonal-by-degree"],
  tags: ["laplacian", "quantum-plane", "spectrum", "ring-first"],
  cites: ["kassel1995"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean: `BraidKnotOctonion/QuantumPlaneCovariantEnd.lean` (`casimir_monomial`, `monomial_span`, `casimir_on_degree`, `iSup_Q`) and, on the irreducibles, `BraidKnotOctonion/QuantumSl2CovariantLaplacianEnd.lean` (`casimir_irrep`), no sorry. The monomials are shown to span; that they form a basis is the PBW theorem (sibling thread on the quantum-plane PBW basis). Owner card 2026-12-18." },
  ],
});
