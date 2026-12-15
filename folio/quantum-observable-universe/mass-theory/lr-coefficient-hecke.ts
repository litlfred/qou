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
  lean: { ref: "qou:QOU.BraidKnot.LRCoefficientHecke" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"The operator-valued Wenzl 1988 sub-lemma 2.1 ([Crystal R-matrix Sub-lemma 2.1: pole order of the seminormal diagonal entry](#prop:crystal-r-matrix-sub-lemma)) sums per $(\\mu, \\nu)$ block\"" },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring." },
    {
      kind: "status",
      body: "**Statement.** Proven in the symmetric-function literature\n(\\cite{macdonald1995} §I.9, \\cite{stanley1999} §A1.3) and the\nHecke deformation (\\cite{ariki1996}). For QOU, the proof is consumed\nas a class hypothesis via the\n[`LRCoefficientHecke`](#prop:lr-coefficient-hecke) Lean class — the\nnon-negativity, integrality, and the LR-tableau formula are all\nrecorded as class fields, sorry-free per AGENTS.md §3b-cond.\n\nDownstream consumers ([`def:wenzl-A-operator`](wenzl-A-operator.md),\n[`prop:crystal-r-matrix-sub-lemma`](crystal-r-matrix-sub-lemma.md),\n[`conj:operator-valued-combiner-convergence`](operator-valued-combiner-convergence.md))\ntake `[LRCoefficientHecke]` as an explicit class hypothesis.",
    },
  ],
});
