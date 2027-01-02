import { generatedFigure } from "../../schema/figure-provenance";

/** The electron, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-electron",
  caption: "The electron $e^- = \\sigma_0\\sigma_1\\sigma_0$: three positive crossings. Closing the strands gives the positive Hopf link, with two components and linking number $+1$. The three strands carry $V$, and the two light lines along each count its degree. Words are read from bottom to top.",
  uses: ["def:electron-knot"],
  tags: ["particle", "braid", "ribbon"],
});
