import { generatedFigure } from "../../schema/figure-provenance";

/** The turn of a pair, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-time-of-a-pair",
  caption: "The Time axiom $T_{X \\otimes Y} = M_{X,Y} \\circ (T_X \\otimes T_Y)$. One turn of the pair is one turn of each strand, drawn as a full twist of its ribbon, followed by the double crossing $M_{X,Y}$, drawn as two tetrahedra. Each crossing is one tetrahedron, and its two ribbons are the middle thirds of its faces. The picture is read from bottom to top.",
  uses: ["def:quantum-universe"],
  tags: ["braid", "ribbon"],
});
