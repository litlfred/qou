import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coleman-glashow-second-order-discriminators",
  of: "prop:coleman-glashow-second-order-discriminators",
  title: "Proof of the second-order Coleman–Glashow discriminators",
  uses: ["prop:coleman-glashow-second-order-discriminators"],
  lean: { ref: "qou:QOU.EightfoldWay.GammaGammaQuarkHookAndColemanGlashow.coleman_glashow_two_body_blind_and_borromean_vandermonde" },
});
