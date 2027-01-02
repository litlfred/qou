import { prose } from "../../schema/builders";

/** Lean: `figureEight_regions` (all six regions) and `figureEight_diagramClass`. The table is checked by the figure script. */
export default prose({
  label: "prose:figure-eight-by-hand",
  title: "The figure-eight knot by hand",
  uses: ["thm:links-from-braid-words", "thm:region-equations-of-a-link-diagram"],
});
