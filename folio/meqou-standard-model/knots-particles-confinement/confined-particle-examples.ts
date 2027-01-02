import { example } from "../../schema/builders";

export default example({
  label: "ex:confined-particle-examples",
  title: "Confined particles across levels: quark to compound",
  interprets: "def:confined-particle",
  uses: [
    "tbl:knot-particle-dictionary-table1-data",
    "def:confined-particle",
  ],
  tags: [
    "confinement",
    "particle",
    "example",
    "levels",
  ],
});
