import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-q-connection-remark",
  title: "The undeformed limit of $\\nabla_q$",
  interprets: "def:categorical-q-connection",
  uses: ["def:categorical-q-connection", "def:categorical-reeb"],
  tags: ["connection", "deformation"],
});
