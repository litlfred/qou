import { proof } from "../../schema/builders";

export default proof({
  of: "prop:dirac-propagator",
  label: "prf:dirac-propagator",
  lean: {
    ref: "qou:MathlibExt.DiracPropagator.dirac_propagator",
    validation: "not_checked",
  },
  uses: ["prop:dirac-propagator", "def:odd-dirac-operator", "thm:odd-dirac-square-laplacian"],
});
