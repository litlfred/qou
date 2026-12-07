import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-q-ext-deriv-remark",
  title: "Horizontal and vertical components of $d_q$",
  interprets: "def:categorical-q-ext-deriv",
  uses: ["def:categorical-q-ext-deriv", "def:categorical-reeb"],
  tags: ["exterior-derivative", "deformation"],
});
