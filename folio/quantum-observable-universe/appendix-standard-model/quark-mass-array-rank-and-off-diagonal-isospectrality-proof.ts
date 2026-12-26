import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quark-mass-array-rank-and-off-diagonal-isospectrality",
  of: "prop:quark-mass-array-rank-and-off-diagonal-isospectrality",
  title: "Proof of a two-term quark mass operator separates charm from strange only if both factors are independent, and a weight-changing mass gives equal up and down spectra",
  lean: { ref: "qou:QOU.StandardModel.QuarkMassOperatorRank.offDiagonal_isospectral" },
  uses: ["prop:quark-mass-array-rank-and-off-diagonal-isospectrality"],
});
