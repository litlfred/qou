import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-hecke-eigenvalue",
  renamedFrom: ["conj:q-hecke-eigenvalue"],
  proofs: ["prf:q-hecke-eigenvalue"],
  lean: { ref: "qou:CategoryTheory.Eigenobject.eigenvalue_unique", validation: "leanok" },
  title: "An eigensheaf determines its eigenvalue",
  uses: ["def:q-hecke-eigensheaf"],
  cites: ["frenkel2007"],
  tags: ["geometric-langlands", "hecke-algebra", "eigensheaf"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Restated and proved (bean qou-skf0); Lean in `MathlibExt/CategoryTheory/EigenobjectSkyscraper.lean`. The earlier conjecture assumed that a fibre functor is rigid in the sense that specialisation and residues determine the eigenvalue, and concluded the same. That assumption fails on a curve of genus at least one without singular points. The true uniqueness starts from the eigensheaf." },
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
});
