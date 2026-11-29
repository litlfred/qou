import { chapter, section } from "../../schema/builders";

export default chapter({
  tabLabel: "3",
  title: "Closures of braids",
  label: "chap:plk-braid-closures",
  sections: [
    section({
      title: "The geometric closure",
      label: "sec:plk-geometric-closure",
      blocks: [
        "plk-geometric-braid-closure",
        "plk-closure-components",
      ],
    }),
    section({
      title: "Fixed strands",
      label: "sec:plk-fixed-strands",
      blocks: [
        "plk-fixed-strand-unknot",
        "plk-fixed-strand-unknot-proof",
      ],
    }),
  ],
});
