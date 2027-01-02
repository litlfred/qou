import { remark } from "../../schema/builders";

export default remark({
  label: "rem:incompleteness-horizon",
  title:
    "Incompleteness as degree-$0$ opacity: the Turing--G\u00f6del--horizon triangle",
  interprets: "meqou-geometry-and-mass:prop:incompleteness-implies-horizon",
  tags: [
    "incompleteness",
    "goedel",
    "turing-completeness",
    "computational-horizon",
    "jet-horizon",
    "black-hole",
    "information-paradox",
    "degree-0-opacity",
  ],
  uses: [
    "meqou-geometry-and-mass:prop:incompleteness-implies-horizon",
    "meqou-geometry-and-mass:prop:reeb-turing-completeness-classical",
    "meqou-geometry-and-mass:prop:flw-jones-wenzl-density",
    "meqou-geometry-and-mass:def:computational-horizon",
    "meqou-geometry-and-mass:thm:geometry-of-incompleteness",
  ],
  cites: ["goedel1931", "turing1936", "toffoli1980", "bennett1973", "hawking1975"],
});
