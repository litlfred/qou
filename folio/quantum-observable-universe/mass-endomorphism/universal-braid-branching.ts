import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Iterated single-step branching $V_\\lambda\\downarrow_{H_m} \\cong \\bigoplus_{\\mu \\vdash m} f^{\\lambda/\\mu} V_\\mu$ for split semisimple Iwahori–Hecke algebras is cited (`provedIn`) to Wenzl §2, Cor. 2.3 (after Hoefsmit §2.3); the Lean declaration `universal_braid_branching` verifies the skew-tableau recursion down to $k = 3$.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration universal_braid_branching derives the closed form from two hypotheses, the one-cell-removal recursion for $\\chi$ and the three base characters at $k = 3$; that the Frobenius characters of $H_k(R,q)$ satisfy that recursion, and the base-character table, are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:universal-braid-branching",
  title:
    "Universal braid character formula via Young's lattice branching",
  lean: { ref: "qou:QOU.BraidKnot.universal_braid_branching",
    validation: "not_checked",
  },
  // rem:body-asymptotics-catalog is not in uses[]: the proof cites it only as a 'see also' pointer for the
  // surreal-valuation notation, and a remark carries no premise.
  uses: ["prop:figure-eight-branching-rule"],
  cites: ["hoefsmit1974", "wenzl1988"],
  tracking: ["qou-urho"],
  provedIn: {
    cite: "wenzl1988",
    locator:
      "§2, Cor. 2.3 (iterated single-step Young-lattice branching V_λ↓_{H_m(q)} = ⊕_{μ⊢m} f^{λ/μ} V_μ for semisimple Iwahori–Hecke algebras, after hoefsmit1974, §2.3)",
  },
  tags: [
    "branching-rule",
    "youngs-lattice",
    "universal",
    "borromean",
    "figure-eight",
    "chebyshev",
    "convergence",
  ],
});
