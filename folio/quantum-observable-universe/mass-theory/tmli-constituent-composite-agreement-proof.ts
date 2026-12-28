import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tmli-constituent-composite-agreement",
  title: "Proof that constituent and composite traces agree",
  uses: ["lem:tmli-constituent-composite-agreement"],
  lean: { ref: "qou:QOU.BraidKnot.MonotoneMarkov.monotone_markov_every_item" },
});
