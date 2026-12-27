import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:su2-clebsch-gordan",
  title: "The Clebsch--Gordan decomposition for $\\mathrm{SU}(2)$ and its symmetric and alternating parts",
  lean: {
    ref: "qou:QOU.SU2.clebsch_gordan",
    validation: "leanok",
  },
  cites: ["fulton-harris1991"],
  tags: ["clebsch-gordan", "su2", "symmetric-square", "classical", "spin"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Proved for the group $\\mathrm{SU}(2)$ itself, so `provedIn` is removed. `QOU.SU2.clebsch_gordan` states the decomposition for Mathlib's $\\mathrm{SU}(2)$ acting on binary forms, the irreducibility of every $V_j$, and the sign of the swap; the maps come from `Sl2Mod.su2_clebsch_gordan` through `SL2.Integrates.intertwines` (unipotents generate $\\mathrm{SL}_2$). Bean su2p." },
    { kind: "note", date: "2026-12-15", body: "Lean (qou-6fz0, owner card 2026-12-15 \"A: exact, build sl2 layer\"): Sl2Mod.su2_clebsch_gordan states the cited result for sl_2. V_j is the module V(2j) on Fin (2j+1) → R with its integral action (MathlibExt.Sl2Modules). Over any commutative ring in which 1, …, 2(m+n)+2 are units (so over Q, R and C), the explicit map ⊕_{k ≤ min(m,n)} V(m+n−2k) → V(m) ⊗ V(n) is a linear equivalence commuting with e, f and h; it sends the top vector of each summand to the integral highest-weight vector Σ_i (−1)^i (n−k+1)⋯(n−k+i)·(m−i)⋯(m−k+1) v_i ⊗ v_{k−i}. Injectivity uses the distinct Casimir eigenvalues N(N+2); surjectivity is an induction on the weight using the rising-factorial Vandermonde identity. For j = j' the swap acts on the summand V(2m−2k) by (−1)^k with no unit hypothesis, which is the Sym²/Λ² placement. Axioms: propext, Classical.choice, Quot.sound. The SU(2) reading goes through sl_2 C as in the 2026-12-08 note." },
    { kind: "note", date: "2026-12-08", body: "provedIn (result-completeness case c): Fulton–Harris, Lecture 11 (Representations of sl_2 C), §11.2 \"A Little Plethysm\", where tensor products of the irreducibles and their symmetric and exterior squares are decomposed. Section verified against the Springer chapter page and the book's table of contents; no equation or exercise number could be confirmed online, so the locator stays at section level. The source works with sl_2 C; the SU(2) statement follows because SU(2) is simply connected with complexified Lie algebra sl_2 C." },
    { kind: "caveat", date: "2026-12-01", body: "(Resolved 2026-12-15 for the classical statement: lean.ref now points at Sl2Mod.su2_clebsch_gordan.) Lean pending: needs the $\\mathcal{U}_q(\\mathfrak{sl}_2)$ Clebsch--Gordan matrix model (F15). Tracked in bean ry2a." },
    { kind: "note", date: "2026-12-27", body: "Character-level companion: `QOU.CG.clebsch_gordan` (`QOU/BraidsAndKnots/Sl2CharacterClebschGordan.lean`) proves χ_m χ_{m+d} = Σ_{j=0}^{m} χ_{2m+d−2j} in ℤ[T^{±1}], the decomposition at the level of sl₂ characters, from the Weyl character formula (`weyl`). The lean.ref already covers the whole statement and the narrative proof uses highest-weight vectors, so this is a weaker companion and not a second proof (bean qou-6fz0)." },
  ],
});
