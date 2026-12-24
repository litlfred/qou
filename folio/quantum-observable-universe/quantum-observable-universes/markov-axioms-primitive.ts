import { remark } from "../../schema/builders";

export default remark({
  label: "rem:markov-axioms-primitive",
  title:
    "Primitive Markov-trace axioms (M1–M4 from Jones 1985 and Wenzl 1988)",
  interprets: "prop:markov-trace-frobenius-selection",
  uses: ["rem:categorical-chain-convergence-mechanisms"],
  cites: ["jones1985", "wenzl1988"],
  tags: [
    "lean-infrastructure",
    "markov-axioms",
    "primitive-axiomatisation",
    "class-discharge",
    "convergence-mechanism",
  ],
  authorNotes: [
    {
      kind: "note",
      body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data.",
    },
    {
      kind: "status",
      body: "M1–M4 are the fields of `QOU.MathlibExt.OcneanuTrace.MarkovTrace` (a trace on a tower of algebras). Iterated stabilisation is `tr_mul_genWord`, disjoint-block multiplicativity on a braided tower is `BraidedBlockShiftTrace.tr_blockProd`, and ascending-word chain factorisation is `tr_chainWord`; all three are proved for every trace satisfying that structure. An instance of the structure at q ≠ 1 on the full Hecke tower is not constructed.",
      date: "2026-12-07",
    },
  ],
});
