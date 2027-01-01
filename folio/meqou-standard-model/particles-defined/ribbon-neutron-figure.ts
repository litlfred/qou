import { generatedFigure } from "../../schema/figure-provenance";

/** The neutron, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-neutron",
  caption: "The neutron: one up quark and two down quarks on the Borromean braid $(\\sigma_0\\sigma_1^{-1})^3$. The braid is the proton's, and only the strands are different. Words are read from bottom to top.",
  uses: ["def:categorical-neutron"],
  tags: ["particle", "braid", "ribbon"],
});
