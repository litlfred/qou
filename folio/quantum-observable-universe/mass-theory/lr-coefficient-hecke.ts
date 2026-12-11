import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lr-coefficient-hecke",
  tracking: ["qou-kolg"],
  title:
    "Littlewood-Richardson coefficient $c^\\lambda_{\\mu\\nu}$ for Iwahori-Hecke branching",
  cites: ["wenzl1988", "ariki1996", "ram1991", "macdonald1995", "geckpfeiffer2000", "stanley1999"],
  provedIn: {
    cite: "macdonald1995",
    locator:
      "Ch. I, §9 (Littlewood–Richardson rule and Yamanouchi skew-tableau count); q-invariance of parabolic restriction multiplicities for semisimple H_n(q) via Tits's deformation theorem in geckpfeiffer2000, Ch. 7",
  },
  uses: [],
  proofs: ["prf:lr-coefficient-hecke"],
  defines: [],
  tags: [
    "littlewood-richardson",
    "branching",
    "hecke-algebra",
    "wedderburn",
    "non-negative-integer",
  ],
  lean: { ref: "qou:QOU.BraidKnot.lr_coefficient_hecke_combinatorial" },
  authorNotes: [
    {
      kind: "status",
      body: "**Statement.** Proven in the symmetric-function literature\n(\\cite{macdonald1995} §I.9, \\cite{stanley1999} §A1.3) and the\nHecke deformation (\\cite{ariki1996}). In Lean, the combinatorial half is proved for the\nconcrete LR-tableau count `LittlewoodRichardson.lrCoeff`\n(`lr_coefficient_hecke_combinatorial`: vanishing when $\\mu \\not\\subseteq \\lambda$\nor sizes mismatch, $c^\\mu_{\\mu\\varnothing} = 1$, values in $\\mathbb{N}$). The\nidentification of that count with the Hecke restriction multiplicity\nis the cited theorem and is not formalised; the\n`LRCoefficientHecke` class keeps a free `coeff` for consumers.\n\nDownstream consumers ([`def:wenzl-A-operator`](wenzl-A-operator.md),\n[`prop:crystal-r-matrix-sub-lemma`](crystal-r-matrix-sub-lemma.md),\n[`conj:operator-valued-combiner-convergence`](operator-valued-combiner-convergence.md))\ntake `[LRCoefficientHecke]` as an explicit class hypothesis.",
    },
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in macdonald1995 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `QOU.BraidKnot.lr_coefficient_hecke_combinatorial` proves combinatorial facts about the Littlewood–Richardson tableau count only; for the identification with the Hecke restriction multiplicity it is a wrapper around the cited theorem. Formalising the cited theorem in Lean is bean qou-kolg." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring." },
    {
      kind: "status",
      body: "**Statement.** Proven in the symmetric-function literature\n(\\cite{macdonald1995} §I.9, \\cite{stanley1999} §A1.3) and the\nHecke deformation (\\cite{ariki1996}). For QOU, the proof is consumed\nas a class hypothesis via the\n[`LRCoefficientHecke`](#prop:lr-coefficient-hecke) Lean class — the\nnon-negativity, integrality, and the LR-tableau formula are all\nrecorded as class fields, sorry-free per AGENTS.md §3b-cond.\n\nDownstream consumers ([`def:wenzl-A-operator`](wenzl-A-operator.md),\n[`prop:crystal-r-matrix-sub-lemma`](crystal-r-matrix-sub-lemma.md),\n[`conj:operator-valued-combiner-convergence`](operator-valued-combiner-convergence.md))\ntake `[LRCoefficientHecke]` as an explicit class hypothesis.",
    },
  ],
});
