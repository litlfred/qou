import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:knot-operator-selection",
  label: "rem:knot-operator-selection-postulate",
  title: "Minimum-action selection (postulate)",
  uses: ["prop:knot-operator-selection", "rem:knot-operator-selection-multichannel"],
});
