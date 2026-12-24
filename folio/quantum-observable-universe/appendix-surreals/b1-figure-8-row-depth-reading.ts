import { remark } from "../../schema/builders";

export default remark({
  label: "rem:b1-figure-8-row-depth-reading",
  title: "The figure-8 row of the depth correspondence, given the depth-2 identification",
  uses: [
    "prop:b1-figure-8-row-theorem",
    "conj:gb-depth-period-correspondence",
    "conj:depth-2-identification-bloch-suslin",
    "prop:borel-partial-resolution",
  ],
  cites: ["murakami-murakami2001", "andersen-hansen2006", "murakami2008-acta-vietnam"],
  tags: ["B1-discharge", "figure-8-knot", "bloch-suslin", "murakami-murakami"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Split off from conj:b1-figure-8-row-theorem when its trace evaluation was proved (owner card 2026-12-22, \"Make it a proposition\"). The period-class claim is conditional on conj:depth-2-identification-bloch-suslin, tracked by qou-d61q." },
  ],
});
