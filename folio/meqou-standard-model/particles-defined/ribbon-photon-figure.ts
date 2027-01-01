import { generatedFigure } from "../../schema/figure-provenance";

/** The photon, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-photon",
  caption: "The photon, drawn as its standard representative $\\mathbf 1 + \\varphi_0\\sigma_0 + \\varphi_1\\sigma_1 + \\varphi_{01}\\,\\sigma_0\\sigma_1^{-1}$. The four terms have zero, one, one and two tetrahedra, one for each crossing, and the ribbons are the middle thirds of their faces. The last term has one crossing of each sign. The photon is the class of this element under conjugation by braids. The three strands are any three strands, and their colours only tell them apart. Words are read from bottom to top.",
  uses: ["def:photon"],
  tags: ["particle", "braid", "ribbon"],
});
