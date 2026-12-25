import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Restated as a conjecture per q-geometric-langlands.ts:19 ('Nothing in this chapter is a proved Langlands result') and result-completeness.md after independent review (agent:research-64af9829): QOU.QGeometricLanglands.q_hecke_eigenvalue projects FibreFunctorRigidity.eigenvalue_unique (which equates QLocalSystem records carrying unconstrained fibreAt : M -> Type v from sp and holonomyResidue alone), and Aut^tensor(tau)-equivariantisation is unformalised.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration q_hecke_eigenvalue proves that two eigensheaves with the same specialisation and holonomy residues have equal eigenvalues, by projecting the field eigenvalue_unique of the hypothesis class FibreFunctorRigidity; the reconstruction of $\\mathcal{L}_q$ from the Hecke eigenvalue data by $\\mathrm{Aut}^\\otimes(\\tau)$-equivariantisation is not formalised." },
    {
      kind: "note",
      date: "2026-08-09",
      body:
        "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). " +
        "The $\\mathbb{R}$ is inherited, not local: this statement's uniqueness " +
        "hypothesis compares `QLocalSystem.holonomyResidue : M → ℝ`, and the Hecke " +
        "eigenvalue pair it identifies is `symmetric_eigenvalue := fun p => sp.field p` / " +
        "`antisymmetric_eigenvalue := fun p => -(sp.field p)⁻¹`.",
    },
  ],
  label: "conj:q-hecke-eigenvalue",
  proofs: ["prf:q-hecke-eigenvalue-sketch"],
  renamedFrom: ["prop:q-hecke-eigenvalue"],
  lean: { ref: "qou:QOU.QGeometricLanglands.q_hecke_eigenvalue", validation: "not_checked" },
  title: "$q$-Hecke eigenvalues from the fibre functor",
  uses: [
    "def:q-hecke-eigensheaf",
    "quantum-observable-universe:rem:fibre-functor-rigidity",
  ],
  cites: ["frenkel2007"],
  tags: ["geometric-langlands", "hecke-algebra", "fiber-functor"],
});
