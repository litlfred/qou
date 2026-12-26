import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rank-two-no-colour-junction",
  of: "prop:rank-two-no-colour-junction",
  title: "Proof of an odd tensor power of the rank-two fibre has no K-invariant vector, so three weak strands carry no colour junction",
  lean: { ref: "qou:QOU.StandardModel.RankTwoColourJunction.weight_ne_zero_of_odd" },
  uses: ["prop:rank-two-no-colour-junction"],
});
