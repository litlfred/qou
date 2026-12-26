import { proof } from "../../schema/builders";

export default proof({
  label: "prf:framed-braid-twist-hypercharge",
  of: "prop:framed-braid-twist-hypercharge",
  title: "Proof that the twist-normalised anomaly solution gives the Gell-Mann-Nishijima relation",
  uses: ["prop:framed-braid-twist-hypercharge"],
  lean: { ref: "qou:QOU.StandardModel.FramedBraidRibbonTwistHypercharge.geng_marshak_uniqueness_domain" },
});
