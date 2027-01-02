import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:block-multiplicativity-v-free",
  title:
    "Block-multiplicativity of per-generator $\\hat{V}$ on the disjoint Hecke product",
  lean: {
    ref: "qou:QOU.BraidKnot.block_multiplicativity_v_free",
    validation: "leanok",
  },
  uses: [
    // broken-ref removed (Phase 7): def:ew-interface-knot
    "def:atomic-mass-gb-nf",
    "meqou-foundations:thm:markov-trace-ring-level",
    "prop:writhe-normalised-markov-invariance",
  ],
  proofs: ["prf:block-multiplicativity-v-free"],
  computation: {
    engine: "python",
    script:
      "computations/binding_block_multiplicative.py",
    witness:
      "computations/binding-block-multiplicative.witness.json",
    status: "verified",
  },
  tags: [
    "wedderburn",
    "block-multiplicativity",
    "disjoint-hecke-product",
    "constituent-vacuum",
    "interface-knot",
    "scaling",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Lean ([CommRing R]) for the interleaved-versus-grouped scope laws in `QOU.BraidsAndKnots.BlockMultiplicativityVFree`: `block_multiplicativity_interleaved_pn`, `tr_interleaved_sigma01_sq_sub_grouped`, `markov_interleaved_defect_cleared`, `tr_borromean_core_interleaved_sub_grouped`. The producer functions `mass_at_3A_proper.py::per_generator_V_hat_3A` / `interleaved_block_V_hat_3A` re-bucket interleaved words by generator; that is the scope note in the statement.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "With the producer's V̂_g read as the Markov trace of α_gσ_g + β_g (convention D), the block is proved over a generic ring: `vhat_eq`, `tr_block_word`, `block_multiplicativity_v_free`. Plancherel weights do not form a Markov trace, so they do not enter the statement.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body: "**§7c base-ring note — deliberate two-sided placement.** The Lean sibling's mathematical content is **already generic**: `blockFactorProduct`, `blockFactorProduct_add`, `blockFactorProduct_proton` and `blockFactorProduct_neutron` are all stated over `{R : Type*} [CommSemiring R]` and closed by `ring` / `simp`. The file's single `ℝ` is the empirical ratio check `(0.7084 : ℝ) / 0.6005 < 1.2 ∧ (0.7084 : ℝ) / 0.6005 > 1.15` — a comparison of **computed V̂ values** against a numeric window, i.e. exactly the \"experimental / numerical evaluation\" `ℝ` row of §7c. Generic construction plus its numerical realisation, coexisting on purpose; the mixed-signal flag records the coexistence rather than a misplacement.",
    },
  ],
});
