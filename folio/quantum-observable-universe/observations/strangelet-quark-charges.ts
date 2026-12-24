import { remark } from "../../schema/builders";

export default remark({
  label: "rem:strangelet-quark-charges",
  interprets: "prop:strangelet-crossing-energy",
  title: "Quark charges and binding in the strangelet: a model reading",
  uses: ["prop:strangelet-crossing-energy", "def:coulomb-charge", "prop:torus-hopf-stability"],
  tags: ["strangelet", "strange-quark-matter", "quark-charge", "model-reading"],
});
