import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wedderburn-weight-canonical",
  title: "Proof of the canonical Wedderburn-block weight and its BW and LP scalings",
  uses: [
    "prop:wedderburn-weight-canonical",
    "prop:wedderburn-as-noncomm-fourier",
    "prop:plancherel-weight-boundedness",
    "rem:markov-z-reconciliation",
  ],
  cites: ["wenzl1988"],
});
