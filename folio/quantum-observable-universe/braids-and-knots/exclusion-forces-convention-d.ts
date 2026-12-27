import { remark } from "../../schema/builders";

export default remark({
  label: "rem:exclusion-forces-convention-d",
  title:
    "On the exclusion state space the Markov move forces the production trace",
  interprets: "rem:tl-is-the-xxz-chain",
  uses: ["rem:tl-is-the-xxz-chain"],
  cites: ["bufetov2020", "jones1985", "jimbo1986"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.HeckeASEP.markovPartialTrace_scalar_iff",
  },
  computation: {
    script: "computations/asep_hecke_probe.py",
    engine: "sympy",
    status: "verified",
  },
  tags: [
    "exclusion-process",
    "two-row-markov-trace",
    "markov-trace",
    "spatially-one-dimensional",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-30", body: "Added on the owner's card choice 'Add the remark (Recommended)' (bean qou-asp1, epic qou-asep, PR #10498). Audit: docs/audits/2026-11-30-asep-hecke-exploration.md. Sufficiency of the weight (1, q^2) at every level was already proved in BraidKnotOctonion/TensorMarkovModel.lean (trace_markov); this remark adds the converse and the stochastic reading." },
    { kind: "note", date: "2026-11-30", body: "Built on later the same day. (1) The exact identity −Li₂^q(−x) = h·ln Ξ, Ξ the blocking-measure grand partition function of the half-line exclusion gas (audit R4; the physical reading is recorded as a conjecture). (2) The half-line gas identities in Lean, `QOU/MassTheory/MTower/SuqHaar.lean`: `gas_site_shift` (the q-difference of the product is the one-site shift, audit R3) and `gas_particle_hole` (particle–hole inversion of the product), used by M_tower front F10. (3) The Temperley–Lieb Bratteli walk, `prop:tl-bratteli-walk` (PR #10534, open at the time of writing), whose down-step probability tends to 1/(1 + q²), the hole weight of the exclusion site measure (1, q²); Lean `QOU.Core.QStepIdentities.p_down_rate`." },
    { kind: "caveat", date: "2026-11-30", body: "Base ring: `HeckeASEP.lean` is stated over a field (`variable {K : Type*} [Field K]`; the statements use q⁻¹ and division by q² + 1). A restatement over a commutative ring with q and q² + 1 units is possible but not cheap, so the file is listed for the base-ring ratchet rather than changed here." },
    { kind: "note", date: "2026-12-27", body: "Lean for the m-state scope item: `QOU/BraidsAndKnots/HeckeASEPMultiState.lean` (namespace `QOU.BraidsAndKnots.HeckeASEP`), over a commutative ring with q a unit. `weights_forced`: with m local states, the partial trace is a scalar iff the weights are q^{2k} t₀; `markov_value`: then s·[m]_q = q^m·Σ t, so z_m = q^m/[m]_q; `markov_value_two` is m = 2, z = q³/(q² + 1). `cross_hecke` and `cross_braid` give the Hecke and braid relations for any linearly ordered set of states. `blocking_stationary` is about the blocking measure on n + 1 sites with reflecting ends, not the product measures on a ring of the second reading. These are checks A1, A6b and A3 of computations/asep_hecke_probe.py." },
  ],
});
