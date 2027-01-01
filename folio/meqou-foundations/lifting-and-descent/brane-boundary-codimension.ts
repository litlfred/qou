import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:brane-boundary",
  label: "rem:brane-boundary-codimension",
  title: "The codimension of the defining boundary",
  tags: ["brane-boundary", "codimension", "archimedean"],
  uses: ["prop:brane-boundary", "def:brane-boundary"],
  authorNotes: [
    { kind: "refined-framing", date: "2027-01-01", body: "Moved out of prop:brane-boundary, where it was item 2, with its assumption and its argument unchanged (owner, 2027-01-01: \"4=A\"). The correspondence between the boundary and an analytic subvariety is assumed and nothing geometric is checked in Lean." },
  ],
});
