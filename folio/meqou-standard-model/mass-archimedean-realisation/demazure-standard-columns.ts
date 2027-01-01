import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:demazure-standard-columns",
  title: "Demazure characters as sums over standard column sequences",
  uses: ["meqou-foundations:prop:demazure-fiber-principal-specialisation"],
  cites: ["lakshmibai-seshadri1991", "littelmann1995", "bjorner-brenti2005"],
  lean: { ref: "qou:QOU.MassArchimedean.DemazureStandardColumns.demazure_standard_columns" },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "New proposition. It proves what rem:demazure-fiber-share cited (kashiwara1991, lecouvey2007): every Demazure character of GL_n is the generating function of a subset B_w of the tableaux, increasing in w. The sets are those of standard monomial theory (Lakshmibai-Musili-Seshadri). The proof is elementary: a product formula for Demazure operators (`Demazure.demPerm_colMon_mul`) and the rank form of the Bruhat order. Not proved here: that D_w is the character of the Demazure module." },
  ],
  tags: ["demazure", "bruhat-order", "standard-monomial"],
});
