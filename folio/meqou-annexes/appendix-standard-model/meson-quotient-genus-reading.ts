import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-quotient-genus-reading",
  title: "The meson as a Bring quotient: genus 1 and the 1/p torus scale (a reading)",
  lean: { ref: "qou:QOU.EightfoldWay.MesonQuotientGenusReading.mesonIndex_three_iff_transposition" },
  uses: ["meqou-geometry-and-mass:prop:bring-quotient-involution-genus", "rem:torus-genus-index-reading", "prop:parabolic-pair-family", "meqou-geometry-and-mass:prop:bring-quotient-genus"],
  cites: ["braden-disney-hogg-2022"],
  tags: ["standard-model", "meson", "brings-surface", "reading", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 4). Covers MesonQuotientGenusReading. Named hypothesis classes MesonSwapIsTransposition and MesonEmScaleReading have no instance. The genus of the quotients is proved in prop:bring-quotient-genus (bean qou-qinv, 2026-12-27). The Betti-route measure 1/(p·b₁) is a named choice. p and 2 are assumed units. Sorry-free; CommRing R with q a unit, no ℝ and no π." },
  ],
});
