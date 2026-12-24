import { proof } from "../../schema/builders";

export default proof({
  label: "prf:temperley-lieb-sum-open-xxz-chain",
  of: "prop:temperley-lieb-sum-open-xxz-chain",
  title: "Proof that the Temperley--Lieb sum is the open $\\mathrm{XXZ}$ chain",
  uses: [
    "prop:temperley-lieb-sum-open-xxz-chain",
    "prop:jimbo-braiding-commutes-with-coproducts",
  ],
  lean: { ref: "qou:QOU.Braiding.XXZChain.neg_two_sum_tlGen" },
});
