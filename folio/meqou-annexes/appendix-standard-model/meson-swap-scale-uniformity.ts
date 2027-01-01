import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-swap-scale-uniformity",
  title: "The meson pair exchange is an odd swap, and the torus scale is 1/p only when [2]_q = 2",
  lean: { ref: "qou:QOU.EightfoldWay.MesonSwapAndScaleUniformity.uniform_scale_eq_inv_p_iff" },
  uses: ["meqou-geometry-and-mass:prop:s5-swap-sign-and-torus-scale-rigidity", "prop:meson-quotient-genus-reading"],
  tags: ["standard-model", "meson", "brings-surface", "reading", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 4). Covers MesonSwapAndScaleUniformity. No instance of MesonSwapIsTransposition or MesonEmScaleReading is built. The identification of strand relabellings with Bring's symmetries and 'a meson is one pair' are hypotheses. The preference for the substrate-q scale is a structural argument, not a theorem. p and 2 are assumed units; IsDomain for the q = 1 step. Sorry-free; CommRing R with q a unit." },
  ],
});
