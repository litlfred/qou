import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean fill (bean qou-z2lc, fill-lean wave, worker D2): case (c) → case (a). `QOU.SchurWeyl.HeckeGS.normalWords_basis_card` (lean/HeckeTemperleyLieb/HeckeGroebnerShirshovNormalWords.lean, generic `[CommRing K]`, standard axioms) proves that the words avoiding the leading words of the three relation families of kangleeleeoh2002 §4 Prop. 4.3 are exactly the standard monomials, that they are $(m+1)!$ in number and in bijection with $S_{m+1}$, that they form a basis of $H_{m+1}(q)$ (unique normal form), and that every normal form has at most $(m+1)!$ terms; the confluence side is `heckeCompleted_isGrobnerShirshovBasis` (QOU/GrobnerShirshov/HeckeCompletion.lean). `provedIn` dropped; kangleeleeoh2002 stays in `cites` as attribution. Needs an independent narrative–Lean review." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"The word-length histograms of the computed builds at $(p, n) = (2, 2)$ and $(3, 3)$ are palindromes; this computed observation, and the open question for other $p = n$, are in [the palindromic histogram remark](#rem:shell-closure-palindromic-histogram).\" That remark, in a later section, already links back to prop:shell-closure-normal-form." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11; owner 2026-12-11: \"external citation counts as a proof.... but then needs bean to formalize in lean\"). Case (c): the completeness of the Gröbner–Shirshov basis and the count of normal words are provedIn kangleeleeoh2002 §4 Prop. 4.3 (locator from the reference record, which was read from the author's copy on 2026-11-23); the rest of the argument is the division algorithm. Lean formalisation bean qou-z2lc. The former `lean.ref` (`sequential_build_always_normal_form`) was vacuous (it only exhibits the empty support) and is dropped from the block; the file stays. The palindromic histogram (former part (ii)) is a computed observation and moved to `rem:shell-closure-palindromic-histogram` (rule 3). Supersedes the 2026-11-29 caveat." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `sequential_build_always_normal_form` proves only that some list of words in normal form exists for each $A \\geq 1$; that the sequentially built $\\mathcal{N}(p,n)$ is in normal form with at most $A!$ terms, the palindromic histogram at $p = n$, and the dominant-term and energy-gap ratios of items (iii)–(iv) are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The optimal $A$-term refinement of this raw normal form — obtained by quotienting by the adjacency / chain-collapse ideals ([quotient ideals $I_8$, $I_9$](#def:gs-quotient-ideals-I8-I9)) — is stated separately ([optimal normal form](#thm:optimal-normal-form-valley))." },
  ],
  label: "prop:shell-closure-normal-form",
  title:
    "Hecke normal form of the sequential nuclear build",
  tags: [
    "shell-closure",
    "normal-form",
    "hecke-algebra",
    "poincare-polynomial",
    "magic-numbers",
    "bruhat-order",
    "nuclear-structure",
    "groebner-basis",
  ],
  lean: { ref: "qou:QOU.SchurWeyl.HeckeGS.normalWords_basis_card" },
  cites: ["kangleeleeoh2002", "bokut2001"],
  uses: ["prop:skein-polynomial-transfer-matrix", "prop:hecke-normal-word-basis"],
});
