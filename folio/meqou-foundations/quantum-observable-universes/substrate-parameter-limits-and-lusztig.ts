import { remark } from "../../schema/builders";

export default remark({
  label: "rem:aether-parameter-limits-and-lusztig",
  renamedFrom: ["rem:substrate-parameter-limits-and-lusztig"],
  interprets: "def:aether-parameter",
  cites: [
    "habiro2004cyclotomic",
    "kashiwara1990",
    "kashiwara1991",
    "lakshmibai-seshadri1991",
    "littelmann1995",
    "lusztig1993",
    "habiro2002-sl2",
  ],
  title: "Limits of the aether deformation parameter and the Lusztig integral form",
  tags: ["substrate", "deformation", "fibre-coordinate"],
  uses: ["def:aether-parameter", "def:categorical-reeb"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/substrate-parameter-limits-and-lusztig-0.svg", blockIndex: 0, hash: "143eb1a228bd" },
  ],

});
