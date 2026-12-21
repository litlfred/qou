import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    { kind: "note", date: "2026-12-10", body: "lean.ref is `lagrange_resolvent_transform_bring` (sibling `.lean`, generic `CommRing`): the general-$n$ phase action from the library `BraidKnotOctonion.lagrange_resolvent_transform`, and `bring_constraints_resolvent`, the $n = 5$ case: for a root $z$ of $1 + z + z^2 + z^3 + z^4$, an invertible normalisation and $2, 3, 5$ invertible, $p_1 = p_2 = p_3 = 0$ iff $w_0 = 0$, the quadric and the cubic. Certificates: `bring_power_sums_resolvent`." },
  ],
  label: "prop:lagrange-resolvent-transform",
  proofs: ["prf:lagrange-resolvent-transform"],
  title:
    "Discrete Fourier transform diagonalises $C_5$ on the Bring's surface",
  tags: ["lagrange", "resolvent", "fourier", "c5", "brings-surface"],
  lean: { ref: "qou:QOU.BringsSurface.lagrange_resolvent_transform_bring",
    validation: "not_checked",
  },
  uses: [
    "def:brings-surface",
  ],
  examples: ["rem:lagrange-resolvents"],
});
