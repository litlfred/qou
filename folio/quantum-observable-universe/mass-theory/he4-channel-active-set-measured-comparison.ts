import { remark } from "../../schema/builders";

export default remark({
  label: "rem:he4-channel-active-set-measured-comparison",
  title:
    "Measured comparison: the $^4\\mathrm{He}$ channel LP at the measured channel residuals",
  interprets: "rem:he4-channel-active-set",
  uses: ["rem:he4-channel-active-set"],
  computation: {
    engine: "scipy",
    script: "computations/probes/he4_sdp_compositional_probe.py",
    witness: "computations/he4-sdp-compositional-probe.witness.json",
    status: "verified",
    requires: ["numpy", "scipy"],
  },
  tags: [
    "he4",
    "operator-selection-lp",
    "active-set",
    "measured-comparison",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Takes the measured residuals, the target value, the LP solution table and the probe witness from rem:he4-channel-active-set, which is now symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). Measured values are labelled inputs; no Lean. The empirical anchors come from computations/magic-shell-empirical-instantiation.witness.json." },
  ],
});
