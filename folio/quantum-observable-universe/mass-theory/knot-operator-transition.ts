import { proposition } from "../../schema/builders";
export default proposition({
  label: "prop:knot-operator-transition",
  title: "Nucleon-addition operators: unknot at $A{=}3$, Hopf link at $A{=}4$",
  lean: { ref: "qou:QOU.BraidsAndKnots.knot_operator_transition", validation: "not_checked" },
  uses: ["def:per-nucleon-channel-decomposition", "rem:knot-particle-dictionary", "def:atomic-braid", "def:hecke-normal-form"],
  proofs: ["prf:knot-operator-transition"],
  tags: ["knot-operator", "hopf-link", "unknot", "nucleon-addition", "topology-transition", "dominant-normal-form"],
});
