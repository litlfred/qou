import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:volume-from-rigidity",
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "The condition on the channel ranks stays a hypothesis of item 2. For the fundamental object of a quantum observable universe it is proved (thm:channel-ranks), so the lemma no longer rests on conj:fibre-rank-naturality, which is retired. The Lean reference is unchanged. Supersedes the 2026-12-06 and 2026-12-07 notes." },
    { kind: "status", date: "2026-12-18", body: "lean.ref re-pointed to QOU.volume_from_rigidity_conditional (the sibling .lean), whose hypotheses match the statement (RankNaturality n s 1). Earlier (2026-12-08): lean.ref upgraded to QOU.BraidsAndKnots.FibreRankGrowth.volume_from_rigidity_of_growth (QOU/BraidsAndKnots/FibreRankGrowthDischarge.lean, Stage T2 over [CommRing R], zero Matrix/Invertible), discharging the rank-count hypothesis directly from named choice N46 (PolyBounded Clebsch–Gordan fibre ranks) alongside alternating skew pairings when 2 is regular in R." },
    { kind: "note", date: "2026-12-08", body: "Statement narrowed to the two facts `volume_from_rigidity_conditional` proves: (1) with 2 invertible, a skew bilinear pairing on an R-module is alternating (`alternating_of_skew`); (2) under `RankNaturality n s 1`, n = 2. The factorisation through Λ²V in a rigid monoidal category, ε being an isomorphism, and the identification of n with rank V are a marked remark. Stating the link over a free module with finrank n and ε : Λ²M ≅ R was not attempted: the pinned Mathlib has no basis or finrank for exteriorPower." },
    { kind: "status", date: "2026-12-07", body: "**Derived given named choice N46** (`conj:fibre-polynomial-growth`, owner card 2026-12-07). Polynomial growth of the fibre ranks gives `n = 2`; at `n = 2`, with the rank-one antisymmetric channel of the volume axiom, the rank-naturality condition holds (Lean `QOU.BraidsAndKnots.FibreRankGrowth.rankNaturality_of_polyBounded`), so the argument here, stated under rank-naturality, applies. Supersedes the 2026-12-06 Conditional note." },
    { kind: "status", date: "2026-12-06", body: "**Conditional on `conj:fibre-rank-naturality`.** The step from `rank(Λ²V) = 1` to `rank(V) = 2` uses the classical count `C(n,2)`, which holds on a fibre whose braiding channel ranks match those of a symmetry. The Lean theorem `volume_from_rigidity_of_rankNaturality` carries this as the class hypothesis `RankNaturality n s 1`; no instance is asserted for the framework. Nothing here is Derived. See litlfred/qou#12554." },
    { kind: "caveat", date: "2026-11-29", body: "(Partly resolved 2026-12-07: alternating_of_skew now proves that the skew pairing factors through Λ²V; the rank step stays conditional.) The Lean declaration volume_from_rigidity derives rank V = 2 from C(rank V, 2) = 1, a field of SymplecticSelfDualContext; the factorisation of the volume form through Λ²V ≅ 𝟙 in a rigid monoidal category is not formalised." },
  ],
  lean: { ref: "qou:QOU.volume_from_rigidity_conditional",
    validation: "not_checked",
  },
  title: "Skew pairings are alternating; antisymmetric rank one forces rank two",
  uses: ["def:quantum-observable-universe", "thm:channel-ranks", "conj:fibre-polynomial-growth"],
  proofs: ["prf:volume-from-rigidity"],
  examples: ["ex:frobenius-su2", "ex:dagger-su2", "ex:su2-volume-from-rigidity", "rem:spin-half-representation"],
  tags: ["category-theory", "volume"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/volume-from-rigidity-0.svg", blockIndex: 0, hash: "e112e206bddc" },
  ],

});
