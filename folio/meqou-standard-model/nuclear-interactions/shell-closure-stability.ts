import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shell-closure-stability",
  title:
    "Shell closure stability: monotone stability index and tight dual blocks at closures",
  lean: {
    ref: "qou:QOU.BraidKnot.shell_closure_stability_statement",
    validation: "trivial",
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
    { kind: "caveat", date: "2026-12-29", body: "The Lean `shell_closure_stability_statement` is short: claim 1 applies `dual_lift_le_optimum`, which plugs the zero-extended feasible multiplier into the optimality hypothesis `hopt`, and claim 2 is four `linarith` steps on the stated increment inequalities. The monotonicity of the Frobenius stability index along the actual dressing chain is not derived; cost splitting, block domination and optimality are hypotheses. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    { kind: "status", date: "2026-12-11", body: "Fix round after independent review rv-vol56 (standing rule 2): the cost-splitting / old-constraint-persistence hypothesis, which the Lean dual_lift_le_optimum uses through one block-indexed predicate ok shared by both steps (hold: old blocks satisfy the same ok at the new step), is now stated in claim 1 next to block domination. Lean unchanged apart from the docstring." },
    { kind: "status", date: "2026-12-11", body: "lean.ref is now shell_closure_stability_statement: the dual-lift argument of claim 1 (dual_lift_le_optimum, block domination as an explicit hypothesis, no class field carrying the conclusion) and the marginal-peak algebra of claim 2. Claim 3 (tight blocks at closures, which restates the multiplicity hypothesis) and the strong-duality primal reading move to rem:shell-closure-tight-blocks (standing rule 3). The 2026-11-29 caveat is superseded." },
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
