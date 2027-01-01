import { proof } from "../../schema/builders";

export default proof({
  label: "prf:exchange-and-skin-lower-mirror-splitting",
  of: "prop:exchange-and-skin-lower-mirror-splitting",
  title: "Proof: Exchange and the neutron skin both lower a mirror splitting",
  uses: ["prop:exchange-and-skin-lower-mirror-splitting", "def:surface-skin-exchange-quartet-terms"],
  lean: { ref: "qou:QOU.Nuclear.MirrorSplittingExchangeSkin.exchange_and_skin_lower_mirror_splitting" },
});
