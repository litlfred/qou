import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gb-residue-spectral-sum",
  title:
    "Gröbner–Shirshov residue spectral sum for the mass trace",
  lean: {
    ref: "qou:QOU.MassTheory.MarkovTracePoleStructure.gb_residue_spectral_sum_decomposition",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Pole statements proved in the Lean (independent review PR #19532 found claim 1's 'only poles are the four primitive eighth roots of unity, each of order at most n-1', claim 3's 'every cyclotomic pole is simple' and proof Steps 3 and 5 not formalised; same owner tap 2026-12-25 17:31Z). New, ring-first, in MarkovTracePoleStructure.lean: X_pow_four_add_one_eq_cyclotomic (u^4+1 = Φ_8 over ℤ), squarefree_X_pow_four_add_one, roots_X_pow_four_add_one (over any integral domain with 2 ≠ 0 the roots are the primitive eighth roots, nodup), card_roots_X_pow_four_add_one (four, once a primitive eighth root exists), eval_cyc_pow_ne_zero (no pole elsewhere), cyc_pow_factor_at_root ((u^4+1)^m = (u-ζ)^m g with g(ζ) ≠ 0, so pole order ≤ m). They enter gb_residue_spectral_sum_decomposition as a new third conjunct (claim 1) and, with m = 1, a new fifth conjunct (claim 3, simple poles). No ℂ in the Lean: ℂ is an instance of the integral domain L (existence of a primitive eighth root in ℂ is not formalised here). Statement and narrative unchanged. Axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-25", body: "Base change proved, hypothesis narrowed (independent review PR #19521 found that quotTrace_eq assumed the evaluation part of Step 1; same owner tap 2026-12-25 17:31Z, \"Lean takes mass identity as hypothesis\"). New tr_baseChange / markovTrace_baseChange: φ(tr_K(x)) = tr_L(baseMap φ x) for every ring homomorphism φ : K →+* L and every x in the integral Hecke algebra (all braid images), by the coset induction of markovTrace_unique run on the additive integral span (stage T2, no module structure). CategoricalMassMarkovIdentity now holds only the mass identity of prop:categorical-mass-markov, 𝔪 = |∫_A ρ(β)| and ∫_A ρ(β) = tr_M(T_w) for the trace U over L. The third conjunct of gb_residue_spectral_sum_decomposition gives tr_L(baseMap φ x) = φ(tr(x)), 𝔪 = |φ(tr(x))|, and 𝔪 = |P(φu) + A(φu)(φui)^e + B(φu)(φw)^m| for every decomposition of claim 1. L only needs CommRing and Lattice. Claims 1 and 3 unchanged; narrative unchanged. Axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-25", body: "Claim 2 and proof Step 1 now in the Lean (owner card tap 2026-12-25 17:31Z, \"Lean takes mass identity as hypothesis\"; independent review PR #19394 had found them missing). The mass identity of prop:categorical-mass-markov (𝔪 = |∫_A ρ(β)|) and Step 1 (∫_A ρ(β) = tr_M(T_w)) are the fields of the hypothesis structure CategoricalMassMarkovIdentity (a Prop structure, not an axiom); gb_residue_spectral_sum_decomposition gains a third conjunct deriving claim 2 from it along any ring homomorphism into a lattice-ordered ring (mass_eq_abs_partialFraction). Claims 1 and 3 unchanged. Axioms propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"The same principal parts appear as the cyclotomic-root terms of the Mittag-Leffler side of the [Habiro / residue-sum equivalence](#prop:habiro-residue-sum-equivalence).\" The equivalence and its interpretation refer back to this proposition." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"and is not part of the proposition or of its Lean proof.\"" },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Proved in Lean (bean qou-rw26, fill-lean wave): gb_residue_spectral_sum_decomposition in QOU/MassTheory/MarkovTracePoleStructure.lean, for every Markov trace over a commutative ring with q = u^2, u and u^4+1 units and (u^4+1) z = u^6: the cleared form u^e (u^4+1)^m tr = N(u) (markovTrace_cleared), the partial fractions over Z (partialFraction_int: u^e and (u^4+1)^m are coprime and monic in Z[u]) giving tr = P(u) + A(u) u^-e + B(u) (u^4+1)^-m with deg A < e, deg B < 4m (markovTrace_partialFraction), and tr(sigma_1) = u^2 - u^2/(u^4+1) (markovTrace_σ_two). The statement is now phrased by this decomposition; its reading through the principal parts PP_zeta and the explicit residue formula is a paragraph outside the proposition (uniqueness of partial fractions over Q(zeta_8), not in Lean). It had been restated as a conjecture by the result-completeness drain of 2026-12-11 (its Lean was a class field).",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-rw26. The Lean gb_residue_spectral_sum returns a class field of an instance-supplied structure, so the claim is assumed (and its shape differs from the statement); the pole structure and partial fractions are not formalised. The prf: block is kept as a sketch.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Superseded 2026-12-11 (see the first status note). On 2026-12-07 the statement was restated " +
        "through `def:cyclotomic-principal-part`: the earlier form `m = |∫_A T_w(q_0)| + Σ_ℓ r_ℓ` " +
        "contradicted `prop:categorical-mass-markov` unless Σ r_ℓ = 0, so the residue terms sit inside " +
        "the modulus. The statement is now phrased by the integer partial-fraction decomposition, the " +
        "principal-part reading is a paragraph outside the proposition, and the Lean " +
        "(gb_residue_spectral_sum_decomposition) matches it; the class-based sibling file " +
        "gb-residue-spectral-sum.lean is retired to fsh-guts (retired-blocks/mass-archimedean-realisation).",
    },
  ],
  uses: [
    "prop:full-pole-structure-mass-trace",
    "def:cyclotomic-principal-part",
    "meqou-foundations:def:hecke-normal-form",
    "meqou-geometry-and-mass:prop:categorical-mass-markov",
  ],
  proofs: ["prf:gb-residue-spectral-sum"],
  tags: [
    "mass",
    "filtration",
    "groebner-shirshov",
    "residue",
    "spectral-sequence",
    "quantum-dilogarithm",
    "cohomology",
    "partial-fractions",
  ],
});
