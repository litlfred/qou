import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:brane-tower-q-laplacian-decay",
  title:
    "Brane-tower convergence: the q-heat resolvent bounds the $\\hbar_q^{2n}$ tower on every mode",
  lean: { ref: "qou:QOU.Observations.BraneTowerResolvent.brane_tower_q_laplacian_decay", validation: "not_checked" },
  uses: [
    "meqou-foundations:def:q-heat-equation",
    "meqou-foundations:def:q-resolvent",
    "prop:vortex-filament-q-laplacian",
  ],
  tags: [
    "brane-tower",
    "q-laplacian",
    "exponential-decay",
    "geometric-series",
    "non-local-integration",
    "issue-649",
    "established",
  ],
  proofs: ["prf:brane-tower-q-laplacian-decay"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"the [discrete spectrum](#conj:discrete-vortex-spectrum)\" (link to a later chapter; the statement uses only $\\lambda_k^{(q)} \\geq 0$, so the words are kept without the link)." },
    { kind: "status", date: "2026-12-11", body: "The statement now names its inputs (an orthonormal eigenbasis with $\\lambda_k \\geq 0$; the conjectural spectrum is only an instance) and reads the power-series display as the formal expansion of the resolvent (rule 2). lean.ref is the sibling bundle `brane_tower_q_laplacian_decay`, which proves items 1 and 2 in eigenbasis coordinates and item 3 per mode. The all-plus backup form and its $q_0$ numbers are in `rem:brane-tower-q-laplacian-decay-comparison` (rule 3)." },
    {
      kind: "refined-framing",
      date: "2026-12-03",
      body:
        "Restated in resolvent form on owner ruling (decision card, 2026-12-03). The earlier boxed bound " +
        "$|T(\\rho) - \\hbar_q^2\\Delta^{(1)}(\\rho)| \\leq \\hbar_q^4\\|\\rho\\| q^{-2}/(1-q^{-2})$ held on the lowest mode only: " +
        "its proof bounded $k = 1$ and multiplied by $\\|\\rho\\|$. At $q_0$ it fails on mode $k = 2$, and the series with all " +
        "signs positive diverges from $k = 9$ (preregistered check, /mnt/project-files/dispersion-audit). The identification of " +
        "the tower with the resolvent at $s = \\hbar_q^{-2}$ is an input, not derived. The old Lean file " +
        "`QOU.Observations.brane_tower_q_laplacian_decay` derives the old form from a hypothesis that fails for general $\\rho$.",
    },
    {
      kind: "status",
      body: "**Proved modulo one input.** Per mode the statement is the scalar inequalities of `QOU.Observations.BraneTowerResolvent` (sorry-free); Parseval assembles them. The input is that the tower is the q-heat resolvent at $s = \\hbar_q^{-2}$.",
    },
    {
      kind: "note",
      body: "Provides an explicit absolute-convergence bound for the brane-tower integration, tightening the linkage between exponential decay of the q-Laplacian eigenfunctions and the physical justification for non-local integration.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "`brane_tower_q_laplacian_decay.lean` is genuinely analytic: it " +
        "imports `Mathlib.Analysis.SpecificLimits.Basic` and **derives its " +
        "closed form by summing an infinite series** " +
        "(`tsum_geometric_of_lt_one` on `∑' k, M·r^(k+1)`), with `rho_L2 : ℝ` " +
        "the L² norm of the Reeb-bundle density. Convergence of a `tsum` and " +
        "an L² norm are archimedean, so the block sits on the archimedean " +
        "side of the §7c wall by construction. The Lean file's own field " +
        "docstring already says so; this note puts it where the checker reads " +
        "it.",
    },
  ],
});
