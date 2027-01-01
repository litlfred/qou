import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:sdp-regime-switch",
  label: "rem:sdp-regime-switch-interpretation",
  title: "SDP regime switches: observed sign-flips and physical interpretation",
  uses: [
    "rem:sdp-regime-switch",
    "meqou-geometry-and-mass:prop:q-heat-kernel-peter-weyl",
    "meqou-standard-model:prop:partition-shadow-prices",
    "meqou-foundations:def:q-heat-equation",
  ],
  tags: [
    "sdp",
    "regime-switch",
    "shell-closure",
    "isotope-scan",
    "interpretation",
  ],
});
