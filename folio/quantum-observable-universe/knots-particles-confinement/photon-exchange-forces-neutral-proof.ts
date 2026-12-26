import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-exchange-forces-neutral",
  of: "prop:photon-exchange-forces-neutral",
  title: "Proof that photon exchange forces neutrality",
  lean: { ref: "qou:QOU.TwoPhotonExchange.concrete_neutral_photons_factor_borromean" },
  uses: ["prop:photon-exchange-forces-neutral"],
});
