import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-halves-structural-factor",
  lean: {
    ref: "qou:QOU.BraidKnot.ThreeHalvesStructuralFactor.three_halves_factor_eq_q_brackets",
    validation: "not_checked",
  },
  title:
    "Lepton-tower structural identities: $(3+h^2)/(2+h^2) = [3]_q[2]_q/[4]_q$ and $[6]_q = [2]_q[3]_q(1+h^2)$",
  uses: [],
  proofs: ["prf:three-halves-structural-factor"],
  cites: ["codata2022"],
  authorNotes: [
    { kind: "note", date: "2026-11-30", body: "Removed `ident:lepton-bring-surface-h3-3channel` (now ident:lepton-bring-surface-h3-3channel) from `uses[]`: the five identities are statements about q-integers, proved in Lean over a generic commutative ring, and do not use the lepton evaluation. That block became a conjecture on 2026-11-30 under the owner's honesty ruling; the edge was a citation, not a premise (qou-lean-rules §3b). Front F9." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ## Lean\n\nAll five identities are proved in\n[`three-halves-structural-factor.lean`](three-halves-structural-factor.lean)\nover a generic commutative ring `[CommRing R]` with the modulus carried\nas a unit `q : Units R`, each by a single `linear_combination` against\n`↑q * ↑q⁻¹ = 1` — no `field_simp`, no division, no ordering. A field is\nused only in the `RatioForm` section, where the two quotient\npresentations are recovered from the cross-multiplied identities by\n`div_eq_div_iff`. Generic-ring proofs apply at the substrate\n$q_0 \\approx 1.110$ by specialisation; numerical cross-checks at\n50-dps mpmath verify each identity to $\\leq 10^{-40}$ in the\n[`tau-amphichiral-sdp-probe.witness.json`](../../../computations/probes/tau-amphichiral-sdp-probe.witness.json)\nwitness (assertions `lean_three_plus_h_sq_eq_bracket3`,\n`lean_two_plus_h_sq_times_bracket2_eq_bracket4`,\n`lean_bracket6_eq_bracket2_bracket3_times_one_plus_h_sq`)." },
    {
      kind: "status",
      date: "2026-05-25",
      body:
        "**proposition (sorry-free).** Five algebraic identities in h = q − q⁻¹ " +
        "and the symmetric q-integers [n]_q, all proved via `field_simp; ring`. " +
        "Muon set (PR #1127): three_plus_h_sq_eq_bracket3, " +
        "two_plus_h_sq_times_bracket2_eq_bracket4, three_halves_factor_eq_q_brackets. " +
        "Tau set (PR #1253): bracket6_eq_bracket2_bracket3_times_one_plus_h_sq, " +
        "bracket5_bracket3_div_bracket6. Numerically cross-checked at canonical " +
        "q_0 to ≤ 1e-40 via `tau_amphichiral_sdp_probe.py` witness (3 of 4 " +
        "assertions). Consumed (by docstring narrative) from " +
        "`conj-lepton-tower-h-n-plus-1-branching.lean`.",
    },
    {
      kind: "refined-framing",
      date: "2026-08-09",
      body:
        "**Base ring minimised (AGENTS.md §7c).** The five identities were " +
        "restated from `[Field R]` + `field_simp` to a generic " +
        "`[CommRing R]` with the modulus carried as a unit `q : Units R`, so " +
        "`↑q⁻¹` is a `Units` coercion rather than a ring inverse. They are " +
        "Laurent identities in ℤ[q, q⁻¹]: each proof is now one " +
        "`linear_combination` against `↑q * ↑q⁻¹ = 1`, valid in every " +
        "characteristic with no ordering and no division. The two headline " +
        "quotient presentations are the only declarations that still need a " +
        "field — a quotient requires division — and they now live in a " +
        "`RatioForm` section, derived from the cross-multiplied identities " +
        "`three_halves_factor_cross_mul` / `bracket5_bracket3_cross_mul` by " +
        "`div_eq_div_iff`. No statement was weakened: the cross-multiplied " +
        "forms hold with no non-vanishing hypotheses at all, and " +
        "`heckeH_mk0` records the bridge from the earlier " +
        "`(q : K) (hq : q ≠ 0)` presentation via `Units.mk0`.",
    },
  ],
  tags: [
    "lepton",
    "mass-tower",
    "q-bracket",
    "structural-identity",
    "phase-3",
    "lean-proved",
  ],
});
