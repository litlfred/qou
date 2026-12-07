import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:volume-from-rigidity",
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". lean.ref now points at QOU.BraidsAndKnots.FibreRankGrowth.volume_from_rigidity_of_growth (QOU/BraidsAndKnots/FibreRankGrowthDischarge.lean): a skew pairing is alternating, and N46 gives n = 2 ∧ C(n,2) = 1, with no RankNaturality instance. symplecticSelfDualContextOfGrowth builds SymplecticSelfDualContext with exterior_rank_eq_one proved from N46. Sorry-free; #print axioms gives propext, Classical.choice, Quot.sound; compiled lean-direct 2026-12-07. Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix L1." },
    { kind: "status", date: "2026-12-07", body: "**Derived given named choice N46** (`conj:fibre-polynomial-growth`, owner card 2026-12-07). Polynomial growth of the fibre ranks gives `n = 2`; at `n = 2`, with the rank-one antisymmetric channel of the volume axiom, the rank-naturality condition holds (Lean `QOU.BraidsAndKnots.FibreRankGrowth.rankNaturality_of_polyBounded`), so the argument here, stated under rank-naturality, applies. Supersedes the 2026-12-06 Conditional note." },
    { kind: "status", date: "2026-12-06", body: "**Conditional on `conj:fibre-rank-naturality`.** The step from `rank(Λ²V) = 1` to `rank(V) = 2` uses the classical count `C(n,2)`, which holds on a fibre whose braiding channel ranks match those of a symmetry. The Lean theorem `volume_from_rigidity_of_rankNaturality` carries this as the class hypothesis `RankNaturality n s 1`; no instance is asserted for the framework. Nothing here is Derived. See litlfred/qou#12554." },
    { kind: "caveat", date: "2026-11-29", body: "(Partly resolved 2026-12-07: alternating_of_skew now proves that the skew pairing factors through Λ²V; the rank step stays conditional.) The Lean declaration volume_from_rigidity derives rank V = 2 from C(rank V, 2) = 1, a field of SymplecticSelfDualContext; the factorisation of the volume form through Λ²V ≅ 𝟙 in a rigid monoidal category is not formalised." },
  ],
  lean: { ref: "qou:QOU.BraidsAndKnots.FibreRankGrowth.volume_from_rigidity_of_growth",
    validation: "not_checked",
  },
  title: "Volume form from rigidity and symplectic self-duality",
  uses: ["def:quantum-observable-universe", "conj:fibre-rank-naturality", "conj:fibre-polynomial-growth"],
  proofs: ["prf:volume-from-rigidity"],
  examples: ["ex:frobenius-su2", "ex:dagger-su2", "ex:su2-volume-from-rigidity", "rem:spin-half-representation"],
  tags: ["category-theory", "volume"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/volume-from-rigidity-0.svg", blockIndex: 0, hash: "e112e206bddc" },
  ],

});
