import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dirac-trace-identities",
  of: "prop:dirac-trace-identities",
  title: "Proof of from the Clifford relation and a cyclic trace alone, the two- and four-gamma trace formulas and the vanishing of anticommuting traces follow, and the Weyl matrices realise them",
  lean: { ref: "qou:QOU.QFTMath.Clifford.trace_eq_zero_of_anticomm" },
  uses: ["prop:dirac-trace-identities"],
});
