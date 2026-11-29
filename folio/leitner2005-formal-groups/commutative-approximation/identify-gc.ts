import { remark } from "../../schema/builders";

export default remark({
  label: "rem:identify-gc",
  title: "Remark 6.2.12 ($H_{x_<}$ is $\\mathfrak{g}_c$)",
  uses: ["lem:product-lemma", "rem:bialgebra-on-cx"],
  cites: ["leitner2005"],
});
