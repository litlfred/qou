import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kl-bar-hecke-anti-involution",
  title: "The bar anti-involution $\\sigma_i \\mapsto \\sigma_i^{-1}$ of the Hecke algebra",
  uses: ["meqou-foundations:def:hecke-normal-form", "meqou-geometry-and-mass:prop:markov-trace-hecke-functional"],
  proofs: ["prf:kl-bar-hecke-anti-involution"],
  lean: { ref: "qou:QOU.Hecke.BarAntiLaurent.kl_bar_hecke_anti_involution" },
  cites: ["kazhdan-lusztig1979"],
  tags: ["frobenius", "antipode", "bar-involution", "hecke-algebra", "markov-trace", "chirality"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Now proved in full (bean qou-kbar). Lean BraidKnotOctonion/BarAntiInvolutionLaurent.lean, `kl_bar_hecke_anti_involution`, states every item for the Hecke algebra over ℤ[q^{±1}]: existence and uniqueness of S (until now cited), the no-go for a linear map, and tr_M(S(x)) = tr_M(x) at q^{-1} for every x (until now claimed on generators only). The general theorems, over any commutative ring with an involution exchanging q and q^{-1}, are in HeckeTemperleyLieb/BarAntiInvolution.lean. Axioms propext, Classical.choice, Quot.sound. The earlier scalar file QOU/MassTheory/KLBarMarkovRingFirst.lean is no longer the reference." },
    { kind: "status", date: "2026-12-15", body: "The parenthesis of ident:frobenius-antipode-unifies-chirality-and-tower, split out as a proposition by the braid-pullback series (brief I; owner \"work newly tractable\", 2026-12-15). Lean: ring-first QOU/MassTheory/KLBarMarkovRingFirst.lean (`hecke_inv_untwisted`, `hecke_inv_bar`, `markov_inv_crossing_bar`, `markov_inv_crossing_q4`, bundled as `kl_bar_hecke_anti_involution`; axioms propext, Classical.choice, Quot.sound); the earlier field version is TwistedFrobeniusHopf/frobenius_antipode_unifies.lean (`no_rlinear_hecke_inv_antihom`, `kl_bar_preserves_hecke_quadratic`, `markovZ_inv_crossing_eq_bar`). Existence of the anti-involution on H_n is cited (Kazhdan–Lusztig bar composed with the reversal anti-involution), not formalised." },
  ],
});
