import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-three-forms",
  title: "Proposed braid, Laurent, and residue faces of $q$-Collatz, and what remains unconstructed",
  interprets: "meqou-foundations:thm:q-affine-convergence",
  uses: [
    "meqou-foundations:thm:q-affine-convergence",
    "rem:collatz-contact-boundary",
  ],
  tags: ["collatz", "hecke-algebra", "markov-trace", "dictionary"],
});
