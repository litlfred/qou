import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cascade-termination-light-cone",
  title: "Cascades of improving moves terminate under a potential, and synchronous local updates have a light cone",
  lean: { ref: "qou:QOU.Optimization.ChainReaction.exists_stable_of_potential",
    validation: "not_checked",
  },
  proofs: ["prf:cascade-termination-light-cone"],
  tags: ["potential-function", "termination", "local-search", "light-cone", "synchronous-update"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/ChainReaction.lean, no sorry and no axiom. Part 1 is exists_stable_of_potential (also exists_product); part 2 is isProduct_of_stable; part 3 is potential_drop and no_infinite_cascade; part 4 is light_cone. Stable, IsProduct and Reach are definitions. The bound on the length of a finite cascade in the closing remark is not a separate Lean theorem." },
  ],
});
