import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:aether-parameter",
  label: "rem:entropic-gravity",
  title: "Entropic forces and the aether deformation parameter",
  uses: ["meqou-foundations:rem:gr-aether-geometry"],
  tags: ["gravity", "entropic", "observation"],
  cites: [
    "carney2025",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-7 integration of PR #21959 (QOU.Gravity.HawkingEvaporationPBHWindowAndS2PrecessionBridge; " +
        "witness hawking-evaporation-pbh-window-and-s2-precession.witness.json): Hawking cubic " +
        "evaporation threshold M_* = 5.101e14 g, SU(7)_dark +37.15% terminal-burst boost below " +
        "1.68e12 g, open 10^17-10^22 g asteroid-mass PBH DM window, and universal Schwarzschild " +
        "pericenter precession matching Mercury, Double Pulsar, and GRAVITY 2020 S2 (12.16 arcmin/orb, " +
        "+0.53 sigma); F26 (G_N) remains explicitly open.",
    },
  ],
});
