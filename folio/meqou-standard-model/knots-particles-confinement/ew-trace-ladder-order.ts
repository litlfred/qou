import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ew-trace-ladder-order",
  title: "The electroweak trace ladder is mirror-even and strictly increasing",
  lean: { ref: "qou:QOU.StandardModel.EWCarrierLadder.ladder_bundle", validation: "not_checked" },
  uses: ["def:higgs-boson", "prop:higgs-chiral-difference"],
  tags: ["categorical-higgs", "electroweak", "mass-ordering", "mirror"],
});
