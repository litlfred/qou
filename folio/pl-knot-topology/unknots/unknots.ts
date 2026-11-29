import { chapter, section } from "../../schema/builders";

export default chapter({
  tabLabel: "2",
  title: "Unknots",
  label: "chap:plk-unknots",
  sections: [
    section({
      title: "Removing vertices",
      label: "sec:plk-removing-vertices",
      blocks: [
        "plk-drop-collinear",
        "plk-drop-collinear-proof",
        "plk-path-of-simple-polygons",
        "plk-path-of-simple-polygons-proof",
      ],
    }),
    section({
      title: "Triangles and rectangles",
      label: "sec:plk-triangles-rectangles",
      blocks: [
        "plk-triangle-unknot",
        "plk-triangle-unknot-proof",
        "plk-rectangle-unknot",
        "plk-rectangle-unknot-proof",
      ],
    }),
  ],
});
