import { proof } from "../../schema/builders";

export default proof({
  of: "prop:dirac-propagator",
  label: "prf:dirac-propagator",
  lean: {
    ref: "qou:MathlibExt.DiracPropagator.oddPropagator_two_sided",
    validation: "not_checked",
  },
  uses: ["prop:dirac-propagator", "def:odd-dirac-operator", "thm:odd-dirac-square-laplacian"],
});
