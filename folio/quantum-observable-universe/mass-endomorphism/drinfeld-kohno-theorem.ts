import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:drinfeld-kohno-theorem",
  title: "The Drinfeld--Kohno theorem: the monodromy of the Knizhnik--Zamolodchikov connection is the $R$-matrix representation",
  tracking: ["qou-86jb"],
  provedIn: { cite: "kassel1995", locator: "Thm. XIX.4.2 (after Kohno 1987 and Drinfeld 1990)" },
  cites: ["kohno1987", "drinfeld1990", "kassel1995"],
  tags: ["drinfeld-kohno", "kz-connection", "monodromy", "r-matrix", "classical"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs KZ connection and monodromy types (no front yet). Tracked in bean rzug." },
  ],
});
