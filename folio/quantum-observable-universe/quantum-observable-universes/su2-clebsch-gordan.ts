import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:su2-clebsch-gordan",
  title: "The Clebsch--Gordan decomposition for $\\mathrm{SU}(2)$ and its symmetric and alternating parts",
  cites: ["fulton-harris1991"],
  tracking: ["qou-6fz0"],
  provedIn: { cite: "fulton-harris1991", locator: "Lecture 11, §11.2" },
  tags: ["clebsch-gordan", "su2", "symmetric-square", "classical", "spin"],
  authorNotes: [
    { kind: "note", date: "2026-12-08", body: "provedIn (result-completeness case c): Fulton–Harris, Lecture 11 (Representations of sl_2 C), §11.2 \"A Little Plethysm\", where tensor products of the irreducibles and their symmetric and exterior squares are decomposed. Section verified against the Springer chapter page and the book's table of contents; no equation or exercise number could be confirmed online, so the locator stays at section level. The source works with sl_2 C; the SU(2) statement follows because SU(2) is simply connected with complexified Lie algebra sl_2 C." },
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs the $\\mathcal{U}_q(\\mathfrak{sl}_2)$ Clebsch--Gordan matrix model (F15). Tracked in bean ry2a." },
  ],
});
