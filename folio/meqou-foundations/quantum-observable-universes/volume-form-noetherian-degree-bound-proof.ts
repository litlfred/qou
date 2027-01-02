import { proof } from "../../schema/builders";

export default proof({
  label: "prf:volume-form-noetherian-degree-bound",
  renamedFrom: ["prf:volume-form-degree-bound"],
  of: "prop:volume-form-noetherian-degree-bound",
  title: "Proof that the first derivatives of a volume form bound its degree",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.DegreeThreeReason.derivatives_bound_degree",
    validation: "leanok",
  },
  uses: ["prop:volume-form-noetherian-degree-bound"],
  cites: ["berger-marconnet2006", "stephenson-zhang1997"],
});
