import { simulator } from "../../schema/builders";

/**
 * Bring's {5,4} tessellation centred at a branch point p of z = x0/x1. The
 * branch points are where two colour coordinates meet (x2 = x3), the fixed
 * points of a colour transposition, which are edge midpoints of the map. The
 * discriminant Delta(z) and the characteristic-triangle values are exact
 * (BigInt rationals and Q(sqrt5)); sympy mirror
 * computations/figures/bring_branch_point/bring_branch_point.py. Bean
 * qou-96jx; owner card 2026-12-15 "Compute a true branch point".
 */
export default simulator({
  label: "sim:bring-branch-point",
  title: "Bring's tessellation at a branch point",
  html: "simulators/bring_branch_point.html",
  uses: ["rem:brings-smoothness", "meqou-foundations:def:brings-surface"],
  tags: ["brings-surface", "branch-point", "ramification", "hyperbolic-tiling", "simulation"],
  defaultView: {
    name: "default",
    title: "The {5,4} tiling centred at an edge midpoint, with the characteristic triangles",
    params: { tri: "1" },
  },
});
