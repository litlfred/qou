import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weinberg-rg-and-strange-meson-channel-comparison",
  title:
    "Zero-fit one-loop electroweak renormalization-group trajectories, gauge-boson mass thresholds, and strange-meson proper-time endpoint comparison",
  interprets: "thm:weinberg-rg-and-strange-meson-channel",
  uses: [
    "thm:weinberg-rg-and-strange-meson-channel",
    "meqou-standard-model:def:three-calibration-discipline",
    "meqou-empirics:prop:em-coupling-fixed-point",
    "meqou-standard-model:ident:electroweak-higgs-torus-link-triplet",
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
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "85-dps proton-pinned comparison remark for `thm:weinberg-rg-and-strange-meson-channel`, backed by `QOU/Transcendental/StandardModel/WeinbergAngleRgRunningReal.lean` (`debt: 0`) and `computations/probes/weinberg-rg-running-and-kaon-pion-channel.witness.json` (bean `qou-ac0w`). Zero fitted parameters (`selected = none` across all four domain-intrinsic RG log-periods; `StrangePseudoscalarFusionChannelClass` honestly `[Conditional]`).",
    },
  ],
});
