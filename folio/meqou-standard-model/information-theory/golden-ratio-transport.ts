import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:golden-ratio-degeneration",
  label: "rem:golden-ratio-transport",
  title:
    "Parallel transport of a golden-ratio parallelogram to $q_{\\mathrm{gold}}$",
  tags: [
    "golden-ratio",
    "parallel-transport",
    "q-connection",
    "elliptic-curve",
    "information-theory",
    "degeneration",
  ],
  uses: [
    "rem:golden-ratio-degeneration",
    "meqou-foundations:def:categorical-q-connection",
    "meqou-foundations:ex:q-reeb-flow",
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/golden-ratio-transport-0.svg", blockIndex: 0, hash: "6728b366488f" },
  ],

});
