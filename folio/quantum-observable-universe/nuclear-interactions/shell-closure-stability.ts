import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shell-closure-stability",
  title:
    "Shell closure stability: monotone stability index and tight dual blocks at closures",
  lean: {
    ref: "qou:QOU.BraidKnot.shell_closure_terminality",
    validation: "leanok",
  },
  uses: ["def:dressed-particle", "prop:confinement-topological", "prop:confinement-sdp"],
  computation: {
    engine: "mpmath",
    script: "computations/sigma_f_electron_shell_chain.py",
    witness: "computations/sigma-f-electron-shell-chain.witness.json",
    status: "verified",
  },
  tags: [
    "stability",
    "shell-closure",
    "terminal-object",
    "frobenius-stability",
    "multi-operator-binding",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Made conditional (owner card 2026-12-11, \"Apply all\"): claims 1 and 3 now assume the shadow-price inequality u0*(before) <= u0*(after), the field dual_lift_shadow_le of the Lean class ShellClosureMonotone; block domination is stated as a sufficient condition for it, which is argued in the proof but not formalised.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration shell_closure_terminality proves the stability inequalities from the hypotheses ShellClosureMonotone and NobleGasMultiOperator, which encode them; the monotonicity of the Frobenius stability index along the dressing chain is not formalised." },
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Formalisation & QA drain (`12zf`, `qou-s028`): removed the vacuous " +
        "`isOneStepDressing D D` instance and replaced the self-assuming " +
        "`ShellClosureMonotone` projection in " +
        "`QOU/BraidsAndKnots/ShellClosureStability.lean` with an explicit " +
        "dual-lift shadow-price witness (`σ_F = n_target · u₀*`, `0 ≤ n_target`, " +
        "`u0Prev ≤ u0Next`), adding ordered-group block-domination lemmas " +
        "(`dualLift_zero_multiplier_iff`, `dualLift_positive_multiplier_tightens`), " +
        "marginal-peak compatibility (`marginalPeak_compatible_with_monotone`), " +
        "and the multi-block energetic barrier (`shell_closure_terminality_barrier`).",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` (`shellClosureMonotone_always`) shows `local instance : LE R_q := ⟨fun _ _ => True⟩` makes `ShellClosureMonotone` hold trivially for all `(D_prev, D, q)`. Fixed 2026-09-02 (`ℝ`-valued `sigma`) and 2026-11-28 (dual-lift factorisation).",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
  ],
});
