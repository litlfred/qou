import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Fail-drain 2026-12-11: the $n = 5$ content is now formalised in the sibling .lean. `power_sums_resolvent5` (any commutative ring, $z$ a root of $1 + z + z^2 + z^3 + z^4$, unnormalised $W_k = \\sqrt5\\,w_k$) proves $W_0 = p_1$, $W_0^2 + 2(W_1W_4 + W_2W_3) = 5p_2$ and $W_0^3 + 6W_0(W_1W_4 + W_2W_3) + 3(W_1^2W_3 + W_2^2W_1 + W_4^2W_2 + W_3^2W_4) = 25p_3$; `bring_constraints_resolvent5` (integral domain, characteristic zero) and `bring_constraints_lagrange_resolvent` (over $\\mathbb{C}$, $\\zeta = e^{2\\pi i/5}$, normalised $w_k$) prove that $p_1 = p_2 = p_3 = 0$ iff $w_0 = 0$, the quadric and the cubic. The general-$n$ diagonal action is the module the lean.ref names." },

    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:lagrange-resolvent-transform",
  proofs: ["prf:lagrange-resolvent-transform"],
  title:
    "Discrete Fourier transform diagonalises $C_5$ on the Bring's surface",
  tags: ["lagrange", "resolvent", "fourier", "c5", "brings-surface"],
  lean: { ref: "qou:BraidKnotOctonion.lagrange_resolvent_transform",
    validation: "not_checked",
  },
  uses: [
    "def:brings-surface",
  ],
  examples: ["rem:lagrange-resolvents"],
});
