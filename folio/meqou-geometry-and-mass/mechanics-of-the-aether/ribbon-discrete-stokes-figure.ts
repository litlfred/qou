import { generatedFigure } from "../../schema/figure-provenance";

/** Stokes: the difference crosses the pairing as its transpose, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-discrete-stokes",
  caption: "The Stokes identity used in the proposition, $\\langle d\\,x, y\\rangle = \\langle x, d^{\\mathsf T} y\\rangle$ for $x \\in C^k$ and $y \\in C^{k+1}$. The difference $d$ slides along the cap and becomes its transpose on the other leg.",
  uses: ["prop:discrete-energy-circulation"],
  tags: ["stokes", "ribbon"],
});
