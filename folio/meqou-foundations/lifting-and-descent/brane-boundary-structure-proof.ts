import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brane-boundary",
  title: "Proof of Structure of the defining boundary",
  uses: ["prop:brane-boundary", "prop:jet-prolongation", "def:descent-involution", "def:brane-boundary", "lem:descent"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "The proof follows MathlibExt.TangentAlgebraBoundary.brane_boundary_properties. The 2026-12-09 note below describes the older declaration: the input it lists as outside Lean for item (1), that non-zero differentials make the kernel non-zero, is now proved, and item (2) of that note is now rem:brane-boundary-codimension." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , realizing [Descartes chirality](#rem:archimedean-chirality)" },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.Torsion.BraneBoundary.brane_boundary_structure_of_splitting` checks the algebra of all three items for any split pair of linear maps over a commutative ring: the decomposition $x = \\ell(r(x)) + (x - \\ell(r(x)))$ with the two summands meeting only in $0$, the equivalence of $\\ker r \\neq 0$ with $\\ell$ not being onto, the arithmetic $2c \\geq 2$ for $c \\geq 1$, and the idempotence and fixed points of $\\ell \\circ \\mathfrak{d}$. Two inputs stay outside it: that the positive-degree part of $\\mathrm{Sym}_{A_{n-1}}(\\Omega^1_{A_{n-1}})$ is nonzero when $\\Omega^1_{A_{n-1}} \\neq 0$, which is what makes $\\ell_n$ not onto in item (1), and the analytic assumption of item (2)." },
  ],
});
