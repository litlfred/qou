import { remark } from "../../schema/builders";

export default remark({
  label: "rem:torus-genus-index-reading",
  title: "The indices 9 and 3 as 2-strand torus-knot labels of a genus: a reading",
  lean: { ref: "qou:QOU.EightfoldWay.TorusGenusIndexReading.genusIndex_reading" },
  uses: ["prop:parabolic-pair-family", "prop:torus-knot-genus-four-unique", "rem:em-coupling-chern-simons"],
  cites: ["rolfsen"],
  tags: ["standard-model", "alpha-em", "meson", "torus-knots", "reading", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 4). Covers TorusGenusIndexReading. The rule N = 2g+1 is a post hoc reading, found with both targets known. The choice of T(2,9) over T(3,5) and the meson genus 1 are not derived. The genus-4 classification torusGenus_four_iff restates prop:torus-knot-genus-four-unique and is cited, not re-stated as new. Sorry-free; ℕ arithmetic and CommRing R with q a unit." },
  ],
});
