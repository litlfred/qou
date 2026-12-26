import { proof } from "../../schema/builders";

export default proof({
  label: "prf:charm-strange-share-generation-label",
  of: "prop:charm-strange-share-generation-label",
  title: "Proof of charm and strange carry the same generation label, so any label rule gives the anti-D meson the kaon's value, and a factorised weight is generation-blind",
  lean: { ref: "qou:QOU.StandardModel.CharmStrangeLabelCollapse.up_down_cross_ratio_generation_blind" },
  uses: ["prop:charm-strange-share-generation-label"],
});
