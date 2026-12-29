import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fundamental-strand-degree-scope",
  title: "Below rank three the degree is not determined",
  interprets: "prop:fundamental-strand-degree",
  uses: ["prop:fundamental-strand-degree", "def:fundamental-object"],
  cites: ["gurevich-saponov2012-braided-algebras"],
  tags: ["fundamental-strand", "volume-form", "scope"],
});
