import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:bring-round-one-corner",
  caption:
    "Round a pentagon of the first kind the five faces $a$ to $e$ at a corner of the icosahedron are met twice, and round one of the second kind once. Near a centre of the first kind the map looks like $z \\mapsto z^2$. The odd permutations of the five coordinates $x_1, \\dots, x_5$, which satisfy $\\sum x_i = \\sum x_i^2 = \\sum x_i^3 = 0$ on Bring's surface, exchange the two kinds.",
  uses: ["fig:bring-plane-to-sphere"],
  tags: ["brings-surface", "regular-map", "icosahedral", "ramification"],
});
