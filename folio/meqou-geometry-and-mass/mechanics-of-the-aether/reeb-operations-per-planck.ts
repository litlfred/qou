import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QCalculus.ReebStepCount.reeb_operations_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21259." },
    { kind: "note", date: "2026-12-07", body: "Lean backing repointed from the drifted name QOU.InformationTheory.reeb_operations_per_planck to QOU.Information.reeb_operations_per_planck_count, which proves the statement as the proof argues it over any commutative ring: for q and q − 1 units (over a field, q ≠ 0, 1) and n · ℏ_q = 1 with ℏ_q = (q − 1)q⁻¹, ℏ_q is a unit, n(q − 1) = q and n = q(q − 1)⁻¹ = ℏ_q⁻¹. QOU.Information.reeb_operations_per_planck_real gives 0 < ℏ_q < 1 and n > 1 for real q > 1. That one iteration advances the phase by ℏ_q (the Reeb-time coordinate t = ℏ_q · 𝒯) and executes one R-matrix application and one jet prolongation is the model of the discrete dynamics, taken as the hypothesis n · ℏ_q = 1, not derived." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration reeb_operations_per_planck proves t_P = 1/ℏ_q and 0 < ℏ_q < 1 for real q > 1, but takes n_R = t_P and the single braiding and prolongation step per iteration as fields of ReebOperationsPerPlanckContext; the count of f_q-iterations in one Reeb circuit over k^× ∖ {1} is not derived." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** The Lean sibling's `ReebOperationsContext` " +
        "carries `t_P : ℝ` — the **Planck time** — alongside `q_real`, " +
        "`hbar_q`, `n_R`, and the proof opens with " +
        "`have hq0 : (0 : ℝ) < ctx.q_real := lt_trans one_pos ctx.q_gt_one` " +
        "then `linarith [ctx.q_gt_one]` to get `0 < q - 1` before dividing. A " +
        "time parameter is `ℝ` by meaning (§7c), and the `q_gt_one` ordering " +
        "is what licenses the division by `q - 1` in `t_P = q/(q-1)`. The " +
        "algebraic chain `n_R = t_P = q/(q−1) = 1/ℏ_q` is generic in form, but " +
        "its non-degeneracy here rests on that strict inequality.",
    },
  ],
  label: "prop:reeb-operations-per-planck",
  lean: { ref: "qou:QOU.QCalculus.ReebStepCount.reeb_operations_every_item", validation: "not_checked" },
  title: "Discrete iterations per Reeb circuit",
  tags: [
    "planck-time",
    "reeb-flow",
    "julia-set",
    "discrete-time",
    "information-theory",
  ],
  proofs: ["prf:reeb-operations-per-planck"],
  uses: [
    "def:planck-time",
  ],
});
