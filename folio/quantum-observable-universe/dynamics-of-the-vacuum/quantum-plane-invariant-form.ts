import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-plane-invariant-form",
  title: "The invariant bilinear forms on the plane of $\\mathcal{U}_q(\\mathfrak{sl}_2)$",
  lean: { ref: "qou:QOU.UqSl2.plane_invariant_forms", validation: "leanok" },
  uses: ["def:quantum-plane-covariant-action", "def:wess-zumino-derivatives"],
  proofs: ["prf:quantum-plane-invariant-form"],
  tags: ["quantum-plane", "invariant-form", "quantum-group", "ring-first"],
});
