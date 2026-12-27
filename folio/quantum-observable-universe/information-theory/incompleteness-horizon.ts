import { remark } from "../../schema/builders";

export default remark({
  label: "rem:incompleteness-horizon",
  title:
    "Incompleteness as degree-$0$ opacity: the Turing--G\u00f6del--horizon triangle",
  interprets: "prop:incompleteness-implies-horizon",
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
    "prop:incompleteness-implies-horizon",
    "prop:q-game-of-life",
    "prop:flip-amplitude-and-part",
    "prop:reeb-turing-completeness-classical",
    "prop:flw-jones-wenzl-density",
    "rem:aether-computation",
    "def:computational-horizon",
    "thm:geometry-of-incompleteness",
  ],
  cites: ["goedel1931", "turing1936", "toffoli1980", "bennett1973", "hawking1975"],
});
