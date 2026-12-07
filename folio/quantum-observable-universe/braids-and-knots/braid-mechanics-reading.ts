import { remark } from "../../schema/builders";

export default remark({
  label: "rem:braid-mechanics-reading",
  title: "Springs, damping, resonance and friction in the braid operations",
  interprets: "prop:braid-stiffness-damping",
  uses: [
    "prop:braid-stiffness-damping",
    "prop:colour-ladder-massive-kenyon-chain",
    "rem:tl-is-the-xxz-chain",
    "rem:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb-benchmark",
  ],
  cites: ["koekoek-lesky-swarttouw2010", "koelink-swarttouw-1994", "koelink1994"],
  tags: ["spring", "stiffness", "damping", "resonance", "dissipation", "q-hermite", "q-jacobi", "q-bessel", "classical-formula"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body:
        "Owner 2026-12-03, verbatim: \"where q₀² is a spring constant in all but name.---> these should be remarked especially if we can derive classical formulas. when we can in a chapter that shold be highluighted in chapter intro (general rule)\" and \"(key results in chapter are ihghlted in intro)\". This remark carries the classical readings; the chapter intro lists the derived classical formulas. Readings B (oscillator energy as the XXZ gap) and C (equipartition) are scope-(a) observations, not derivations.",
    },
  ],
});
