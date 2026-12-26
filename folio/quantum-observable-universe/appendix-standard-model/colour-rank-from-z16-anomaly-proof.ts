import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-rank-from-z16-anomaly",
  of: "prop:colour-rank-from-z16-anomaly",
  title: "Proof that five is the least chiral strand count free of the Z/16 anomaly",
  uses: ["prop:colour-rank-from-z16-anomaly"],
  lean: { ref: "qou:QOU.StandardModel.ColourRankZ16Chirality.colour_rank_of_strands" },
});
