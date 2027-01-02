import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:def:observable-subcategory",
  label: "rem:observable-beable-correspondence",
  title: "Beable-algebra correspondence: degree-$0$ algebra as 't Hooft's beable algebra",
  tags: [
    "observable-subcategory",
    "beable-algebra",
    "ontological-basis",
    "cellular-automaton-interpretation",
    "frobenius-pairing",
    "superselection",
  ],
  uses: [
    "meqou-geometry-and-mass:def:observable-subcategory",
    "meqou-foundations:def:observation",
    "def:aeon",
    "meqou-geometry-and-mass:def:jet-horizon",
  ],
  cites: ["thooft2016"],
});
