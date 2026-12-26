import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-deligne-factor-intended",
  of: "prop:colour-deligne-factor-intended",
  title: "Proof of every braided crossing on two quark strands that commutes with the flavour and colour gauge generators is a product crossing",
  lean: { ref: "qou:QOU.StandardModel.RankTwoProductFormGlue.gauge_crossing_product_form" },
  uses: ["prop:colour-deligne-factor-intended"],
});
