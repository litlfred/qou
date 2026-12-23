import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:five-two-shape-bounds",
  title: "Rational brackets on the $5_2$ shape $y_1$, and $|y_1| > 1$",
  tags: ["five-two", "ideal-tetrahedron", "certified-bounds"],
  lean: {
    ref: "qou:QOU.Knot.FiveTwoShapeBounds.fiveTwoShape_im_bounds",
    validation: "leanok",
  },
  uses: ["prop:five-two-volume-constant"],
});
