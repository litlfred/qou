import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:content-genfun-palindromic",
  lean: {
    ref: "qou:QOU.Mass.ContentGenfun.C_palindromic",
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
      "Ch. 7, §7.13 (Symmetry of the RSK algorithm), Cor. 7.13.9: the number of SYT of size n equals the number of involutions of S_n, i.e. C_n(1) = Σ_{λ⊢n} f^λ = I(n). Cited for this identity only; palindromy and bar-evenness are proved in the Lean sibling.",
  },
  tracking: ["qou-16oq"],
  proofs: ["prf:content-genfun-palindromic"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Proved for every $n$ in the Lean sibling over Mathlib `YoungDiagram`s: `content_transpose` ($\\mathrm{content}(\\lambda') = -\\mathrm{content}(\\lambda)$), `numSYT_transpose` ($f^{\\lambda'} = f^\\lambda$, with $f^\\lambda$ the number of standard fillings), `C_palindromic`, `first_moment_zero` and `C_sub_C_one_sq_dvd` ($(q-1)^2 \\mid C_n(q) - C_n(1)$, $q$ a unit of any commutative ring). Only $C_n(1) = I(n)$ (RSK) is cited, `provedIn` Stanley EC2 Cor. 7.13.9 (verified 2026-12-14 against the Ch. 7 text: §7.13 'Symmetry of the RSK algorithm').",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): which is proved for\nevery $n$ in the library module `AntiInvolutionPalindrome`\n(`palindromic_sum_of_antiInvolution` for the palindromy, and\n`first_moment_zero_of_antiInvolution`, $\\sum_\\lambda f^\\lambda\\,\\mathrm{content}(\\lambda) = 0$,\nfor the vanishing linear term). The Lean sibling here records the fully machine-checked\n$n=4$ instance, $C_4(q) = q^6 + 3q^2 + 2 + 3q^{-2} + q^{-6}$." },
  ],
});
