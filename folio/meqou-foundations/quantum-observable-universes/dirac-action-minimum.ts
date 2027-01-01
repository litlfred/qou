import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dirac-action-minimum",
  title: "When a stationary Dirac operator has least action",
  lean: {
    ref: "qou:QOU.LeastAction.DiracActionMinimum.dirac_action_minimum",
    validation: "not_checked",
  },
  uses: [
    "prop:qou-canonical-action",
    "def:categorical-dirac-operator",
    "prop:variational-equations",
  ],
  proofs: ["prf:dirac-action-minimum"],
  tags: ["variational", "least-action", "dirac", "trace"],
});
