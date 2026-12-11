import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weinberg-rg-and-strange-meson-channel-comparison",
  title:
    "Zero-fit one-loop electroweak renormalization-group trajectories, gauge-boson mass thresholds, and strange-meson proper-time endpoint comparison",
  interprets: "thm:weinberg-rg-and-strange-meson-channel",
  uses: [
    "thm:weinberg-rg-and-strange-meson-channel",
    "def:three-calibration-discipline",
    "prop:em-coupling-fixed-point",
    "conj:electroweak-higgs-torus-link-triplet",
  ],
  cites: [
    "georgi-quinn-weinberg1974",
    "edge1978",
    "codata2022",
    "pdg2024",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/weinberg_rg_running_and_kaon_pion_channel_probe.py",
    witness: [
      "computations/probes/weinberg-rg-running-and-kaon-pion-channel.witness.json",
    ],
    status: "verified",
  },
  tags: [
    "appendix",
    "standard-model",
    "weinberg-angle",
    "renormalization-group",
    "electroweak",
    "kaon-pion-ratio",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "85-dps proton-pinned comparison remark for `thm:weinberg-rg-and-strange-meson-channel`, backed by `QOU/Transcendental/StandardModel/WeinbergAngleRgRunningReal.lean` (`debt: 0`) and `computations/probes/weinberg-rg-running-and-kaon-pion-channel.witness.json` (bean `qou-ac0w`). Zero fitted parameters (`selected = none` across all four domain-intrinsic RG log-periods; `StrangePseudoscalarFusionChannelClass` honestly `[Conditional]`).",
    },
  ],
});
