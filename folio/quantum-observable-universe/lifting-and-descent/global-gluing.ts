import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:global-gluing",
  tracking: ["qou-dm62"],
  cites: ["yekutieli2015-twisted-dq"],
  provedIn: {
    cite: "yekutieli2015-twisted-dq",
    locator:
      "Thm. 7.2 (total trivialization of a twisted deformation when the relevant cohomology vanishes) and Cor. 7.5, with Ex. 2.5 (on a differentiable manifold every open set is O-acyclic), giving items 1 and 2 in the smooth setting; item 3 is immediate from its hypothesis",
  },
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
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in yekutieli2015-twisted-dq (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `QOU.Torsion.global_gluing` reads the ring structure of the global algebra from a field of `GlobalGluing`; it is a wrapper and does not prove the gluing. Formalising the cited theorem in Lean is bean qou-dm62." },
    { kind: "refined-framing", date: "2026-12-07", body: "Statement made conditional and narrowed to what is proved (owner: \"Fix all as proposed\", 2026-12-07): the twisted-deformation input and the smooth setting are hypotheses, uniqueness is up to twisted gauge equivalence, and the identification of $\\mathcal{A}_\\infty$ is conditional. The previous text read: \"The local deformations of the Frobenius–Hopf object $A$ induce a twisted associative deformation admitting a unique global gluing via Yekutieli's twisted quantization map: the direct limit algebra $\\mathcal{A}_\\infty$ is a well-defined global section of a sheaf of twisted deformation algebras on the underlying site $\\mathcal{S}$.\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration global_gluing is an instance that reads the ring structure on the global algebra from a field of the structure GlobalGluing; the existence and uniqueness of the global gluing of the twisted deformation and the sheaf-section property of $\\mathcal{A}_\\infty$ are not formalised." },
  ],
});
