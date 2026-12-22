import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dirac-propagator",
  title: "The Dirac propagator from the square of the Dirac operator",
  tags: ["dirac", "propagator", "laplacian", "green-function", "ring-level"],
  cites: ["bjorkendrell1964", "connes1994"],
  lean: {
    ref: "qou:MathlibExt.DiracPropagator.oddPropagator_two_sided",
    validation: "not_checked",
  },
  uses: ["def:odd-dirac-operator", "thm:odd-dirac-square-laplacian"],
  proofs: ["prf:dirac-propagator"],
});
