import { definition } from "../../schema/builders";

export default definition({
  label: "def:inter-nucleon-color-tube",
  renamedFrom: ["conj:inter-nucleon-color-tube"],
  lean: {
    ref: "qou:QOU.Nuclear.ColorTubeExtensiveChannelAndSpectralPairWeight.InterNucleonColorTubeExtensiveChannel",
  },
  title:
    "Inter-nucleon color-tube extensive strong channel across complete $\\Lambda_{\\mathrm{FCC}}$ octahedral cavities",
  uses: [
    "thm:color-tube-extensive-channel-and-spectral-pair-weight",
    "def:inter-nucleon-channel-color-tube",
    "meqou-foundations:prop:sl3-web-port-budget-and-polylog-moment",
    "prop:level-3a-two-row-isobaric-parabola",
  ],
  cites: ["wigner1937", "turaev-viro1992", "balsam2010", "danielewicz-lee2009"],
  tags: [
    "nuclear-binding",
    "color-tube",
    "octahedral-voids",
    "turaev-viro",
    "saturation",
    "conditional-on-class",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition under the owner's cards of 2027-01-01: \"A Yes, one rule (Recommended)\" (a choice becomes a definition) and \"B Relabel both together\" (the block and the accuracy rows that rest on it change at once; a row that rests on a choice is Selected, by the rule of 2026-12-10). No number changed. The Lean class is kept as the formal statement of the choice: it defines a free symbol by an equation. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-accuracy-choices/`." },
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Explicit `[Conditional]` hypothesis carrier (`InterNucleonColorTubeExtensiveChannel` in `QOU/Nuclear/ColorTubeExtensiveChannelAndSpectralPairWeight.lean`, no global instance) for bean `qou-ac3b` (`qou-0c19` heavy binding volume deficit and `qou-h1e0` nuclear rest-mass deficit). Evaluates across all `2,542` measured $A \\ge 2$ nuclides and `1,009` composite $\\beta^-$ transitions at 85 dps (`0` fitted parameters) in `computations/probes/color-tube-extensive-channel-binding-mass.witness.json`.",
    },
  ],
});
