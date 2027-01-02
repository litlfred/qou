import { proposition } from "../../schema/builders";

/** −2 Σ e_k = H_XXZ − Δ(N−1) − η(σᶻ_1 − σᶻ_N), for every N, over a commutative ring. */
export default proposition({
  label: "prop:temperley-lieb-sum-open-xxz-chain",
  title: "The sum of the Temperley--Lieb generators is the open $\\mathrm{XXZ}$ chain",
  lean: { ref: "qou:QOU.Braiding.XXZChain.temperley_lieb_sum_open_xxz_chain", validation: "leanok" },
  uses: ["prop:aether-massive-regime", "prop:jimbo-braiding-commutes-with-coproducts"],
  cites: ["jones1985", "jimbo1986"],
  proofs: ["prf:temperley-lieb-sum-open-xxz-chain"],
  tags: ["temperley-lieb", "spin-chain", "two-row-markov-trace", "one-dimensional", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/BraidKnotOctonion/XXZChainStatements.lean; no sorry, standard axioms only." },
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "New: the n-site identity of rem:tl-is-the-xxz-chain was checked numerically only (computations/onedim/tl_is_the_xxz_chain_probe.py). Lean BraidKnotOctonion/TemperleyLiebXXZChain.lean, any commutative ring with q·qi = 1: item 1 is tlRep (tlGen_sq, tlGen_adj_up, tlGen_adj_down, tlGen_comm), item 2 is neg_two_sum_tlGen (one bond: neg_two_tlGen), item 3 is xxzOpen_commute_coproducts. The generator is tlGen = q − Ř_k, Ř_k the Jimbo braiding; + is colour 1 and − is colour 0. Axioms: propext, Classical.choice, Quot.sound.",
    },
  ],
});
