import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "rem:hecke-convergence-bound",
  title: "Hecke convergence bound: $\\mathrm{MAE}(H_k) \\leq C \\cdot r^{-(k-3)}$",
  lean: { ref: "qou:QOU.BraidKnot.hecke_convergence_bound", validation: "not_checked" },
  uses: [],
  tags: ["convergence", "hecke-level", "plancherel", "mass-formula"],
});
