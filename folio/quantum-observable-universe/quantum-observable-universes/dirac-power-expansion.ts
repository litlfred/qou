import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dirac-power-expansion",
  title: "Powers of the Dirac operator",
  tags: ["dirac", "lagrangian", "curvature", "trace", "action"],
  lean: { ref: "qou:QOU.DiracPowerExpansion.trace_twoTerm_pow_four",
    validation: "not_checked",
  },
  uses: [
    "def:categorical-dirac-operator",
    "def:categorical-lagrangian",
    "def:categorical-action",
  ],
  proofs: ["prf:dirac-power-expansion"],
});
