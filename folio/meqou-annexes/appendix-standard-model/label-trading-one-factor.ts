import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:label-trading-one-factor",
  title: "A crossing that trades labels leaves one factor for both kinds of strand",
  lean: { ref: "qou:QOU.StandardModel.LabelTradingOneSkein.label_trading_one_factor", validation: "not_checked" },
  uses: ["meqou-foundations:prop:split-bundle-label-trading-one-factor", "prop:strand-order-coupling-ratio"],
  cites: ["majid-markl1996-glueing"],
  tags: ["electroweak", "weinberg-angle", "braid-group"],
});
