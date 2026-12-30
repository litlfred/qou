import { remark } from "../../schema/builders";

export default remark({
  label: "rem:torus-genus-index-reading",
  title: "The indices 9 and 3 as 2-strand torus-knot labels of a genus: a reading",
  lean: { ref: "qou:QOU.EightfoldWay.TorusGenusIndexKnots.torus_genus_index_every_item" },
  uses: ["prop:parabolic-pair-family", "meqou-standard-model:prop:torus-knot-genus-four-unique", "meqou-foundations:prop:positive-braid-genus", "meqou-empirics:rem:em-coupling-chern-simons"],
  tags: ["standard-model", "alpha-em", "meson", "torus-knots", "reading", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxu. Lean: QOU/EightfoldWay/TorusGenusIndexKnots.lean states items 1 to 5 for the closures of the torus braids in three-space with their Seifert genus. New in item 4: when the 2-strand knot is the only torus knot of its genus." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-29.) The genus formula is proved for the knots themselves, as closed braids in space with their Seifert surfaces: `QOU.MathlibExt.PL.GeomBraid.genus_of_positive_braids_and_torus_links`. `TorusGenusIndexReading` still takes the formula as its definition of genus." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 4). Covers TorusGenusIndexReading. The rule N = 2g+1 is a post hoc reading, found with both targets known. The choice of T(2,9) over T(3,5) and the meson genus 1 are not derived. The genus-4 classification torusGenus_four_iff restates prop:torus-knot-genus-four-unique and is cited, not re-stated as new. Sorry-free; ℕ arithmetic and CommRing R with q a unit." },
  ],
});
