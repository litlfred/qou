import { remark } from "../../schema/builders";

export default remark({
  label: "rem:penrose-ccc",
  title: "Penrose's conformal cyclic cosmology",
  tags: [
    "penrose", "ccc", "conformal-cyclic-cosmology",
    "aeon", "jet-horizon",
  ],
  interprets: "def:aeon",
  uses: ["meqou-geometry-and-mass:def:big-bang-state"],
  cites: ["penrose2010"],
});
