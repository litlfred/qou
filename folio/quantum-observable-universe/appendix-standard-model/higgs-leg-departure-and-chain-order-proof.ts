import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-leg-departure-and-chain-order",
  of: "prop:higgs-leg-departure-and-chain-order",
  title: "Proof of each Higgs leg departs from the identity at first order in h with coefficient four times the crossing, so a chain of d legs starts at order h to the d with leading coefficient four to the d",
  lean: { ref: "qou:QOU.StandardModel.Sm36HiggsChainOrder.chain_order" },
  uses: ["prop:higgs-leg-departure-and-chain-order"],
});
