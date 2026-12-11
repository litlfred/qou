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
      body: "The RSK involution identity $\\sum_{\\lambda\\vdash n} f^\\lambda = I(n)$ is cited (`provedIn`) to Stanley Ch. 7, Cor. 7.13.9. The transposition symmetry $f^{\\lambda'} = f^\\lambda$, $\\mathrm{content}(\\lambda') = -\\mathrm{content}(\\lambda)$, the palindromy and the bar-even second order are proved in Lean for every $n$ (`content_genfun_palindromic`).",
    },
    { kind: "note", date: "2026-12-11", body: "Formalised for every $n$ (owner ruling 2026-12-11, formalise now). The Lean sibling defines the partitions of $n$ as all Young diagrams with $n$ cells (`shapes`), $f^\\lambda$ as the number of standard Young tableaux (`QOU.Mathlib.numStandardYoungTableaux`) and the content sum, and proves $f^{\\lambda'} = f^\\lambda$ by transposing tableaux (`syt_transpose`) and $\\mathrm{content}(\\lambda') = -\\mathrm{content}(\\lambda)$ (`content_transpose`). `content_genfun_palindromic` gives, for every $n$ and every unit $q$ of a commutative ring, $C_n(q) = C_n(q^{-1})$, $\\sum_\\lambda f^\\lambda\\,\\mathrm{content}(\\lambda) = 0$, and $C_n(q) - C_n(1) = (q-1)^2 g$; `contentGenfun_bar_even_laurent` takes $q = T$ in $\\mathbb{Z}[T^{\\pm 1}]$, so $g$ is a Laurent polynomial. Not formalised: $C_n(1) = I(n)$, which needs RSK (cited to Stanley Cor. 7.13.9; Mathlib has no RSK; bean qou-bjov). The $n = 4$ declarations `C4_palindromic` and `C4_first_moment_zero` are kept." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration C4_palindromic proves $C_4(q) = C_4(q^{-1})$ for the $n = 4$ case only; palindromicity for all $n \\ge 1$ and the second-order deviation $C_n(q) - C_n(1) = O((q-1)^2)$ are not formalised. (Superseded 2026-12-11: see the note of that date.)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): which is proved for\nevery $n$ in the library module `AntiInvolutionPalindrome`\n(`palindromic_sum_of_antiInvolution` for the palindromy, and\n`first_moment_zero_of_antiInvolution`, $\\sum_\\lambda f^\\lambda\\,\\mathrm{content}(\\lambda) = 0$,\nfor the vanishing linear term). The Lean sibling here records the fully machine-checked\n$n=4$ instance, $C_4(q) = q^6 + 3q^2 + 2 + 3q^{-2} + q^{-6}$." },
  ],
});
