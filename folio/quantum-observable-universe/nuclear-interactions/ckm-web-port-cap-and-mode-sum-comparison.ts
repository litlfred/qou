import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ckm-web-port-cap-and-mode-sum-comparison",
  interprets: "prop:ckm-web-port-cap-and-mode-sum",
  title: "Mode-sum multiplier near the aether parameter",
  uses: ["prop:ckm-web-port-cap-and-mode-sum"],
  lean: { ref: "qou:QOU.Nuclear.CKMWebPortCapAndModeSum.modeSumMultiplierM1_proton_bracket", validation: "not_checked" },
});
