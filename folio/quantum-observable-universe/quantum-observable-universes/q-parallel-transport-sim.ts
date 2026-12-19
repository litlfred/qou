import { simulator } from "../../schema/builders";

/**
 * Parallel transport round the triangle of V (a construction): the turning angle
 * θ(q) of V = σ₀σ₁⁻¹ read as the exterior angle of a regular geodesic triangle
 * in the hyperbolic plane; a frame carried round it returns turned by the area
 * 3θ − 2π (Gauss–Bonnet). Exact rationals in the page; sympy mirror
 * computations/figures/q_parallel_transport/q_parallel_transport.py. Bean
 * qou-hmv1; owner card 2026-12-15 "Hyperbolic triangle of V orbit".
 */
export default simulator({
  label: "sim:q-parallel-transport",
  title: "Parallel transport round the triangle of $V$",
  html: "simulators/q_parallel_transport.html",
  uses: ["prop:pion-half-figure-eight", "ex:q-connection"],
  tags: ["parallel-transport", "holonomy", "gauss-bonnet", "construction", "illustrative-q", "simulation"],
  defaultView: {
    name: "default",
    title: "Holonomy at $q = 1, 6/5, 4/3, 3/2$",
    params: { qs: "1,6/5,4/3,3/2" },
  },
});
