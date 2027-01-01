import { remark } from "../../schema/builders";

export default remark({
  label: "rem:phase-transition-split-channels",
  title: "The symmetric and antisymmetric channels split",
  interprets: "def:phase-transition-boundary",
  tags: ["phase-transition", "hecke-algebra", "sublimation"],
  uses: [
    "def:phase-transition-boundary",
    "meqou-foundations:prop:knot-eigenbasis-complete",
    "meqou-foundations:rem:hecke-algebra-from-braiding",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:phase-transition-boundary (bean cldt, clarity-defn-tight): the eigenprojection, semisimplicity and Laurent-ring paragraphs, unchanged." },
  ],
});
