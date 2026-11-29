import { chapter, section } from "../../schema/builders";

export default chapter({
  tabLabel: "1",
  title: "Polygons and polygonal links",
  label: "chap:plk-polygons",
  sections: [
    section({
      title: "Polygons and links",
      label: "sec:plk-polygons-links",
      blocks: [
        "plk-polygon",
        "plk-polygonal-link",
        "plk-unknot",
      ],
    }),
    section({
      title: "Simplicity from the edge parametrisation",
      label: "sec:plk-piece-injective",
      blocks: [
        "plk-piece-injective",
        "plk-simple-of-piece-injective",
        "plk-simple-of-piece-injective-proof",
        "plk-link-of-piece-injective",
        "plk-link-of-piece-injective-proof",
      ],
    }),
  ],
});
