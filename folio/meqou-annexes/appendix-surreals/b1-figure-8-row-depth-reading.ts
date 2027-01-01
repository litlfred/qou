import { remark } from "../../schema/builders";

export default remark({
  label: "rem:b1-figure-8-row-depth-reading",
  title: "The figure-8 row of the depth correspondence as a class in $K_3^{\\mathrm{ind}}$",
  uses: [
    "meqou-geometry-and-mass:prop:b1-figure-eight-row",
    "meqou-standard-model:conj:gb-depth-period-correspondence",
    "meqou-geometry-and-mass:prop:bloch-suslin-depth-two-models",
    "def:weight-two-dilogarithm-model",
    "meqou-geometry-and-mass:prop:bring-natural-field-k-ranks",
  ],
  cites: ["murakami-murakami2001", "andersen-hansen2006", "murakami2008-acta-vietnam"],
  tags: ["B1-discharge", "figure-8-knot", "bloch-suslin", "murakami-murakami"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Split off from conj:b1-figure-8-row-theorem when its trace evaluation was proved (owner card 2026-12-22, \"Make it a proposition\"). The class is now read through prop:depth-2-identification-bloch-suslin, proved on 2026-12-27." },
  ],
});
