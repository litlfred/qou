import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vacuum-bubble-order",
  of: "prop:vacuum-bubble-order",
  title: "Proof of vacuum bubbles do not touch the leading order of the Wilson-loop expectation",
  lean: { ref: "qou:QOU.StandardModel.ColourVacuumBubbleOrder.order_div" },
  uses: ["prop:vacuum-bubble-order"],
});
