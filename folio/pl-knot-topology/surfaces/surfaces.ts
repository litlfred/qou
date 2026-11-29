import { chapter, section } from "../../schema/builders";

export default chapter({
  tabLabel: "4",
  title: "Triangulated surfaces and the twisted band",
  label: "chap:plk-surfaces",
  sections: [
    section({
      title: "Triangle complexes",
      label: "sec:plk-triangle-complexes",
      blocks: [
        "plk-triangle-complex",
        "plk-embedded-of-meets-properly",
        "plk-separating-function",
        "plk-separating-function-proof",
      ],
    }),
    section({
      title: "The annulus",
      label: "sec:plk-annulus",
      blocks: [
        "plk-standard-annulus",
        "plk-cobound-annulus",
      ],
    }),
    section({
      title: "The twisted band of a pure two-strand braid",
      label: "sec:plk-twisted-band",
      blocks: [
        "plk-twisted-band",
        "plk-twisted-band-embedded",
        "plk-twisted-band-embedded-proof",
        "plk-closure-cobound",
      ],
    }),
  ],
});
