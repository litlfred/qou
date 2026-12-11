import { proposition } from "../../schema/builders";

/**
 * Wedderburn trace identity: the Markov trace of the identity is unit,
 * Σ_λ d_λ · y_λ(q) = 1 — the normalization that partitions the total
 * Markov weight among the Wedderburn blocks.
 */
export default proposition({
  label: "prop:wedderburn-trace-identity",
  title: "Markov-trace normalization for $H_n(q)$",
  tags: [
    "wedderburn",
    "markov-trace",
    "plancherel",
    "normalization",
    "hecke-algebra",
    "partition",
  ],
  lean: { ref: "qou:QOU.BraidsAndKnots.wedderburn_trace_identity_of_wenzl",
    validation: "not_checked",
  },
  uses: ["prop:three-parameters-wedderburn"],
  cites: ["wenzl1988", "jones1987"],
  provedIn: {
    cite: "wenzl1988",
    locator:
      "§2–§3, Thm. 3.4 (Wedderburn decomposition tr_M = Σ_{λ⊢n} y_λ χ^λ of the normalised Markov trace on semisimple H_n(q), giving 1 = tr_M(1) = Σ_{λ⊢n} d_λ y_λ(q); see also jones1987, §5)",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Lean ref repointed to `QOU.BraidsAndKnots.wedderburn_trace_identity_of_wenzl` (`mass-theory/y-lambda-recipe-from-partition.lean`, sorry-free, any field): under the hypothesis class `WenzlRecipeSpec` (Wenzl's identification of the Jones–Markov coefficient $y_\\lambda$ with the recipe $s_\\lambda / Z_n$; cited, no instance) and $Z_n(q) \\neq 0$, it proves $\\sum_{\\lambda \\vdash n} f^\\lambda\\, y_\\lambda(q) = 1$ over the genuine partitions `partitionsOf n`, via `y_lambda_recipe_correct` and `plancherel_via_recipe`. The decomposition $\\mathrm{tr}_M = \\sum y_\\lambda \\chi^\\lambda$ on $H_n(R, q)$ itself is cited (`provedIn`), not formalised. The earlier ref `QOU.BraidsAndKnots.PlancherelViaRecipe.plancherel_via_recipe` (arbitrary data) is kept.",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body: "The Markov-trace normalisation $\\sum_{\\lambda \\vdash n} d_\\lambda y_\\lambda(q) = \\mathrm{tr}_M(1) = 1$ on split semisimple $H_n(q)$ is cited (`provedIn`) to Wenzl §2–§3, Thm. 3.4 (and Jones §5).",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration plancherel_via_recipe proves the normalisation of the recipe weights s_i/Z for arbitrary data and the existence of a block with d_λy_λ ≠ 0; the identity Σ_λ d_λ y_λ(q) = 1 for the Markov-trace weights of H_n(R, q) is a field of PlancherelViaRecipeContext and is not derived." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** The Lean " +
        "`PlancherelViaRecipe` states the Markov-trace normalisation " +
        "`Σ_λ d_λ y_λ(q) = 1` over `ℝ`, evaluated at the substrate anchor. " +
        "Separately (not a base-ring issue): the current declaration is a " +
        "placeholder concluding `(1 : ℝ) = 1` rather than the displayed sum, " +
        "tracked in `docs/audits/lean-vacuity-review-ledger.json`.",
    },
    {
      kind: "refined-framing",
      date: "2026-06-29",
      body:
        "Restated from the earlier (false) claim `Σ_λ dim_q(λ)² = [n]_q!` to the " +
        "Markov-trace normalization `Σ_λ d_λ·y_λ(q) = 1`. The old sum identity does " +
        "not hold at generic q (disproved n=2..5; `Σ dim_q² = 2 ≠ q+1 = [2]_q!`), and " +
        "its `.md` table even wrote the inconsistent `1+1=2.230` — see " +
        "`docs/audits/2026-06-29-wedderburn-trace-identity-false-at-generic-q.md`. The " +
        "consumers (Wigner coefficient, descent, shadow prices) only ever used `[n]_q!` " +
        "as a Hecke-level scale (computed directly as the q-factorial) and the per-block " +
        "ratio `dim_q²/[n]_q!`, plus the genuine Markov normalization here; nothing " +
        "depended on the false sum equality, so the restatement leaves every mass/binding " +
        "number unchanged. lean.ref repointed from the false sorry'd " +
        "`QOU.BraidKnot.wedderburn_trace_identity` to the true `plancherel_via_recipe`.",
    },
  ],
});
