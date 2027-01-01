import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-cohomology",
  title: "Cohomology",
  tags: ["glossary", "category-theory"],
  uses: ["rem:glossary-cochain-complex"],
  cites: ["hatcher2002"],
  defines: ["cohomology"],
});
