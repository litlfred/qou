import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Rank two is cited from prop:fundamental-strand-degree (item 3, degree two, free fibre of finite rank) instead of thm:channel-ranks. The proof does not use it." },
    { kind: "status", date: "2026-12-27", body: "Rank two is proved for a free fibre of finite rank (thm:channel-ranks), so nothing here rests on conj:fibre-rank-naturality, which is retired. Supersedes the 2026-12-06 and 2026-12-07 notes." },
    { kind: "note", date: "2026-12-08", body: "lean.ref now names `su2_emergence_volume_determinant_of_preserves` (same file): over any commutative ring, an endomorphism of R² preserving the volume form ε(v, w) = c(v₀w₁ − v₁w₀), c not a zero divisor, has det = 1 (via `volForm_mulVec`: ε(gv, gw) = det g · ε(v, w)) and lifts to SL(2, R); `gauge_group_special_linear_of_preserves` gives G ⊆ SL(2, R). The statement was narrowed to the preservation hypothesis; that tensor automorphisms preserve ε by naturality is a marked remark. The earlier `su2_emergence_volume_determinant` (det = 1 ⇒ SL(2, ℂ) lift) is kept." },
    { kind: "status", date: "2026-12-07", body: "**Derived given named choice N46** (`conj:fibre-polynomial-growth`, owner card 2026-12-07). Polynomial growth of the fibre ranks gives `n = 2`; at `n = 2`, with the rank-one antisymmetric channel of the volume axiom, the rank-naturality condition holds (Lean `QOU.BraidsAndKnots.FibreRankGrowth.rankNaturality_of_polyBounded`), so the argument here, stated under rank-naturality, applies. Supersedes the 2026-12-06 Conditional note." },
    { kind: "status", date: "2026-12-06", body: "**Conditional on `conj:fibre-rank-naturality`.** The $2\\times 2$ setting takes the rank from `thm:su2-emergence`, hence from the rank-naturality hypothesis. Nothing here is Derived; no instance of the rank-naturality class is asserted for the framework. See litlfred/qou#12554." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `su2_emergence_volume_determinant` proves that a $2 \\times 2$ complex matrix of determinant $1$ lies in $\\mathrm{SL}(2,\\mathbb{C})$; that every tensor automorphism of the fibre functor satisfies $\\det(g_V) = 1$ is a hypothesis and is not formalised." },
  ],
  label: "lem:su2-emergence-volume-determinant",
  lean: { ref: "qou:QOU.StandardModel.su2_emergence_volume_determinant_of_preserves",
    validation: "not_checked",
  },
  title: "Volume constraint forces $\\det(g_V) = 1$",
  tags: ["tannaka-krein", "volume-constraint", "determinant", "sl2"],
  uses: ["def:quantum-observable-universe", "prop:fundamental-strand-degree", "thm:su2-emergence"],
  proofs: ["prf:su2-emergence-volume-determinant"],
});
