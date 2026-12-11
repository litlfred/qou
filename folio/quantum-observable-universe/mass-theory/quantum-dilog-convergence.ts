import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-dilog-convergence",
  title:
    "Convergence of the quantum dilogarithm $\\Phi_q$ on $\\lvert z\\rvert < q$",
  // The proof lives in the library file QuantumDilogPositive.lean (sorry-free);
  // ref the library decl directly — no sibling stub (AGENTS.md no-shadowing).
  lean: {
    ref: "qou:QOU.MassEndomorphism.PhiQConvergence.quantumDilog_converges_pos",
    validation: "not_checked",
  },
  uses: ["conj:quantum-dilogarithm"],
  cites: ["habiro2004cyclotomic"],
  tags: [
    "brane-tower",
    "quantum-dilogarithm",
    "convergence",
    "algebraic-cauchy-limit-half",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "\"Non-zero\" becomes \"positive\" (owner card tap 2026-12-11, verbatim option \"All 9 (Recommended)\"; docs/coordination/owner-rulings.md). lean.ref moves from `quantumDilog_converges_ne_zero` to `QOU.MassEndomorphism.PhiQConvergence.quantumDilog_converges_pos` (module `QOU/Transcendental/MassTheory/PhiQConvergence/QuantumDilogPositive.lean`, sorry-free), which proves exactly `Multipliable` and `0 < ∏'` for $1 < q$, $|z| < q$. The proof now argues positivity: positive factors with summable logarithms, product $= \\exp(\\sum \\log) > 0$. `quantumDilog_converges_ne_zero` is kept." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain 2026-12-11: the statement says the product is non-zero, which Multipliable alone does not give (a real product can converge to 0). New sorry-free Lean QOU.MassEndomorphism.PhiQConvergence.quantumDilog_converges_ne_zero (QuantumDilogTprodNeZero.lean) proves multipliability and a non-zero value; it is now the lean.ref, and the narrative proof gained the non-vanishing paragraph.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body: "**Base ring (§7c) — `ℝ` is load-bearing.** The statements are `Summable` and `Multipliable` for the quantum-dilogarithm factors under `1 < q` and `|z| < q`. Convergence of an infinite product is a topological notion requiring a norm, and both hypotheses are order relations; a generic commutative ring supports none of it.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "`QOU.MassEndomorphism.PhiQConvergence.quantumDilog_multipliable` is proved sorry-free (via `summable_q_inv_geometric`, `quantumDilog_factors_nonzero`, `Real.multipliable_one_add_of_summable`). It is the convergence half of conj:brane-tower-z-habiro. It does not feed the production mass table: conj:mass-endomorphism-tower uses the bounded −Li₂^q form at z = |V̂_i| < 1.",
      see: "docs/audits/2026-06-18-zhabiro-physical-z-pin-and-wiring-verdict.md",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Non-vanishing formalised: `QOU.MassEndomorphism.PhiQConvergence.quantumDilog_converges_pos` proves `Multipliable` and `0 < ∏'` (module `QuantumDilogPositive.lean`; factors positive by `quantumDilog_denom_pos` in `QOU/Core/QuantumDilogDenomPos.lean`, over a strictly ordered commutative ring with `u = q⁻¹`; log-summability from the geometric terms `summable_quantumDilog_terms` via `Real.summable_log_one_add_of_summable`; value `exp(∑ log) > 0` by `Real.rexp_tsum_eq_tprod`). It is a supporting theorem, not the lean.ref: the lean.ref `quantumDilog_converges_ne_zero` proves the statement as it stands (multipliable, value non-zero). This theorem proves more, that the value is positive, so the statement could say \"positive\" (2026-12-11 merge review: offered to the owner). `quantumDilog_multipliable` is kept.",
    },
  ],
});
