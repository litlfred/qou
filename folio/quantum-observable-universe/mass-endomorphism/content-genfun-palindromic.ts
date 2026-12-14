import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:content-genfun-palindromic",
  lean: {
    ref: "qou:QOU.Mass.ContentGenfun.content_genfun_palindromic",
  },
  title:
    "The content generating function $C_n(q) = \\sum_\\lambda f^\\lambda q^{\\mathrm{content}(\\lambda)}$ is palindromic and bar-even",
  uses: [
    "prop:binding-period-involution-statistic",
  ],
  cites: ["stanley1999"],
  proofs: ["prf:content-genfun-palindromic"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Proved for every $n$ in the Lean sibling over Mathlib `YoungDiagram`s, with no citation left: `content_genfun_palindromic` bundles `C_palindromic`, `first_moment_zero`, `C_sub_C_one_sq_dvd` and `C_one` ($C_n(1) = I(n)$, the number of `σ : Equiv.Perm (Fin n)` with `σ * σ = 1`). `C_one` is proved without RSK: both sides satisfy $a(n+2) = a(n+1) + (n+1)a(n)$, $a(0)=a(1)=1$ (`numInvolutions_succ_succ`; `totalSYT_succ_succ` from the branching rule `numSYT_branch` and the up-down relation `card_addRows`, `up_down_ne`, `sum_up_numSYT`). Axioms: propext, Classical.choice, Quot.sound. Stanley EC2 Cor. 7.13.9 stays in `cites` as the classical source of the identity.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): which is proved for\nevery $n$ in the library module `AntiInvolutionPalindrome`\n(`palindromic_sum_of_antiInvolution` for the palindromy, and\n`first_moment_zero_of_antiInvolution`, $\\sum_\\lambda f^\\lambda\\,\\mathrm{content}(\\lambda) = 0$,\nfor the vanishing linear term). The Lean sibling here records the fully machine-checked\n$n=4$ instance, $C_4(q) = q^6 + 3q^2 + 2 + 3q^{-2} + q^{-6}$." },
  ],
});
