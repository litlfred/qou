import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fibre-polynomial-growth",
  renamedFrom: ["conj:fibre-polynomial-growth", "conj:fibre-preserves-fpdim"],
  proofs: ["prf:fibre-polynomial-growth"],
  title: "Polynomial growth of the fibre",
  lean: { ref: "qou:QOU.BraidsAndKnots.FibreCoamenability.fibreRanks_growth_dichotomy", validation: "leanok" },
  uses: ["def:quantum-observable-universe", "prop:fibre-functors-from-forms"],
  cites: ["zhang1998", "kauffman1987", "goodman-delaharpe-jones1989", "kyed2008", "banicavergnioux2009"],
  tags: ["fibre-functor", "growth", "coamenability"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Conjecture made a proposition, with conj:fibre-preserves-fpdim folded in (owner card, 2027-01-01). Items 1 to 3 are `fibreRanks_growth_dichotomy` for every sequence with the rank recurrence and every n >= 2; non-negativity is derived, not assumed. Two inputs are cited and not in Lean: the recurrence from the fibre functor is `fibreRanks_of_clebschGordan` for abstract rank data, and the count m_k = C_k is the literature's.",
    },
    {
      kind: "status",
      date: "2026-12-31",
      body: "Axiom-N0 closure (`QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.axiom_N0_forces_rank_two`, `axiom_N0_five_way_equivalence`, alongside `QOU.BraidsAndKnots.FibreRankGrowth.FibrePolynomialGrowth`): proves unconditionally that Axiom N0 (polynomial growth of the vacuum-algebra fibre ranks) forces `n = 2`, `d_k = k + 1`, Kesten coamenability, FPdim preservation, and two-strand tomographic completeness; removed stale `(named choice N46)` label from reader-facing title and prose.",
    },
    {
      kind: "note",
      date: "2026-12-19",
      body: "**Carrier class.** Owner card answer 2026-12-19 12:25Z, verbatim \"Yes, add the carrier class\" on \"Give named choice N46 a Lean carrier class like rank-naturality?\". lean.ref now names the class `FibrePolynomialGrowth n d` (fields: the Clebsch–Gordan rank recurrence, nonnegativity, polynomial boundedness) in QOU/BraidsAndKnots/FibreRankGrowth.lean, mirroring `RankNaturality`. The class carries the hypotheses, not the conclusion: `FibrePolynomialGrowth.eq_two` derives `n = 2` from `eq_two_of_polyBounded`, and `FibrePolynomialGrowth.rankNaturality` derives rank-naturality. `fibrePolynomialGrowth_two` shows the class is inhabited at n = 2. No instance is asserted for the framework. Sorry-free, axioms propext/Classical.choice/Quot.sound, lean-direct.",
    },
    {
      kind: "status",
      date: "2026-12-17",
      body:
        "**Intrinsic modular-clock / `[Process × Clock]` CSCO tomographic completeness & division-free `SL_3(ℤ[q,q⁻¹])` independence witness (`qou-jenr`, issue #15360, DR-1101).** " +
        "Owner directive 2026-12-17 (\"keep pushing option 4\", Q2 card selection keeping N46 counted at 16 active choices): upgraded monograph statement and proved equivalences to lead with the intrinsic modular gauge character `U_* := E⁻ᵀ E = M_E⁻¹ ∈ Aut^⊗(τ)(R)` (`M_E = E⁻¹ Eᵀ`) and two-strand `[process × clock]` CSCO completeness inside `TL_2(δ) · R[U_* ⊗ U_*]` (`rank ≤ 1 + n(n+1)/2` via Cayley–Hamilton `Sym²(R[U_*])` vs `rank_R τ(V ⊗ V) = n²`, `2n² - (2 + n(n+1)) = (n - 2)(n + 1) ≤ 0 ↔ n = 2`), maximal-torus weight multiplicity-freeness (`unordered_pair_weight_bound`, `opposite_paired_weight_bound`, `maximal_torus_weight_completeness_iff_rank_two`), KMS–Hecke alignment (`kms_hecke_alignment_forces_rank_two`), and the explicit division-free companion witness `E ∈ SL_3(ℤ[q,q⁻¹])` (`rows (0,1,0), (0,0,1), (1,0,q+q⁻¹)`, `Tr(E⁻¹ Eᵀ) = -(q+q⁻¹)`, `d_k = F_{2k+2}`, `rank τ(V_2) = 8 > 5`, fixed vector `M_E(1,1,1)ᵀ = (1,1,1)ᵀ`) formalised over `[CommRing R]` in `QOU/BraidsAndKnots/MaximalTorusWeightCompletenessAndSl3ModularN46.lean`.",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body: "**Coend GK-dimension equivalence & categorical TL separation (`qou-ihvf`).** `QOU/BraidsAndKnots/FibreRankTwoAndE0Closure.lean` (Stage T2, 0 sorry) connects `PolyBounded d` directly to the truncated matrix-coefficient aether coend `C_{a,≤J}` (`thm:aether-as-observer-colimit`): `polyBounded_coendRank_iff_eq_two` proves `PolyBounded (coendRank d) ↔ PolyBounded d ↔ n = 2`, with exact cubic growth `6 · coendRank d J = (J+1)(J+2)(2J+3)` (`GKdim τ(A) = 3`) at `n = 2` vs `4^J ≤ coendRank d J` (`GKdim = ∞`) for `n ≥ 3`, while `axiom5a_exterior_unit_pins_convention_D_and_h3_weights` proves that the categorical Convention-D Markov parameter `z · [2]_q = q^2` and `y_{(1^3)} = 0` in `BraidKnotOctonion/FibreDimensionForcesTL.lean` follow from Axiom 5a (`dim_q Λ^2 V = 1`) alone without needing N46.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "**Named choice N46, adopted, not derived** (owner card answer 17:12Z 2026-12-07, thread 'Narrow the rank-two derivation gap', verbatim \"A: Growth (G) named choice, PR\" on \"Which hypothesis should carry rank two, now that the axioms provably can't?\"). It carries rank two in place of conj:fibre-rank-naturality. The axioms do not force the rank (Bichon fibre functors of every rank n ≥ 2 satisfy them). Lean: QOU/BraidsAndKnots/FibreRankGrowth.lean, sorry-free, axioms propext/Classical.choice/Quot.sound, over ℤ and ℕ, no q and no real numbers. The step from the Clebsch–Gordan rule to the rank recurrence is proved for any isomorphism-invariant, additive, multiplicative rank with rank one on the unit (fibreRanks_of_clebschGordan, rank_two_of_clebschGordan); that a fibre functor gives such a rank is the standard rank of free modules over a nonzero commutative ring, not formalised. N46 implies rank-naturality (rankNaturality_of_polyBounded). Record: docs/audits/2026-12-07-rank-two-gap-growth-route.md.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «; the Lean proof covers that step.»" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"Given N46 the fibre has rank two ([rank two](#prop:transcription-fibre-rank-two)).\" (forward link; prop:transcription-fibre-rank-two item 3 states rank two from polynomial growth.)" },
  ],
});
