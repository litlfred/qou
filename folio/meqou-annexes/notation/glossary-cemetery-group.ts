import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-cemetery-group",
  title: "Cemetery group",
  tags: ["glossary", "cemetery-group", "klr", "observation-frame"],
  uses: ["meqou-geometry-and-mass:def:cemetery-group"],
  cites: ["khovanovlauda2009"],
});
