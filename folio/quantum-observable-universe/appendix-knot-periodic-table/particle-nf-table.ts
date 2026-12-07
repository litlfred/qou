import { remark } from "../../schema/builders";

export default remark({
  label: "rem:particle-nf-table",
  title: "Particle normal forms in $H_3(q)$",
  tags: [
    "archimedean-bridge","hecke", "normal-form", "particle-dictionary", "appendix"],
  uses: ["tbl:knot-particle-dictionary-table1-data", "def:hecke-normal-form"],
  interprets: "rem:knot-particle-dictionary",
});
