import { proof } from "../../schema/builders";

export default proof({
  label: "prf:surreal-power-series",
  title: "Proof: every real power series has a value at an infinitesimal",
  uses: ["prop:surreal-power-series"],
  lean: { ref: "qou:QOU.AppendixSurreals.surreal_power_series" },
});
