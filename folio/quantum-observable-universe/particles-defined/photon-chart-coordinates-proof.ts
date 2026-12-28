import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-chart-coordinates",
  title: "Proof: the colour weights are coordinates",
  of: "prop:photon-chart-coordinates",
  uses: ["prop:photon-chart-coordinates"],
});
