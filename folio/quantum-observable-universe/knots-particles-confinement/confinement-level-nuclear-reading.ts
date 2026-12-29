import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-level-nuclear-reading",
  interprets: "def:confinement-level",
  title: "Confinement levels of atoms and nuclei",
  uses: [
    "def:confinement-level",
    "def:stable-nucleus",
    "rem:confinement-level-properties",
  ],
  tags: ["confinement", "magic-numbers", "nuclear"],
});
