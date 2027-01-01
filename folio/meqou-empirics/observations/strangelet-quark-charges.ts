import { remark } from "../../schema/builders";

export default remark({
  label: "rem:strangelet-quark-charges",
  interprets: "meqou-standard-model:prop:strangelet-crossing-energy",
  title: "Quark charges and binding in the strangelet: a model reading",
  uses: ["meqou-standard-model:prop:strangelet-crossing-energy", "meqou-standard-model:def:coulomb-charge", "meqou-standard-model:prop:torus-hopf-stability"],
  tags: ["strangelet", "strange-quark-matter", "quark-charge", "model-reading"],
});
