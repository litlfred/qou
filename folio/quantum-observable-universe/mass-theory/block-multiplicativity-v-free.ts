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
    "prop:atomic-mass-gb-nf",
    "thm:jones-markov-trace",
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
      date: "2026-12-02",
      body: "Added `[CommRing R]` proofs for the interleaved-versus-grouped scope laws in `QOU.BraidsAndKnots.BlockMultiplicativityVFree` (`block_multiplicativity_interleaved_pn`, `tr_interleaved_sigma01_sq_sub_grouped`, `markov_interleaved_defect_cleared`, and `tr_borromean_core_interleaved_sub_grouped`) and scoped `mass_at_3A_proper.py::per_generator_V_hat_3A` / `interleaved_block_V_hat_3A` under bean `qou-m45w`.",
    },
    {
      kind: "status",
      date: "2026-11-27",
      body: "**Promoted to `proposition` (2026-11-27, PR #9670 and its follow-up).** Under convention D the producer's $\\hat V_g$ is the Markov trace of $\\alpha_g\\sigma_g + \\beta_g$. With that reading the block is proved over a generic ring: `vhat_eq`, `tr_block_word` and `block_multiplicativity_v_free`. The empirical 4-digit table and the Plancherel-weight formula are removed from the statement, because the Plancherel weights do not form a Markov trace. The producer re-buckets interleaved words by generator. That is the scope note in the statement, and it is tracked as bean `qou-m45w`.",
    },
    {
      kind: "status",
      body: "**Conjecture** — empirically verified to 4 digits at $A \\in \\{2, 3\\}$,\nclassical-limit ($q = 1$) proven via Plancherel duality. Lean class\n[`qou:QOU.BraidKnot.BlockMultiplicativityVFree`](https://github.com/litlfred/qou/blob/claude/log-delta-categorical-derivation/folio/quantum-observable-universe/lean/QOU/BraidKnot/BlockMultiplicativityVFree.lean)\naxiomatises the q-deformed identity as a Lean *class hypothesis*\n(`q_schur_duality_holds_at` predicate field, per AGENTS.md §3b-cond)\n— **not a `sorry`**. The file contains 0 sorries; the open\nq-deformation step is encoded as a typeclass constraint that\ndownstream theorems consume via `[Instance]`. Downstream\nconsequences (the closed-form $B^{(1)}_{\\text{dim}}$) are then\nfully verified by Lean modulo this single class-axiomatised\nconjectural input.\n\nFalsifiability: a single H_12 (${}^{4}$He) computation showing $V^{(12)}_g$ on\na proton block differs from $V^{(6)}_g$ on the same proton block by\nmore than $10^{-3}$ at $q_0$ refutes the conjecture. The ${}^{4}$He H_12\ncharacter sum requires $> 12$ GB RAM on commodity hardware and\n~5 minutes; deferred to a Rust geck_pfeiffer kernel port\nor a larger-RAM host.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note — deliberate two-sided placement.** The Lean " +
        "sibling's mathematical content is **already generic**: " +
        "`blockFactorProduct`, `blockFactorProduct_add`, " +
        "`blockFactorProduct_proton` and `blockFactorProduct_neutron` are all " +
        "stated over `{R : Type*} [CommSemiring R]` and closed by `ring` / " +
        "`simp`. The file's single `ℝ` is the empirical ratio check " +
        "`(0.7084 : ℝ) / 0.6005 < 1.2 ∧ (0.7084 : ℝ) / 0.6005 > 1.15` — a " +
        "comparison of **computed V̂ values** against a numeric window, i.e. " +
        "exactly the \"experimental / numerical evaluation\" `ℝ` row of §7c. " +
        "Generic construction plus its numerical realisation, coexisting on " +
        "purpose; the mixed-signal flag records the coexistence rather than a " +
        "misplacement.",
    },
  ],
});
