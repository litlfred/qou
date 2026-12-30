import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "def:exceptional-divisor",
  defines: ["exceptional-divisor"],
  lean: { ref: "qou:QOU.ExceptionalDivisor", validation: "not_checked" },
  title: "Exceptional divisor at $p$",
  tags: ["exceptional-divisor", "blow-up"],
  uses: [],
});
