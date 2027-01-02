import { simulator } from "../../schema/builders";

/**
 * Jet tower R_N = Q[t]/(t^{N+1}) with truncations π_N, carrying exp_q
 * (prop:q-exponential-taylor) at an illustrative rational q (owner card
 * 2026-12-15: e_q at q = 3/2). Exact coefficients; sympy mirror
 * computations/figures/jet_tower/jet_tower.py checks the truncations and
 * D_q j^N = j^{N-1}. Bean qou-9gxz.
 */
export default simulator({
  label: "sim:jet-tower",
  title: "Jet tower of the $q$-exponential",
  html: "simulators/jet_tower.html",
  uses: ["meqou-geometry-and-mass:prop:q-exponential-taylor", "meqou-geometry-and-mass:thm:graded-observational-completeness-and-inner-outer-ca"],
  tags: ["jet-tower", "truncation", "q-exponential", "illustrative-q", "simulation"],
  defaultView: {
    name: "default",
    title: "Levels $N = 0, \\dots, 4$ at $q = 3/2$",
    params: { q: "3/2", top: 4, tmax: "2" },
  },
});
