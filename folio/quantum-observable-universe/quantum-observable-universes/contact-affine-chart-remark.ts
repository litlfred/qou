import { remark } from "../../schema/builders";

export default remark({
  label: "rem:contact-affine-chart-remark",
  title: "The contact affine chart as an intrinsic stereographic projection",
  interprets: "def:contact-affine-chart",
  uses: ["def:contact-affine-chart", "def:projective-line-object", "def:categorical-reeb"],
  tags: ["projective", "affine-chart", "reeb", "contact"],
});
