import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:aether-consistency-window",
  label: "rem:aether-consistency-window-interpretation",
  renamedFrom: ["rem:substrate-consistency-window-interpretation"],
  title: "Falsifiability of the aether consistency window",
  tags: [
    "substrate-parameter",
    "falsifiability",
    "consistency",
    "interpretation",
  ],
  uses: ["rem:aether-consistency-window"],
});
