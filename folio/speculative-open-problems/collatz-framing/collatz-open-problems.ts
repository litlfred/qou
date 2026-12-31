import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-open-problems",
  title: "Open problems for the Laurent map $\\mathcal{C}_q$",
  interprets: "conj:q-collatz",
  uses: [
    "conj:q-collatz",
    "rem:collatz-three-forms",
    "meqou-annexes:prop:q-syracuse-lift",
    "meqou-annexes:prop:laurent-bounded-window",
    "meqou-annexes:prop:balanced-holonomy-exclusion",
  ],
  tags: ["collatz", "open-problem", "mod-2-reduction", "lifting"],
  cites: ["hicksmullenyucaszavislak2008", "lagarias2010", "tao2022"],
});
