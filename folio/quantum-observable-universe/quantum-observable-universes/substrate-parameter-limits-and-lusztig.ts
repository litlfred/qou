import { remark } from "../../schema/builders";

export default remark({
  label: "rem:aether-parameter-limits-and-lusztig",
  renamedFrom: ["rem:substrate-parameter-limits-and-lusztig"],
  interprets: "def:aether-parameter",
  cites: ["lusztig1993"],
  title: "Limits of the aether deformation parameter and the Lusztig integral form",
  tags: ["substrate", "deformation", "fibre-coordinate"],
  uses: ["def:aether-parameter"],
});
