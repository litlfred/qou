import { remark } from "../../schema/builders";

export default remark({
  label: "rem:alpha-preformation-reading",
  title: "Reading: what the beryllium-8 width tests",
  interprets: "prop:alpha-width-below-wkb",
  uses: ["def:alpha-preformation-unity", "prop:alpha-width-below-wkb", "def:uniform-sphere-fcc-charge"],
  cites: ["ame2020"],
  tags: ["alpha-decay", "preformation", "wkb"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split from `conj:alpha-preformation-unity`; the numbers are carried over unchanged. Bean qou-7rzo." },
  ],
});
