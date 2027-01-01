import { simulator } from "../../schema/builders";

/**
 * The three moments of the approach to the exceptional divisor: two vortex
 * cores approach p on a schematic base, the base pinches, and the cores
 * become the strands of sigma_0^n in B_2 whose closure wraps S_p = P^1.
 * n = 2 is the electron word (owner ruling 2026-12-13): the Hopf link. The
 * closure invariants are exact (BigInt Laurent polynomials); sympy mirror
 * computations/figures/knot_exceptional_divisor/knot_exceptional_divisor.py.
 * Bean qou-sptw.
 */
export default simulator({
  label: "sim:knot-exceptional-divisor",
  title: "A link around the exceptional divisor",
  html: "simulators/knot_exceptional_divisor.html",
  uses: ["sec:approach-to-exceptional-divisor", "meqou-foundations:def:exceptional-divisor"],
  tags: ["exceptional-divisor", "blow-up", "braid", "hopf-link", "electron", "schematic-base", "simulation"],
  defaultView: {
    name: "default",
    title: "The word $\\sigma_0^2$: its closure is the Hopf link",
    params: { n: "2" },
  },
});
