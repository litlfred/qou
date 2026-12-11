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
  cites: ["yekutieli2008", "yekutieli2015-twisted-dq"],
  provedIn: { cite: "yekutieli2015-twisted-dq", locator: "Thm 7.2 and Cor 7.5, with Ex. 2.5 (differentiable manifolds)" },
  tracking: ["qou-dm62"],
  proofs: ["prf:global-gluing"],
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 2, 3; owner 2026-12-11 \"external citation counts as a proof.... but then needs bean to formalize in lean\"). Items 1 and 2 are now cited as proved in yekutieli2015-twisted-dq (Thm 7.2 and Cor 7.5, with Ex. 2.5 for differentiable manifolds); bean qou-dm62 formalises them in Lean. The parameter algebra and the structure sheaf are stated (rule 2). The quantization clause of item 2 moves to rem:global-gluing-twisted-quantization (rule 3), because Yekutieli proves the twisted quantization bijection for algebraic varieties, not smooth manifolds. The Lean QOU.Torsion.global_gluing does not formalise the statement (see the caveat). The previous text of item 2 read: \"this gluing is unique up to twisted gauge equivalence: via Yekutieli's twisted quantization map it is determined, up to gauge equivalence, by its twisted Poisson datum;\"" },
    { kind: "refined-framing", date: "2026-12-07", body: "Statement made conditional and narrowed to what is proved (owner: \"Fix all as proposed\", 2026-12-07): the twisted-deformation input and the smooth setting are hypotheses, uniqueness is up to twisted gauge equivalence, and the identification of $\\mathcal{A}_\\infty$ is conditional. The previous text read: \"The local deformations of the Frobenius–Hopf object $A$ induce a twisted associative deformation admitting a unique global gluing via Yekutieli's twisted quantization map: the direct limit algebra $\\mathcal{A}_\\infty$ is a well-defined global section of a sheaf of twisted deformation algebras on the underlying site $\\mathcal{S}$.\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration global_gluing is an instance that reads the ring structure on the global algebra from a field of the structure GlobalGluing; the existence and uniqueness of the global gluing of the twisted deformation and the sheaf-section property of $\\mathcal{A}_\\infty$ are not formalised." },
  ],
});
