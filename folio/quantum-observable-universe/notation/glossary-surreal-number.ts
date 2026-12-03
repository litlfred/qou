import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-surreal-number",
  lean: { ref: "qou:QOU.AppendixSurreals.SurrealField", validation: "not_checked" },
  title: "Surreal number",
  tags: ["glossary", "number-theory"],
  uses: [],
  defines: ["surreal-number"],
});
