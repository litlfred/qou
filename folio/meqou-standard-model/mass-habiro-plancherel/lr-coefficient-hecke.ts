import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lr-coefficient-hecke",
  title:
    "Littlewood-Richardson coefficient $c^\\lambda_{\\mu\\nu}$ for Iwahori-Hecke branching",
  cites: ["wenzl1988", "ariki1996", "ram1991", "macdonald1995", "geckpfeiffer2000", "stanley1999"],
  uses: ["meqou-foundations:prop:hecke-littlewood-richardson-branching", ],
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
    ref: "qou:QOU.SchurWeyl.HeckeLR.lr_coefficient_hecke",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Lean (bean qou-le2r): `lean.ref` now points at `QOU.SchurWeyl.HeckeLR.lr_coefficient_hecke` (`BraidKnotOctonion/HeckeLittlewoodRichardson.lean`), proving the full proposition over any characteristic-zero field for both $q = 1$ and $q$ not a root of unity (`q = 1 \\vee \\mathrm{NotRootOfUnity}\\,q`), across all $n_1, n_2 \\ge 0$ (`HeckeN`), including semisimplicity, the $\\mathbf{H}_{n_1}(q) \\otimes \\mathbf{H}_{n_2}(q)$-equivariant direct-sum module restriction (`branchedEquivN`), character restriction (`blockCharN_pair` via universal Laurent-ring specialization to $q = 1$), multiplicity equality $\\dim_K M^\\lambda_{\\mu\\nu} = c^\\lambda_{\\mu\\nu}$ (`finrank_multSpaceN_eq_lrCoeff`), Yamanouchi skew-tableau enumeration, $c^\\mu_{\\mu\\varnothing} = 1$, and both vanishing clauses ($\\mu \\not\\subseteq \\lambda \\vee |\\lambda| - |\\mu| \\neq |\\nu| \\Rightarrow c^\\lambda_{\\mu\\nu} = 0$). Existing `pairMult_eq_lrCoeff` is preserved intact. Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "The tableau rule is now proved here, where it was cited to Macdonald §I.9 before. `pairMult_eq_lrCoeff` (`BraidKnotOctonion/HeckeLittlewoodRichardson.lean`) covers $q \\neq 0$ not a root of unity and $n_1, n_2 \\ge 1$; `heckeChar_pair` is the character identity for all pairs of elements over any field, and `character_word_append` is the identity on words over any commutative ring in which $q$ and the $1 - q^m$ are units. The parts are Jacobi–Trudi (`HeckeTemperleyLieb/JacobiTrudi.lean`), products of complete symmetric polynomials (`SchurCauchy.lean`), $s_\\mu s_\\nu = \\sum c^\\lambda_{\\mu\\nu} s_\\lambda$ (`SchurProduct.lean`, over any commutative ring), Stembridge's identity (`MathlibExt/LRSymmetry/Stembridge.lean`) and the Frobenius formula (`HeckeFrobeniusFormula.lean`). Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "note",
      date: "2026-12-16",
      body: "Lean (bean qou-kolg): `QOU.MassTheory.HeckeBranchingLR.hecke_littlewood_richardson_branching` and `tits_parabolic_multiplicity_eq_lrCount` (`QOU/MassTheory/HeckeBranchingLittlewoodRichardson.lean`, Stage T2 over generic `[CommRing R]`, axioms propext, Classical.choice, Quot.sound only) construct computable Yamanouchi skew-tableau enumeration `lrCount` (proving non-negativity, containment/size vanishing, $c^\\mu_{\\mu,\\varnothing} = 1$, $H_3/H_4$ tables, and $c^{(3,2,1)}_{(2,1),(2,1)} = 2$), embed $H_{n_1}(q)$ and $H_{n_2}(q)$ as elementwise commuting parabolic subalgebras of $H_{n_1+n_2}(q)$ on `QOU.SchurWeyl.Hecke`, prove $q$-invariance of semisimple parabolic restriction multiplicities via Tits Laurent-character specialization, and verify $H_2(q) \\otimes H_1(q) \\hookrightarrow H_3(q)$ unconditionally.",
    },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"The operator-valued Wenzl 1988 sub-lemma 2.1 ([Crystal R-matrix Sub-lemma 2.1: pole order of the seminormal diagonal entry](#prop:crystal-r-matrix-sub-lemma)) sums per $(\\mu, \\nu)$ block\"" },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring." },
    {
      kind: "status",
      body: "**Statement.** Proven in the symmetric-function literature\n(\\cite{macdonald1995} §I.9, \\cite{stanley1999} §A1.3) and the\nHecke deformation (\\cite{ariki1996}). For QOU, the proof is consumed\nas a class hypothesis via the\n[`LRCoefficientHecke`](#prop:lr-coefficient-hecke) Lean class — the\nnon-negativity, integrality, and the LR-tableau formula are all\nrecorded as class fields, sorry-free per AGENTS.md §3b-cond.\n\nDownstream consumers ([`def:wenzl-A-operator`](wenzl-A-operator.md),\n[`prop:crystal-r-matrix-sub-lemma`](crystal-r-matrix-sub-lemma.md))\ntake `[LRCoefficientHecke]` as an explicit class hypothesis.",
    },
  ],
});
