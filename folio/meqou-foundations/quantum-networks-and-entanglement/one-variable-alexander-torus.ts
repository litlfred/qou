import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:one-variable-alexander-torus",
  renamedFrom: ["prop:one-variable-alexander-torus-links"],
  title: "Principal one-variable Alexander ideal over any commutative ring and two-/three-strand torus links",
  lean: {
    ref: "qou:MathlibExt.AlexanderOneVariable.one_variable_alexander",
    validation: "leanok",
  },
  uses: ["thm:closed-labelled-braid-alexander"],
  proofs: ["prf:one-variable-alexander-torus"],
  cites: ["lickorish1997"],
  tags: ["alexander-polynomial", "burau", "torus-knot", "torus-link", "commutative-ring"],
});
