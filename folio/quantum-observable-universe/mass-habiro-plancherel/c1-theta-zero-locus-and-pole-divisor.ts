import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:c1-theta-zero-locus-and-pole-divisor",
  lean: {
    ref: "qou:QOU.QBeta.C1Analytic.c1_connection_every_item",
    validation: "validated",
  },
  title:
    "The connection matrix of the ramified binding operator is $p$-elliptic with " +
    "exact theta pole divisor and closed-form cross-ratio",
  cites: ["sauloy2000", "ramis-sauloy-zhang2013"],
  uses: [
    // conj:qdifference-kernel-prolongation-symbol removed (qou-tm3c): the conjecture consumes this block's theta growth, not the reverse.
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Second reading 2026-12-28 (bean qou-elwt): item 4 now names the domain of P and of its periodicity, as in Lean; the word basis-invariant is removed from item 6, since the cross-ratio is unchanged only when each solution is multiplied by a constant." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.QBeta.C1Analytic.c1_connection_every_item (QOU/Transcendental/Nuclear/C1ConnectionAnalyticDischarge/C1ConnectionEveryItem.lean); before, it named connChi_c1ConnMatrix_eq_closedForm only. Items 1 to 6 with the two series, the theta-normalised solutions, both determinants, the meromorphic elliptic connection matrix, the theta form on the whole punctured plane with a pole at every point of its two orbits, and the orders of the cross-ratio at every point of the fundamental annulus. In Lean p = P^2 and q = P^4. Axioms propext, Classical.choice, Quot.sound at most. Issue #21383." },
    { kind: "caveat", date: "2026-11-29", body: "(Superseded 2026-12-28.) The Lean declaration `connChi_c1ConnMatrix_eq_closedForm` proves item 6, the closed form of the connection cross-ratio $\\chi$ away from the zero and pole orbits; items 1–5 (zeros of $\\theta_p$, winding increment, exact zero divisor, analyticity of the canonical solutions, and the pole divisor of $P$) are not formalised by this declaration." },
    {
      kind: "status",
      date: "2026-08-08",
      body:
        "**Created to stop this arc being invisible to the manifest graph** " +
        "(bean qou-c1wr). The C1 connection work — nine scripts in " +
        "computations/qbeta/c3_w2_c1_*.py and three Lean files under " +
        "QOU/QBeta/ — had no content block at all: no `uses[]` edge reached it, " +
        "so nothing in the corpus recorded that it exists or what it is worth. " +
        "This block is that record.\n\n" +
        "**Consumer status — deliberately explicit.** Per bean qou-c1wr, " +
        "NOTHING in the corpus consumes the pole divisor, χ, the closed form, or " +
        "α = t₂/T. The only C1 outputs with a downstream consumer are the " +
        "theta-growth q^{m²/4} and the isoclinicity obstruction, both cited by " +
        "conj:qdifference-kernel-prolongation-symbol. The dependency runs from " +
        "that conjecture to this block, so this block does not list the " +
        "conjecture in `uses[]` (qou-tm3c, 2026-11-20).",
      see: "computations/qbeta/c3_w2_c1_theta_zero_count.py",
    },
    {
      kind: "status",
      date: "2026-08-08",
      body:
        "**The converse zero locus is proved.** `qThetaC_eq_zero_iff` " +
        "(`QOU/Transcendental/Nuclear/C1ThetaZeroLocus.lean`): for w ≠ 0, θ_P(w) = 0 ↔ w ∈ " +
        "−P^{2ℤ}, with `qThetaC_analyticOrderAt_neg_zpow` proving every zero " +
        "simple (`[propext, Classical.choice, Quot.sound]`).",
      see: "folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/C1ThetaZeroLocus.lean",
    },
    {
      kind: "note",
      date: "2026-08-09",
      body:
        "Lean sibling: archimedean specialisation over $\\mathbb{R}$ and " +
        "$\\mathbb{C}$ (AGENTS.md §7c). Both `C1ThetaZeroLocus.lean` and " +
        "`C1ConnectionAnalyticDischarge.lean` are complex analysis end to end " +
        "(`analyticOrderAt`, `circleIntegral`, `TendstoLocallyUniformlyOn`, " +
        "`MeromorphicOn`, maximum modulus on fundamental annuli), with the real " +
        "modulus $P > 1$ (`p = P^2`, $q = P^4 \\in (1, 5)$) supplying convergence " +
        "of $\\theta_P$ and the conjugate-pair window for $(t_1, t_2)$.",
      see: "folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/C1ConnectionAnalyticDischarge.lean",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "**Full complex-analytic discharge completed (`qou-c1ln` Rows 4, 5, 6 — " +
        "zero `sorry`, zero custom axioms).** All remaining computational claims " +
        "in this proposition are now derived in Lean (`[propext, Classical.choice, " +
        "Quot.sound]`):\n\n" +
        "1. **Tier-A multiplicative elliptic rigidity** " +
        "(`QOU/Transcendental/MathlibExt/MultiplicativeEllipticLiouville.lean`): " +
        "`const_of_differentiableOn_compl_zero_mul_periodic`, " +
        "`const_of_differentiableOn_puncturedBall_mul_periodic`, and " +
        "`eq_const_mul_of_same_theta_multiplier_puncturedBall` (contour-residue " +
        "vanishing via `dslope` + removable quotient + maximum modulus on " +
        "compact interior fundamental annuli).\n" +
        "2. **Analytic solutions & non-vanishing Casoratians** " +
        "(`QOU/Transcendental/Nuclear/C1ConnectionAnalyticDischarge.lean`): holomorphy of " +
        "`zeroSideSeries` on `ball 0 1`, entirety of `infSideSeries` on `ℂ`, " +
        "non-resonance of both recursion denominators for `1 < P^4 < 5`, exact " +
        "`SatisfiesRamifiedC1At` solutions `c1ZeroSol` / `c1InfSol`, non-vanishing " +
        "`zeroCasoratianBracket_ne_zero` on `ball 0 (P^2)⁻¹` and " +
        "`infCasoratianBracket_ne_zero_imag`, analytic `c1ConnMatrix_elliptic`, " +
        "and pole-locus completeness `c1ConnEntryModel_analyticAt_off_poles`.\n" +
        "3. **Theta closed form of `P` and `χ`** " +
        "(`c1ConnMatrix_theta_closedForm`, `connChi_c1ConnMatrix_eq_closedForm`, " +
        "`c1ChiClosedForm_fundamental_annulus_order_two`): derives all four " +
        "entries of `P` as exact `qThetaC` quotients up to nonzero row scalars " +
        "`(c₀₀, c₁₀)` fixed across columns by deck parity, cancels them via " +
        "`t₁ t₂ = T^2 p^3` (`t₁/T = p^3/α`, `t₂/T = p^3/ᾱ`) and `qThetaC_three_steps` " +
        "to obtain `χ(z) = θ_P(z/α) θ_P(-z/ᾱ) / [θ_P(-z/α) θ_P(z/ᾱ)]` with `C = 1`, " +
        "and proves exact elliptic order `2` on `P^2 ≤ ‖z‖ ≤ P^4`.\n\n" +
        "**Consumer status unchanged (`qou-c1wr`).** Nothing downstream consumes " +
        "the pole divisor or `χ` closed form; only the theta growth and pure " +
        "isoclinicity feed `conj:qdifference-kernel-prolongation-symbol`.",
      see: "folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/C1ConnectionAnalyticDischarge.lean",
    },
  ],
  tags: [
    "q-difference",
    "theta",
    "connection-matrix",
    "c1",
  ],
});
