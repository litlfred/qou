import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration u1EquivariantReduction proves that the stated pole count is $2$ and that the interval $[0,\\pi]$ has length $\\pi$; the orbit-space identification $\\mathcal{S}_p/\\mathrm{U}(1) \\cong [0,\\pi]$ and the free $\\mathrm{U}(1)$-bundle over the interior are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:u1-equivariant-reduction",
  lean: { ref: "qou:QOU.Transcendental.Core.u1EquivariantReduction", validation: "not_checked" },
  title: "$\\mathrm{U}(1)$-equivariant reduction of the exceptional divisor",
  tags: ["exceptional-divisor", "u1", "equivariant", "commutative-limit"],
  uses: [
    "def:exceptional-divisor",
    "def:commutative-qou",
  ],
});
