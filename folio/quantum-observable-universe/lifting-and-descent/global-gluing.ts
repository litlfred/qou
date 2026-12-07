import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:global-gluing",
  lean: { ref: "qou:QOU.Torsion.global_gluing",
    validation: "not_checked",
  },
  title: "Global gluing via twisted quantization",
  tags: ["yekutieli", "twisted-quantization", "global-gluing"],
  uses: [
    "def:quantum-planck-constant",
    "def:quantum-characteristic-classes",
    "def:direct-limit-algebra",
  ],
  proofs: ["prf:global-gluing"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration global_gluing is an instance that reads the ring structure on the global algebra from a field of the structure GlobalGluing; the existence and uniqueness of the global gluing of the twisted deformation and the sheaf-section property of $\\mathcal{A}_\\infty$ are not formalised." },
  ],
});
