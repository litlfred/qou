import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mathlib-ext-jets-periods-homotopy-gerbes",
  title:
    "Tier-A `MathlibExt` subgraphs: categorical polynomial jets, divided-power Hurwitz series, motivic periods, spectral sequences, Serre fibrations, and site gerbes",
  interprets: "prop:upstream-mathlib-additions",
  uses: ["prop:upstream-mathlib-additions", "rem:mathlib-upstreaming-laurent-pl-links"],
  cites: [
    "grothendieck1966",
    "kontsevich-zagier2001",
    "borel1974",
    "suslin1991",
    "weibel1994",
    "serre1977",
    "yekutieli2008",
  ],
  tags: [
    "lean-infrastructure",
    "mathlib-upstreaming",
    "polynomial-jets",
    "hurwitz-series",
    "motivic-periods",
    "spectral-sequences",
    "homotopy-lifting",
    "gerbes",
    "appendix",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Deliverable 2a of `qou-lanx` (Annex E Stage 4): catalogues the seven " +
        "major algebraic, arithmetic, homological, and geometric `MathlibExt` " +
        "subgraphs (`295` total modules in `MathlibExt/`).",
    },
  ],
});
