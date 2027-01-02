import { simulator } from "../../schema/builders";

/**
 * The rules of the completed Gröbner–Shirshov system of the Hecke algebra as
 * local graph pieces (panel, hexagon, square, hexagon-plus-square strip, curl),
 * the flag graph of F_2^3 with its panel matrices checked exactly, and one word
 * of H_4 reduced step by step and read again as a walk on the permutahedron of
 * S_4. Exact BigInt polynomials in h, q0; sympy mirror
 * computations/figures/gs_graph_moves/gs_graph_moves.py. Bean qou-q3em.
 */
export default simulator({
  label: "sim:gs-graph-moves",
  title: "Gröbner–Shirshov steps as graph moves",
  html: "simulators/gs_graph_moves.html",
  uses: ["rem:glossary-groebner-shirshov-basis", "meqou-foundations:def:hecke-normal-form"],
  tags: ["groebner-shirshov", "hecke-algebra", "building", "permutahedron", "simulation"],
  defaultView: {
    name: "default",
    title: "The five rules as graph pieces, the flag graph of F_2^3, and s2 s2 s0 s1 s2 reduced in H_4",
    params: { word: "2 2 0 1 2" },
  },
});
