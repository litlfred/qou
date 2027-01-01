import { remark } from "../../schema/builders";

export default remark({
  label: "rem:particle-nf-table",
  title: "Particle normal forms in $H_3(q)$",
  tags: [
    "archimedean-bridge","hecke", "normal-form", "particle-dictionary", "appendix"],
  uses: ["meqou-standard-model:tbl:knot-particle-dictionary-table1-data", "meqou-foundations:def:hecke-normal-form"],
  interprets: "meqou-standard-model:rem:knot-particle-dictionary",
});
