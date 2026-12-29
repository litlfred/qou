import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dashen-chiral-mass-extraction",
  of: "lem:dashen-chiral-mass-extraction",
  title: "Substitution and cancellation of the electromagnetic shift",
  uses: [
    "lem:dashen-chiral-mass-extraction"
  ],
  lean: {
    "ref": "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.weinberg_dashen_chiral_quark_extraction",
    "validation": "leanok"
  },
});
