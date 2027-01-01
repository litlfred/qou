import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration log_lambdaSym_expansion proves the logarithmic four-term expansion for $q > 0$ and $Z \\ge N$ with $T = (Z-N)/2$, starting from $\\Lambda_{\\mathrm{sym}}$ defined by the closed form; that the closed form is the symmetric-channel eigenvalue product of the nuclear braid in $V_{(2,1)}$ is not formalised, and for $Z < N$ the two terms linear in $\\ell$ change sign." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:eigenvalue-product-expansion",
  title:
    "Eigenvalue product expansion of the nuclear braid Markov trace",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.Backing.EigenvalueProductExpansion.eigenvalue_product_expansion",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:prop:universal-braid-branching"],
  tags: [
    "eigenvalue-product",
    "markov-trace",
    "symmetric-channel",
    "isospin",
    "crossing-number",
    "q-integer",
  ],
});
