import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:gs-graph-moves",
  caption:
    "Gröbner–Shirshov steps as graph moves. Top: each rule of the completed system for the Hecke algebra as a local piece of the chamber graph, coloured by generator: the quadratic rule is a panel (one edge at $q = 1$, a clique $K_{q+1}$ in general), the braid rule a hexagon, far commutation a square, the Bokut–Shiao rule a hexagon followed by a square, and Markov stabilisation the removal of a curl. Middle left: the flag graph of $\\mathbb F_2^3$ (the Heawood graph, $21$ flags) with one point panel and one line panel highlighted; its panel matrices satisfy $A_i^2 = A_i + 2I$ and $A_0A_1A_0 = A_1A_0A_1$ exactly. Middle right and bottom: $s_2s_2s_0s_1s_2$ in $H_4$ reduced one rule at a time to $h\\,s_0s_1s_2s_1 + q_0\\,s_0s_1s_2$, and the same element as a walk of $\\delta_e$ on the permutahedron of $S_4$.",
  uses: ["rem:glossary-groebner-shirshov-basis", "meqou-foundations:def:hecke-normal-form"],
  tags: ["groebner-shirshov", "hecke-algebra", "building", "permutahedron"],
});
