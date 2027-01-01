import { simulator } from "../../schema/builders";

/**
 * Orbit of V = σ₀σ₁⁻¹ in H₃(q): the powers V^k in the basis 1, V, V², at
 * illustrative rational q, and θ(q). Exact BigInt rationals in the page; the
 * sympy mirror computations/figures/q_triangle_orbit/q_triangle_orbit.py
 * recomputes every value and checks V³ = 1 + h²V − h²V² in H₃(q). No measured
 * value enters. Bean qou-v3bp (epic qou-ftm4).
 */
export default simulator({
  label: "sim:q-triangle-orbit",
  title: "Orbit of $V = \\sigma_0\\sigma_1^{-1}$ in $H_3(q)$",
  html: "simulators/q_triangle_orbit.html",
  uses: ["prop:pion-half-figure-eight", "rem:figure-eight-reeb-theta-value"],
  tags: ["hecke-algebra", "braid-orbit", "small-multiples", "illustrative-q", "simulation"],
  defaultView: {
    name: "default",
    title: "Small multiples at $q = 1, 6/5, 4/3, 3/2$ and $\\theta(q)$",
    params: { qs: "1,6/5,4/3,3/2", steps: 6 },
  },
});
