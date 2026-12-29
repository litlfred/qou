import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skew-cayley-ckm-cleared-unitarity",
  of: "prop:skew-cayley-ckm-cleared-unitarity",
  title: "Polynomial expansion and determinant multiplicativity",
  uses: [
    "prop:skew-cayley-ckm-cleared-unitarity"
  ],
  lean: {
    "ref": "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.skewCayley_ckm_cleared_statement",
    "validation": "leanok"
  },
});
