import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:canonical-closure-nucleon-chain",
  title: "The canonical closure is a chain of $A$ nucleon links, and its group needs $2A+1$ meridians",
  uses: [
    "def:canonical-braid-interface-composition",
    "meqou-foundations:def:connected-sum-links",
    "meqou-foundations:prop:closed-braid-connected-sum",
    "prop:nucleon-link-cover-nonabelian",
  ],
  cites: ["birman1974", "baader-blair-kjuchukova2021", "grushko1940"],
  lean: {
    ref: "qou:QOU.MassTheory.NuclearWordMeridians.canonical_closure_chain",
    sorryFree: true,
    validation: "not_checked",
  },
  proofs: ["prf:canonical-closure-nucleon-chain"],
  tags: ["mass-theory", "knot-theory", "connected-sum", "link-group", "meridians", "lean-formalised"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Part 3 now covers every flavour sequence on both branches; before, protons on the $\\sigma^{-1}$ branch were left out. Lean: `QOU/MassTheory/NuclearWordMeridians.lean`, on the core colouring of `NuclearWordColourRank` and Grushko's theorem of `GrushkoFolding`. It replaces the action by reflections over the field with 11 elements, which stays in `NucleonChain.meridians`. Axioms: propext, Classical.choice, Quot.sound (bean qou-gk72)." },
    { kind: "status", date: "2026-12-27", body: "New (`qou-72du`): the part of conj:canonical-closure-torus-chain that is a theorem. Lean: `QOU/MassTheory/NucleonChain.lean` (`isChain`, `nonempty_fundamentalGroup_equiv`, `meridians`, bundled as `canonical_closure_chain`), on `MathlibExt/MeridianCount.lean`, which works over any nontrivial commutative ring with 2 invertible (`HasReflections.join`, `HasReflections.le_card`, `chain`). The word is compared with `signedWord` letter by letter (`letters_canonicalWord`). Axioms: propext, Classical.choice, Quot.sound." },
    { kind: "caveat", date: "2026-12-27", body: "(Of the version before 2027-01-02; the gap is closed.) Part 3 leaves out the $\\sigma^{-1}$ branch with protons. A search found no action of the group of the proton block on that branch in which three independent such maps occur, over $\\mathbb{F}_p$ for $p \\le 23$ and over the fields with 4, 8, 9, 16, 25 and 27 elements. This does not show that the group needs fewer than three meridians." },
  ],
});
