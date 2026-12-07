import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spectral-chart-correspondence",
  title: "Proof of the spectral chart correspondence",
  uses: [
    "prop:spectral-chart-correspondence",
    "prop:braiding-eigenvalue-extraction",
  ],
});
