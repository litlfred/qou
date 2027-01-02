import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lagrangian-dual-ray-cells",
  renamedFrom: ["meqou-annexes:prop:lagrangian-dual-ray-cells"],
  title: "Cells and monotonicity of the Lagrangian dual function along the ray to a maximiser, and two polynomial threshold bounds, over an ordered ring",
  lean: { ref: "qou:QOU.Optimization.EDMultiplier.lagrangian_dual_ray_cells",
    validation: "not_checked",
  },
  uses: ["prop:lagrangian-dual-function"],
  proofs: ["prf:lagrangian-dual-ray-cells"],
  tags: ["lagrangian-dual", "concavity", "ordered-ring", "bernoulli-inequality"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Optimization.EDMultiplier.lagrangian_dual_ray_cells. Axioms propext, Classical.choice, Quot.sound at most. Issue #21157." },
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/EDMultiplier.lean, no sorry and no axiom. Part 1 is quad_le_pow; part 2 is kernel_upper_lt_one_of_far; part 3 is kernel_lower_gt_one_of_near; part 4 is ray_mem_cell_below; part 5 is ray_mem_cell_above; part 6 is dual_monotoneOn_ray (named by lean.ref), with active_le as a helper. The defs peakMultiplierOf and edMultiplierOf (a scalar family times the maximiser) carry no theorem and are not stated; the trigonometric specialisation lives in the separate module EDMultiplierReal." },
  ],
});
