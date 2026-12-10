import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:content-genfun-palindromic",
  lean: {
    ref: "qou:QOU.Mass.ContentGenfun.C4_palindromic",
  },
  title:
    "The content generating function $C_n(q) = \\sum_\\lambda f^\\lambda q^{\\mathrm{content}(\\lambda)}$ is palindromic and bar-even",
  uses: [
    "prop:binding-period-involution-statistic",
  ],
  cites: ["stanley1999"],
  provedIn: {
    cite: "stanley1999",
    locator:
      "Ch. 7, §7.13, Cor. 7.13.9 (RSK involution count Σ_{λ⊢n} f^λ = I(n)) and §7.2 (conjugate-partition bijection SYT(λ) ↔ SYT(λ') giving f^{λ'} = f^λ and content(λ') = −content(λ))",
  },
  proofs: ["prf:content-genfun-palindromic"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "The RSK involution identity $\\sum_{\\lambda\\vdash n} f^\\lambda = I(n)$ and transposition symmetry $f^{\\lambda'} = f^\\lambda$, $\\mathrm{content}(\\lambda') = -\\mathrm{content}(\\lambda)$ are cited (`provedIn`) to Stanley Ch. 7, Cor. 7.13.9; `AntiInvolutionPalindrome` proves palindromicity from any content-negating involution and `C4_palindromic` checks $n = 4$.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration C4_palindromic proves $C_4(q) = C_4(q^{-1})$ for the $n = 4$ case only; palindromicity for all $n \\ge 1$ and the second-order deviation $C_n(q) - C_n(1) = O((q-1)^2)$ are not formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): which is proved for\nevery $n$ in the library module `AntiInvolutionPalindrome`\n(`palindromic_sum_of_antiInvolution` for the palindromy, and\n`first_moment_zero_of_antiInvolution`, $\\sum_\\lambda f^\\lambda\\,\\mathrm{content}(\\lambda) = 0$,\nfor the vanishing linear term). The Lean sibling here records the fully machine-checked\n$n=4$ instance, $C_4(q) = q^6 + 3q^2 + 2 + 3q^{-2} + q^{-6}$." },
  ],
});
