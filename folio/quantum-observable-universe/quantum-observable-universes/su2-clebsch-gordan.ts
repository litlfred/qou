import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:su2-clebsch-gordan",
  title: "The Clebsch--Gordan decomposition for $\\mathrm{SU}(2)$ and its symmetric and alternating parts",
  cites: ["fulton-harris1991"],
  tags: ["clebsch-gordan", "su2", "symmetric-square", "classical", "spin"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs the $\\mathcal{U}_q(\\mathfrak{sl}_2)$ Clebsch--Gordan matrix model (F15). Tracked in bean ry2a." },
  ],
});
