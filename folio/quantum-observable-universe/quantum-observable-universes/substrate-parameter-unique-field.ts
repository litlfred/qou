import { remark } from "../../schema/builders";

export default remark({
  label: "rem:aether-parameter-field",
  title: "Parameter uniqueness is not uniqueness of value",
  interprets: "thm:aether-parameter-unique",
  uses: ["thm:aether-parameter-unique", "def:aether-parameter"],
  tags: ["uniqueness", "substrate", "deformation"],
});
