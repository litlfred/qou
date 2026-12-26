import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:web-triality-flux",
  title: "Webs conserve quark number only modulo three",
  lean: { ref: "qou:QOU.Eightfold.WebTrialityFlux.TrivalentWeb.boundary_flux_eq" },
  uses: ["prop:colour-triality-selection"],
  cites: ["kuperberg1996"],
  tags: ["eightfold-way", "color-algebra", "kuperberg-spiders", "triality"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 5). Covers WebTrialityFlux. A web is modelled as an oriented graph whose internal vertices are trivalent sources or sinks; no web relation is used. 'Conserved' means bin • c = bout • c for every web. Sorry-free; ℤ, ZMod 3 and any additive commutative group." },
  ],
});
