import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Statement restricted (owner card 2026-12-07, 'Draft all fixes as PRs'). Part (ii) claimed the palindrome for all p = n, its failure for all p != n, and equality with the Poincare polynomials of S_4, S_6; only A = 4, 6 are computed, and the A = 4 histogram 1,3,4,3,1 is not the S_4 Poincare polynomial 1,3,5,6,5,3,1. Part (ii) is now stated for the computed nuclei, with the general case open. Parts (iii)-(iv) were numerical values at a fixed q; they moved to rem:shell-closure-normal-form-interpretation." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `sequential_build_always_normal_form` proves only that some list of words in normal form exists for each $A \\geq 1$; that the sequentially built $\\mathcal{N}(p,n)$ is in normal form with at most $A!$ terms, the palindromic histogram at $p = n$, and the dominant-term and energy-gap ratios of items (iii)–(iv) are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The optimal $A$-term refinement of this raw normal form — obtained by quotienting by the adjacency / chain-collapse ideals ([quotient ideals $I_8$, $I_9$](#def:gs-quotient-ideals-I8-I9)) — is stated separately ([optimal normal form](#thm:optimal-normal-form-valley))." },
  ],
  label: "prop:shell-closure-normal-form",
  title:
    "Hecke normal form of the sequential nuclear build, with a palindromic histogram at A = 4, 6",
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
  lean: {
    ref: "qou:QOU.Archimedean.sequential_build_always_normal_form",
    validation: "not_checked",
  },
  uses: ["prop:skein-polynomial-transfer-matrix"],
});
