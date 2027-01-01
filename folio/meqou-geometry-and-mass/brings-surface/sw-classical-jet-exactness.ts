import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sw-classical-jet-exactness",
  lean: {
    ref: "qou:QOU.Transcendental.BringsSurface.classical_jet_exactness",
  },
  title: "The classical-jet prolongation of $\\lambda_{\\mathrm{SW}}$ is exact for $n \\ge 1$",
  uses: [
    "prop:sw-period-residue-sum",
    "prop:color-elliptic",
  ],
  proofs: ["prf:sw-classical-jet-exactness"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Bean qou-swje: lean.ref is now `classical_jet_exactness`. It proves exactness in the Kähler differentials of the curve, the residues at every Laurent expansion, and the periods over cycles of C¹ paths, so the two notes of 2026-12-11 and 2026-11-29 about unformalised parts no longer apply. The older declarations stay in the sibling Lean file." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11): lean.ref moved to sw_classical_jet_exactness_statement, which states the residue step for an arbitrary local expansion $g$ of $X^{(n-1)}$ (the residue of $d g$ is zero), the vanishing of the residue-sum period, and its difference from $I(m)/m$; the older classical_jet_period_zero modelled $X^{(n)}$ by iterated $t$-derivatives. The curve $\\Sigma$ is now named as $F(X,z) = 0$ of prop:color-elliptic rather than through conj:mi-sw-abelianisation. Vanishing over closed cycles on $\\Sigma$ (Stokes) is argued in the proof, not formalised." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration classical_jet_period_zero proves that a period equal to 2πi times a sum of residues vanishes when every residue is the t⁻¹ coefficient of a positive-order formal jet; the exactness λ_SW^(n) = d(X^(n−1)) on the spectral curve Σ and the vanishing of its integrals over closed cycles are not formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ## Lean structure\n\nThe load-bearing invariant is proved on the formal-residue model over a generic commutative ring: a local Laurent expansion is its coefficient function, the residue is the coefficient of $t^{-1}$, and a termwise derivative has vanishing $t^{-1}$ coefficient (`fresidue_fderiv`). The theorem `classical_jet_period_zero` composes this with the residue-sum shape of [The Seiberg–Witten period is an algebraic residue sum](#prop:sw-period-residue-sum) (taken as an explicit hypothesis, as in the sibling `sw_period_eq_residue_sum`), and `classical_jet_period_ne_lw` concludes against the nonzero classical binding period $I(m)/m$ (involution numbers). The statement is also checked exactly at $z = \\infty$ from the sheet expansions, for jets $n = 1\\ldots4$." },
  ],
});
