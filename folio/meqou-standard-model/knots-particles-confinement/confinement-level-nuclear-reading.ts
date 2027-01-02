import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-level-nuclear-reading",
  interprets: "meqou-geometry-and-mass:def:confinement-level",
  title: "Confinement levels of atoms and nuclei",
  uses: [
    "meqou-geometry-and-mass:def:confinement-level",
    "def:stable-nucleus",
    "meqou-geometry-and-mass:rem:confinement-level-properties",
  ],
  tags: ["confinement", "magic-numbers", "nuclear"],
});
