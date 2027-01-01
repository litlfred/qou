import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved sorry-free in `golden-skew-dual-node.lean` (`golden_skew_dual_node`): establishes $q_{\\mathrm{gold}} q^*_{\\mathrm{gold}} = 1$, $q^*_{\\mathrm{gold}} = \\varphi^2 = (3 + \\sqrt{5})/2$, monicity and $\\mathbb{Q}$-irreducibility of $s^2 + s - 1$ and $s^2 - s - 1$, reciprocal exchange under $s \\mapsto 1/s$, and positive real root set $\\{1/\\varphi, \\varphi\\}$.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:golden-skew-dual-node",
  title:
    "Skew-dual golden node at $q = \\varphi^2$ under the bar involution $q \\leftrightarrow q^{-1}$",
  tags: [
    "golden-ratio",
    "bar-involution",
    "skew-symmetry",
    "elliptic-degeneration",
    "stability-margin",
    "substrate-parameter",
  ],
  lean: {
    ref: "qou:QOU.Archimedean.golden_skew_dual_node",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:bar-dual-golden-node", "rem:golden-ratio-degeneration"],
});
