import { generatedFigure } from "../../schema/figure-provenance";

/** The neutrino, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-neutrino",
  caption: "The neutrino: one strand with one full twist. It closes to the unknot with framing $+1$. Right: the closure of $\\sigma_0 \\in B_2$ is the same framed unknot, with a crossing in place of the twist.",
  uses: ["def:neutrino-knot"],
  tags: ["particle", "braid", "ribbon"],
});
