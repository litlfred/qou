import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kaplan-manohar-ellipse-chain",
  of: "prop:kaplan-manohar-ellipse-chain",
  title: "Polynomial expansion and ordered-ring inequalities",
  uses: [
    "prop:kaplan-manohar-ellipse-chain"
  ],
  lean: {
    "ref": "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.kaplan_manohar_ellipse_statement",
    "validation": "leanok"
  },
});
