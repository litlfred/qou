import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Iterated single-step branching $V_\\lambda\\downarrow_{H_m} \\cong \\bigoplus_{\\mu \\vdash m} f^{\\lambda/\\mu} V_\\mu$ for split semisimple Iwahori–Hecke algebras is cited (`provedIn`) to Wenzl §2, Cor. 2.3 (after Hoefsmit §2.3). Lean proves the same branching for Hoefsmit's seminormal representations.",
    },
    { kind: "status", date: "2026-12-22", body: "Lean `QOU.SchurWeyl.ThreeStrandCharacters.universal_braid_character` proves the formula for every element of $H_3(R, q)$ and the whole table, with no branching hypothesis, over any commutative ring in which $q$ and every $1 - q^m$, $m \\neq 0$, are units. $\\rho_\\lambda$ is Hoefsmit's seminormal representation. The branching step is `QOU.SchurWeyl.SeminormalRestriction.trace_restrict`; the table comes from `trace_figureEight` and `trace_borromean`. Not formalised: that the closures of the two words are the figure-eight knot and the Borromean rings. The older `universal_braid_branching`, which assumes the recursion and the table, stays in the sibling file." },
    { kind: "note", body: "The sibling `.lean` file is an older specialisation over $\\mathbb{R}$; the referenced theorem is over a general commutative ring." },
  ],
  label: "prop:universal-braid-branching",
  title:
    "Universal braid character formula via Young's lattice branching",
  lean: { ref: "qou:QOU.SchurWeyl.ThreeStrandCharacters.universal_braid_character",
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
