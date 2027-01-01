import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-s3-group",
  lean: { ref: "qou:QOU.S3Group", validation: "not_checked" },
  title: "Symmetric group $S_3$",
  tags: ["glossary", "symmetric-group", "group-theory"],
  uses: ["meqou-foundations:def:braid-group"],
  defines: ["s3-group"],});
