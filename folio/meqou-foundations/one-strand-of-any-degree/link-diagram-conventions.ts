import { remark } from "../../schema/builders";

/**
 * Lean: figureEight_gluing, ones_two, ones_form, ones_three, fiveTwo_gluing (MathlibExt/TileIntegral/Knots.lean).
 */
export default remark({
  label: "rem:link-diagram-conventions",
  title: "One knot, several labellings",
  interprets: "thm:links-from-braid-words",
  uses: [
    "thm:links-from-braid-words",
    "prop:pre-archimedean-five-two-bloch-class",
    "meqou-geometry-and-mass:prop:gluing-matrices-of-punctured-torus-bundles",
    "meqou-geometry-and-mass:def:algebraic-quantum-volume",
  ],
  tags: ["conventions", "nahm-equation", "figure-eight", "five-two"],
});
