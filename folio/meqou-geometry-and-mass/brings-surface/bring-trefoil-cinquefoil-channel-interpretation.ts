import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:bring-trefoil-cinquefoil-channel",
  label: "rem:bring-trefoil-cinquefoil-channel-interpretation",
  title: "The chiral channel and the Bring constant $1/\\sqrt5$",
  uses: [
    "prop:bring-trefoil-cinquefoil-channel",
    "lem:quintic-gauss-sum-sqrt5",
    "rem:color-tube-cubic",
    "def:hyperelliptic-quintic",
    "meqou-foundations:prop:lagrange-resolvent-transform",
    "prop:x5-z5-automorphism",
  ],
  cites: ["washington1997"],
  tags: ["brings-surface", "trefoil", "cinquefoil", "chirality", "sqrt5"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "These two facts are not in the proposition's Lean (moved from prose)." },
  ],
});
