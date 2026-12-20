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
  lean: {
    ref: "qou:QOU.MassTheory.HeckeBranchingLR.hecke_littlewood_richardson_branching",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-16",
      body: "Lean (bean qou-kolg): `QOU.MassTheory.HeckeBranchingLR.hecke_littlewood_richardson_branching` and `tits_parabolic_multiplicity_eq_lrCount` (`QOU/MassTheory/HeckeBranchingLittlewoodRichardson.lean`, Stage T2 over generic `[CommRing R]`, axioms propext, Classical.choice, Quot.sound only) construct computable Yamanouchi skew-tableau enumeration `lrCount` (proving non-negativity, containment/size vanishing, $c^\\mu_{\\mu,\\varnothing} = 1$, $H_3/H_4$ tables, and $c^{(3,2,1)}_{(2,1),(2,1)} = 2$), embed $H_{n_1}(q)$ and $H_{n_2}(q)$ as elementwise commuting parabolic subalgebras of $H_{n_1+n_2}(q)$ on `QOU.SchurWeyl.Hecke`, prove $q$-invariance of semisimple parabolic restriction multiplicities via Tits Laurent-character specialization, and verify $H_2(q) \\otimes H_1(q) \\hookrightarrow H_3(q)$ unconditionally.",
    },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"The operator-valued Wenzl 1988 sub-lemma 2.1 ([Crystal R-matrix Sub-lemma 2.1: pole order of the seminormal diagonal entry](#prop:crystal-r-matrix-sub-lemma)) sums per $(\\mu, \\nu)$ block\"" },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring." },
    {
      kind: "status",
      body: "**Statement.** Proven in the symmetric-function literature\n(\\cite{macdonald1995} §I.9, \\cite{stanley1999} §A1.3) and the\nHecke deformation (\\cite{ariki1996}). For QOU, the proof is consumed\nas a class hypothesis via the\n[`LRCoefficientHecke`](#prop:lr-coefficient-hecke) Lean class — the\nnon-negativity, integrality, and the LR-tableau formula are all\nrecorded as class fields, sorry-free per AGENTS.md §3b-cond.\n\nDownstream consumers ([`def:wenzl-A-operator`](wenzl-A-operator.md),\n[`prop:crystal-r-matrix-sub-lemma`](crystal-r-matrix-sub-lemma.md),\n[`conj:operator-valued-combiner-convergence`](operator-valued-combiner-convergence.md))\ntake `[LRCoefficientHecke]` as an explicit class hypothesis.",
    },
  ],
});
