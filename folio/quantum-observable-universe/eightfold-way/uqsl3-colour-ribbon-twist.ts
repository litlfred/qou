import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:uqsl3-colour-ribbon-twist",
  title: "The quantum group of the colour triple and its ribbon twist",
  lean: {
    ref: "qou:QOU.EightfoldWay.UqSl3.colour_ribbon_twist",
  },
  uses: ["prop:sl-n-color-framing"],
  tags: ["eightfold-way", "colour", "quantum-group", "ribbon-twist"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Covers UqSl3DrinfeldU (statement), UqSl3FundamentalGenerators (proof), UqSl3ConcreteInstance (scope). Sorry-free." },
    { kind: "status", date: "2026-12-26", body: "After the 2026-12-26 re-review (r4): lean.ref now names UqSl3.colour_ribbon_twist (UqSl3ConcreteInstance.lean), which states all five parts on the concrete instance End(R^3) with only t*ti = 1 (no supplied PartialTrace). The (2,1) Serre relations serre_E21/serre_F21 and the K_i F_j and K1 K2 relations (K1_F1, K1_F2, K2_F1, K2_F2, K1_K2) were added to UqSl3FundamentalGenerators so the generator relations listed in the statement are all proved. The proof was rewritten to explain the mechanism (weight ratios, the 2x2 block of R0, the weighted partial trace)." },
  ],
});
