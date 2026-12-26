import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Quatrisson structures on flag manifolds",
  label: "chap:fl-flag-manifolds",
  sections: [
    section({
      title: "The Bruhat quatrisson structure",
      label: "sec:fl-bruhat-quatrisson-flag",
      blocks: ["fl-flag-lambda", "fl-bruhat-quatrisson-flag", "fl-bruhat-quatrisson-flag-proof"],
    }),
    section({
      title: "Multiplicative actions",
      label: "sec:fl-multiplicative",
      blocks: ["fl-multiplicative-action", "fl-kappa-multiplicative", "fl-kappa-multiplicative-proof", "fl-action-multiplicative", "fl-action-multiplicative-proof", "fl-embeddings", "fl-embeddings-respect", "fl-embeddings-respect-proof"],
    }),
    section({
      title: "Tetraplectic leaves and Bruhat cells",
      label: "sec:fl-leaves-and-cells",
      blocks: ["fl-leaves-in-cells", "fl-leaves-in-cells-proof", "fl-leaves-as-orbits", "fl-leaves-are-cells", "fl-leaves-are-cells-proof", "fl-leaves-are-cells-corrected", "fl-leaves-are-cells-corrected-proof", "fl-leaves-are-cells-corrected-scope"],
    }),
  ],
});
