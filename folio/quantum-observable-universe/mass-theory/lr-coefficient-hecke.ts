import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lr-coefficient-hecke",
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
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring." },
    {
      kind: "status",
      body: "**Statement.** Proven in the symmetric-function literature\n(\\cite{macdonald1995} §I.9, \\cite{stanley1999} §A1.3) and the\nHecke deformation (\\cite{ariki1996}). In Lean, the combinatorial half is proved for the\nconcrete LR-tableau count `LittlewoodRichardson.lrCoeff`\n(`lr_coefficient_hecke_combinatorial`: vanishing when $\\mu \\not\\subseteq \\lambda$\nor sizes mismatch, $c^\\mu_{\\mu\\varnothing} = 1$, values in $\\mathbb{N}$). The\nidentification of that count with the Hecke restriction multiplicity\nis the cited theorem and is not formalised; the\n`LRCoefficientHecke` class keeps a free `coeff` for consumers.\n\nDownstream consumers ([`def:wenzl-A-operator`](wenzl-A-operator.md),\n[`prop:crystal-r-matrix-sub-lemma`](crystal-r-matrix-sub-lemma.md),\n[`prop:operator-valued-combiner-convergence`](operator-valued-combiner-convergence.md))\ntake `[LRCoefficientHecke]` as an explicit class hypothesis.",
    },
  ],
});
