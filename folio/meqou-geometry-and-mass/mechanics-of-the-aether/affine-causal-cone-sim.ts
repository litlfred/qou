import { simulator } from "../../schema/builders";

/**
 * Causal cone of the f_q iteration: fibres reached after t ticks, |x| ≤ c_q t,
 * c_q = q⁻¹/ħ_q = 1/(q − 1) (def:information-speed-of-light), at illustrative
 * q, with the q-direction of the 2026-11-28 ruling (heat death q → 1⁺, Big Bang
 * q → ∞). Exact rationals; sympy mirror
 * computations/figures/affine_causal_cone/affine_causal_cone.py. Bean qou-tuig.
 */
export default simulator({
  label: "sim:affine-causal-cone",
  title: "Causal cone of the $f_q$ iteration",
  html: "simulators/affine_causal_cone.html",
  uses: ["meqou-foundations:def:information-speed-of-light", "meqou-foundations:ex:q-connection"],
  tags: ["light-cone", "speed-of-light", "small-multiples", "illustrative-q", "simulation"],
  defaultView: {
    name: "default",
    title: "$q = 3/2, 2, 3$ ($c_q = 2, 1, 1/2$)",
    params: { qs: "3/2,2,3", fibres: 8, ticks: 6 },
  },
});
