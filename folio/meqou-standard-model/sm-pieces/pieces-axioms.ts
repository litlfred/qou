import { prose } from "../../schema/builders";

export default prose({
  label: "prose:pieces-axioms",
  title: "What the axioms put in",
  uses: ["def:standard-model", "meqou-foundations:def:hecke-strand", "meqou-foundations:prop:fundamental-strand-degree"],
});
