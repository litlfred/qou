import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:knot-particle-correspondence",
  label: "rem:knot-particle-dictionary",
  title: "Knot–particle dictionary",
  tags: [
    "knot",
    "particle",
    "dictionary",
    "mass",
    "borromean",
    "fermion",
    "boson",
    "torus-knot",
    "jones-polynomial",
  ],
  foreshadows: ["prop:fermion-boson-knot-link"],
  uses: [
    "meqou-foundations:prop:quantum-schur-weyl-duality",
    "meqou-foundations:def:localized-knot",
    "meqou-geometry-and-mass:cor:descartes-braid-structure",
    "meqou-foundations:prop:knot-eigenbasis-complete",
    "def:antiparticle",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: \"amphichiral scalar knot of the Higgs field\"." },
  ],
});
