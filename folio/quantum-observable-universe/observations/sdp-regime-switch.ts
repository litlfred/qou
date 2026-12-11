import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sdp-regime-switch",
  renamedFrom: ["prop:sdp-regime-switch"],
  title:
    "Discrete regime switches in SDP cross-channel couplings across isotopes",
  lean: { ref: "qou:QOU.Observations.SDPRegimeSwitch",
    validation: "not_checked",
  },
  uses: [
    "rem:unified-iterative-correction",
    "prop:q-heat-kernel-peter-weyl",
    "prop:wigner-2-coefficient",
  ],
  tags: [
    "sdp",
    "regime-switch",
    "cross-channel",
    "shell-closure",
    "isotope-scan",
  ],
});
