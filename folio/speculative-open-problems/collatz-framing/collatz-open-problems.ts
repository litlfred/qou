import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-open-problems",
  title: "Open problems for the Laurent map $\\mathcal{C}_q$",
  interprets: "meqou-foundations:thm:q-affine-convergence",
  uses: [
    "meqou-foundations:thm:q-affine-convergence",
    "rem:collatz-three-forms",
    "meqou-foundations:prop:q-affine-syracuse-lift",
    "meqou-foundations:prop:q-affine-bounded-window",
    "meqou-foundations:prop:q-affine-balanced-holonomy",
  ],
  tags: ["collatz", "open-problem", "mod-2-reduction", "lifting"],
  cites: ["hicksmullenyucaszavislak2008", "lagarias2010", "tao2022"],
});
