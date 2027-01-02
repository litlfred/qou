import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bruhat-order-by-ranks",
  of: "prop:bruhat-order-by-ranks",
  title: "Proof: The Bruhat order on permutations: subwords, reflections and ranks",
  uses: ["prop:bruhat-order-by-ranks"],
  lean: { ref: "qou:QOU.Machinery.BruhatRank.bruhatLe_of_rk_le" },
});
