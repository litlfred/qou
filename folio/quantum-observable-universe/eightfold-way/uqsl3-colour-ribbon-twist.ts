import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:uqsl3-colour-ribbon-twist",
  title: "The quantum group of the colour triple and its ribbon twist",
  lean: {
    ref: "qou:QOU.EightfoldWay.UqSl3.ribbon_twist",
  },
  uses: ["prop:sl-n-color-framing"],
  tags: ["eightfold-way", "colour", "quantum-group", "ribbon-twist"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Covers UqSl3DrinfeldU (statement), UqSl3FundamentalGenerators (proof), UqSl3ConcreteInstance (scope). Sorry-free." },
  ],
});
