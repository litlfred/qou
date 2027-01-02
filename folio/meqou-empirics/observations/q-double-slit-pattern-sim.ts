import { simulator } from "../../schema/builders";

/**
 * The massive-particle double-slit intensity of rem:double-slit-massive-pattern
 * with the spin-core terms set to zero: the classical pattern stretched by q.
 * Exact marker positions in the page; sympy mirror
 * computations/figures/q_double_slit_pattern/q_double_slit_pattern.py checks
 * I_q(x) = I_1(x/q) symbolically. No measured value enters (unlike
 * simulators/q_double_slit.html). Bean qou-ds3f.
 */
export default simulator({
  label: "sim:q-double-slit-pattern",
  title: "$q$-deformed double-slit pattern (massive particle)",
  html: "simulators/q_double_slit_pattern.html",
  uses: ["rem:double-slit-massive-pattern"],
  tags: ["double-slit", "interference", "small-multiples", "illustrative-q", "simulation"],
  defaultView: {
    name: "default",
    title: "$q = 1, 6/5, 3/2$ with $d/a = 3$",
    params: { qs: "1,6/5,3/2", ratio: "3", xmax: "5" },
  },
});
