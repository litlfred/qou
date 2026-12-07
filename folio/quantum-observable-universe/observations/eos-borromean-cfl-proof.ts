import { proof } from "../../schema/builders";

export default proof({
  label: "prf:eos-borromean-cfl",
  title: "Proof of Equation of state: Borromean hadronic matter vs CFL quark matter",
  uses: ["prop:eos-borromean-cfl"],
  lean: { ref: "qou:QOU.Observations.EosBorromeanCfl.eos_borromean_cfl" },
});
