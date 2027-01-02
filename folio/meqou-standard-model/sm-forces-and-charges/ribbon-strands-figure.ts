import { generatedFigure } from "../../schema/figure-provenance";

/** The strands V, W and L, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-strands",
  caption: "The three strands of the Standard Model and how they end: the line $L$ against its dual $L^*$, two strands $V$ in $\\Lambda^2 V$, and three strands $W$ in $\\Lambda^3 W$. Here $V$ is blue, $W$ is red and $L$ is purple, and the dual $L^*$ is pale. The light lines along a strand count its degree: two for $V$, three for $W$ and one for $L$.",
  uses: ["def:standard-model"],
  tags: ["particle", "braid", "ribbon"],
});
