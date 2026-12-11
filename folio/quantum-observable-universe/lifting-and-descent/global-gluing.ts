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
    { kind: "refined-framing", date: "2026-12-07", body: "Statement made conditional and narrowed to what is proved (owner: \"Fix all as proposed\", 2026-12-07): the twisted-deformation input and the smooth setting are hypotheses, uniqueness is up to twisted gauge equivalence, and the identification of $\\mathcal{A}_\\infty$ is conditional. The previous text read: \"The local deformations of the Frobenius–Hopf object $A$ induce a twisted associative deformation admitting a unique global gluing via Yekutieli's twisted quantization map: the direct limit algebra $\\mathcal{A}_\\infty$ is a well-defined global section of a sheaf of twisted deformation algebras on the underlying site $\\mathcal{S}$.\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration global_gluing is an instance that reads the ring structure on the global algebra from a field of the structure GlobalGluing; the existence and uniqueness of the global gluing of the twisted deformation and the sheaf-section property of $\\mathcal{A}_\\infty$ are not formalised." },
  ],
});
