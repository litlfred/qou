import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:closed-braid-alexander",
  title: "The Alexander polynomial of a closed coloured braid",
  lean: { ref: "qou:ClosedBraid.alexander", validation: "leanok" },
  cites: ["morton1999", "birman1974"],
  proofs: ["prf:closed-braid-alexander"],
  tags: ["alexander-polynomial", "burau", "closed-braid", "fox-calculus"],
});
