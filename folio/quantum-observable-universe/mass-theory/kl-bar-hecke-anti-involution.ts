import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kl-bar-hecke-anti-involution",
  title: "The bar anti-involution $\\sigma_i \\mapsto \\sigma_i^{-1}$ of the Hecke algebra",
  uses: ["def:hecke-normal-form", "prop:markov-trace-hecke-functional"],
  proofs: ["prf:kl-bar-hecke-anti-involution"],
  lean: { ref: "qou:QOU.MassTheory.KLBarMarkovRingFirst.kl_bar_hecke_anti_involution" },
  cites: ["kazhdan-lusztig1979", "kassel1995"],
  tags: ["frobenius", "antipode", "bar-involution", "hecke-algebra", "markov-trace", "chirality"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "The parenthesis of ident:frobenius-antipode-unifies-chirality-and-tower, split out as a proposition by the braid-pullback series (brief I; owner \"work newly tractable\", 2026-12-15). Lean: ring-first QOU/MassTheory/KLBarMarkovRingFirst.lean (`hecke_inv_untwisted`, `hecke_inv_bar`, `markov_inv_crossing_bar`, `markov_inv_crossing_q4`, bundled as `kl_bar_hecke_anti_involution`; axioms propext, Classical.choice, Quot.sound); the earlier field version is TwistedFrobeniusHopf/frobenius_antipode_unifies.lean (`no_rlinear_hecke_inv_antihom`, `kl_bar_preserves_hecke_quadratic`, `markovZ_inv_crossing_eq_bar`). Existence of the anti-involution on H_n is cited (Kazhdan–Lusztig bar composed with the reversal anti-involution), not formalised." },
  ],
});
