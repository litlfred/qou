import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-bundle-label-trading-one-factor",
  renamedFrom: ["prop:label-trading-one-factor"],
  title: "A label-trading braid crossing forces a common eigenvalue pair across both split-bundle blocks",
  lean: {
    ref: "qou:QOU.StandardModel.LabelTradingOneSkein.label_trading_one_factor",
    validation: "not_checked",
  },
  uses: ["prop:split-bundle-five-unique"],
  proofs: ["prf:split-bundle-label-trading-one-factor"],
  cites: ["majid-markl1996-glueing"],
  tags: ["braid-group", "split-bundle", "label-trading", "ring-first"],
});
