import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vertex-operator-remark",
  title: "Contour modes and the operator product expansion",
  interprets: "meqou-foundations:def:vertex-operator",
  uses: [
    "meqou-foundations:def:vertex-operator",
    "meqou-foundations:def:reeb-bundle",
  ],
});
