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
  lean: {
    ref: "qou:QOU.SchurWeyl.MarkovWeights.wedderburn_trace_identity_ring",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:hecke-wedderburn-trace-normalisation", "prop:three-parameters-wedderburn", "meqou-foundations:prop:hecke-semisimple-criterion"],
  proofs: ["prf:wedderburn-trace-identity"],
  cites: ["wenzl1988", "jones1987"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Clause (2) no longer asks that every $1 - q^m$ be a unit (owner, 2026-12-23: \"If a proof is over a field, reprove COMMRING r\"): $[2]_q$ and the sums $1 + q^2 + \\cdots + q^{2(k-1)}$, $k \\le n$, are enough, so $q$ may be a root of unity of large order. `lean.ref` is `wedderburn_trace_identity_ring` (`BraidKnotOctonion/WedderburnTraceIdentityRing.lean`). Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "Proved instead of cited (`qou-cw7h`). `QOU.SchurWeyl.MarkovWeights.wedderburn_trace_identity` (`BraidKnotOctonion/SchurTwoBranching.lean`) has the three clauses of the statement: (1) on any split Hecke algebra over a commutative ring, a trace with $\\tau(1) = 1$ is $\\sum y_i \\chi_i$ with $\\sum d_i y_i = 1$ (`SplitTraceWeights.lean`); (2) for $q$ not a root of unity the Markov weights are $s_\\lambda(q, q^{-1})/[2]^n$ and $\\chi^\\lambda(1) = f^\\lambda$; (3) $\\sum f^\\lambda s_\\lambda(q, q^{-1})/[2]^n = 1$ whenever $[2]$ is a unit. The earlier reference took the weights as arbitrary data in its first clause. In clause (2) the hypothesis is that every $1 - q^m$ is a unit (`GenericParameter.GenericUnits`). That the algebra splits as soon as $q^{2k} - 1$ is a unit for $1 \\le k \\le n$ is `SemisimpleCriterion.heckeSplitting`. Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-16",
      body: "Lean (`qou-hqpv`, `qou-pcit`): `QOU.EightfoldWay.wedderburn_markov_trace_normalisation_finite_ring` formalises Wenzl's Wedderburn Markov-trace normalisation at Stage T2 over any `[CommRing R]` (`q * q⁻¹ = 1`), closing the finite-$n$ unit gap noted on 2026-12-15: (i) Wedderburn decomposition equivalence $\\mathrm{tr}_M(1) = 1 \\iff \\sum_\\lambda d_\\lambda y_\\lambda = 1$; (ii) finite-$n$ unit bridge proving `IsUnit (q^2 + 1)` and `IsUnit (1 - q^{2i})` for all $1 \\le i \\le n$ solely from `IsUnit (q - q⁻¹)` and `IsUnit [k]_q` for $2 \\le k \\le n$ (`n ≥ 2`), with zero infinite non-root-of-unity assumption; (iii) identical Convention-D vanishing on every `YoungDiagram` with $\\ell(\\mu) \\ge 3$ (`(2, 0) ∈ μ.cells`); and (iv) exact all-$n$ ballot SYT weighted normalisation $\\sum_{2k \\le n} f^{(n-k, k)} y_{(n-k, k)}(q) = 1$ at $z = q^3/(q^2 + 1)$. `QOU.SchurWeyl.sum_dim_weight_eq_one_ring` (`MarkovNormalisation.lean`) remains the `YoungDiagram`-indexed companion over `[CommRing R]`. Axioms: propext, Classical.choice, Quot.sound.",
    },
    { kind: "status", date: "2026-12-15", body: "`lean.ref` now points at `QOU.SchurWeyl.sum_dim_weight_eq_one` (`lean/BraidKnotOctonion/MarkovNormalisation.lean`): $\\sum_{|\\nu| = n} f^\\nu\\, W_\\nu = 1$ for the Ocneanu weights $W_\\nu$ at $z = q^3/(q^2+1)$, over any field with $q \\neq 0$, $q^2 + 1 \\neq 0$ and $q^2$ not a root of unity. These weights are the Markov-trace coefficients: every Markov trace with parameter $z_D$ is the Ocneanu-weighted seminormal trace (`QOU.SchurWeyl.SeminormalRep.eq_wtrace_of_markov`). The Lean holds in any characteristic, but needs $q^2$ not a root of unity at every order, which is stronger than the statement's $[k]_q \\neq 0$ for $k \\le n$; that finite-$n$ form stays cited. The previous `lean.ref`, `plancherel_via_recipe`, assumed the identity as a class field (independent review 2026-12-15)." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "The Markov-trace normalisation $\\sum_{\\lambda \\vdash n} d_\\lambda y_\\lambda(q) = \\mathrm{tr}_M(1) = 1$ on split semisimple $H_n(q)$ is cited (`provedIn`) to Wenzl §2–§3, Thm. 3.4 (and Jones §5).",
    },
    { kind: "caveat", date: "2026-11-29", body: "(Superseded 2026-12-15.) The Lean declaration plancherel_via_recipe proves the normalisation of the recipe weights s_i/Z for arbitrary data and the existence of a block with d_λy_λ ≠ 0; the identity Σ_λ d_λ y_λ(q) = 1 for the Markov-trace weights of H_n(R, q) is a field of PlancherelViaRecipeContext and is not derived." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "(Superseded 2026-12-15.) **§7c base-ring note (archimedean specialisation).** The Lean " +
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
