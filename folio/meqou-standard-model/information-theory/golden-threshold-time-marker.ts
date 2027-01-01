import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:def:planck-time",
  label: "rem:golden-threshold-time-marker",
  title: "Golden threshold as a Planck-time marker",
  tags: [
    "planck-time",
    "golden-ratio",
    "reeb-flow",
    "finite-field",
    "chiral-instability",
    "information-theory",
  ],
  uses: [
    "meqou-geometry-and-mass:rem:discrete-planck-step",
    "rem:golden-ratio-degeneration",
  ],
});
