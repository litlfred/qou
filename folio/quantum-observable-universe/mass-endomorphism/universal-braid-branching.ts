import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.LinkCarrier.ThreeStrandTable.universal_braid_every_item (QOU/BraidsAndKnots/ThreeStrandTableEveryItem.lean); before, it named universal_braid_character only. The character formula is stated for the image of every braid on three strands, and the numbers of components of the three closures are proved. That the closures are called the figure-eight knot, the Borromean rings and the three-component unlink is the definition of these names used here. The table called the closure of the identity braid the unknot; it has three components. Axioms propext, Classical.choice, Quot.sound at most. Issue #21361." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "(Superseded 2026-12-28.) Iterated single-step branching $V_\\lambda\\downarrow_{H_m} \\cong \\bigoplus_{\\mu \\vdash m} f^{\\lambda/\\mu} V_\\mu$ for split semisimple Iwahori–Hecke algebras is due to Hoefsmit §2.3 and Wenzl §2, Cor. 2.3. The proof derives it in Hoefsmit's basis and Lean proves it there, so it is not a cited input (2026-12-22).",
    },
    { kind: "status", date: "2026-12-22", body: "(Superseded 2026-12-28.) Lean `QOU.SchurWeyl.ThreeStrandCharacters.universal_braid_character` proves the formula for every element of $H_3(R, q)$ and the whole table, with no branching hypothesis, over any commutative ring in which $q$ and every $1 - q^m$, $m \\neq 0$, are units. $\\rho_\\lambda$ is Hoefsmit's seminormal representation. The branching step is `QOU.SchurWeyl.SeminormalRestriction.trace_restrict`; the table comes from `trace_figureEight` and `trace_borromean`. Not formalised: that the closures of the two words are the figure-eight knot and the Borromean rings. The older `universal_braid_branching`, which assumes the recursion and the table, stays in the sibling file." },
    { kind: "note", body: "The sibling `.lean` file is an older specialisation over $\\mathbb{R}$; the referenced theorem is over a general commutative ring." },
  ],
  label: "prop:universal-braid-branching",
  title:
    "Universal braid character formula via Young's lattice branching",
  lean: { ref: "qou:QOU.LinkCarrier.ThreeStrandTable.universal_braid_every_item",
    validation: "leanok",
  },
  // rem:body-asymptotics-catalog is not in uses[]: the proof cites it only as a 'see also' pointer for the
  // surreal-valuation notation, and a remark carries no premise.
  uses: ["prop:figure-eight-branching-rule"],
  cites: ["hoefsmit1974", "wenzl1988"],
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
