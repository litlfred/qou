import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:closed-labelled-braid-alexander",
  renamedFrom: ["thm:closed-braid-alexander"],
  title: "Multivariable Alexander ideal and Morton's Burau formula for a component-labelled closed braid",
  lean: {
    ref: "qou:ClosedBraid.alexander",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:closed-labelled-braid-alexander"],
  cites: ["morton1999"],
  tags: ["alexander-polynomial", "burau", "closed-braid", "fox-calculus", "ring-first"],
});
