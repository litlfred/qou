import { proposition } from "../../schema/builders";

/**
 * Direct axiomatic closed form of the Markov trace for atomic-braid
 * words in H_n(q), bypassing representation theory.
 *
 * The Markov trace tr_M : ⊔_n H_n(q) → ℚ(q) is uniquely determined by:
 *
 *   tr_M(1)            = 1                                    (normalisation)
 *   tr_M(α · σ_n)      = z · tr_M(α)  for α ∈ H_n  ⊂ H_{n+1}  (Markov axiom)
 *   tr_M(α β)          = tr_M(β α)                            (cyclicity)
 *
 * combined with the Hecke quadratic σ_i² = h σ_i + 1 (h = q - q⁻¹)
 * and the braid relations.
 *
 * For the proton's atomic-braid word σ₁⁷ σ₂⁴ ∈ H₃(q), this gives the
 * exact closed form via the Hecke-power recurrence
 *
 *   σ_i^k = a_k(h) σ_i + b_k(h),
 *   a_{k+1} = h a_k + b_k,   b_{k+1} = a_k,   a₀ = 0, b₀ = 1.
 *
 * Markov-trace values on the H₃ basis (axiom-determined):
 *   tr_M(1)          = 1,
 *   tr_M(σ_i)        = z,                  z = q^{3}/(q^{2}+1)   (convention D),
 *   tr_M(σ_1 σ_2)    = z²,
 *   tr_M(σ_1 σ_2 σ_1) = z(1 + h z) = z + h z²,
 *
 * yielding the closed form
 *
 *   tr_M(σ_1^7 σ_2^4)(q) = a_7 a_4 z² + (a_7 b_4 + b_7 a_4) z + b_7 b_4
 *
 * with denominator q^7(q^2+1)^2 after substituting h, z in q — one
 * (q^2+1) per Markov peel, the convention-D signature.
 *
 * Numerical anchor at q_0:
 *   tr_M(σ_1^7 σ_2^4)(q_0) ≈ 1.88432  (char_fast seminormal agrees to 14 digits)
 *   ρ_p^CODATA = (m_p/m_e) / |tr_M(σ_1^7σ_2^4)|(q_0) ≈ 974.44.
 *
 * The 1.63315 / 1124.3 / q^{10}(q+1)^3 this comment carried until
 * 2026-08-23 were convention-C values under a convention-D declaration.
 *
 * This proposition supplies the categorical-mass anchor for
 * `def:atomic-mass-gb-nf` independent of any seminormal/Hoefsmit
 * representation construction, so it cannot fail on σ_2 IndexError-
 * type representation-coding bugs.
 */
export default proposition({
  label: "prop:markov-trace-axiomatic-closed-form",
  title:
    "Direct axiomatic closed form of the Markov trace for atomic-braid words in $H_n(q)$",
  uses: [
    "prop:markov-trace-antipode-polynomial-symmetry",
  ],
  cites: ["jones1987", "kassel1995", "wenzl1988", "kauffman1991"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "lean.ref repointed from markovTraceAxiomaticClosedForm (the three coefficient polynomials only) to markov_trace_axiomatic_closed_form (sibling .lean): on the presented Hecke tower over any commutative ring, the Markov trace towerTr and every normalised linear functional with the Markov axiom take the value a₇a₄z² + (a₇b₄ + b₇a₄)z + b₇b₄ on the proton word (tower indices σ₀⁷σ₁⁴); over a field at h = q − q⁻¹, z = q³/(q²+1) the value is N(q)/(q⁷(q²+1)²) with N an explicit integer polynomial, N(0) = −1, and N(q) = −28 whenever q² = −1. The value at q₀ is an evaluation and is not in Lean. Sorry-free; axioms propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "In convention D (z = q³/(q²+1)) the closed form has denominator q⁷(q²+1)², one q²+1 per Markov peel; at the proton pin tr_M(σ₁⁷σ₂⁴)(q₀) = 1.88431946725498 and ρ_p = 974.44. The seminormal `char_fast` route takes its y_λ from the same three axioms, so its agreement with the closed form (14 digits) checks the arithmetic, not the convention. Solving the Markov weights at this z gives y_{(1³)} = 0, the same fact as the Gram radical in prop:gram-matrix-h3-symbolic.",
      see: "computations/markov/markov_trace_axiomatic_proton.py",
    },
  ],
  computation: {
    engine: "sympy",
    script:
      "computations/markov/markov_trace_atomic_proton_full.py",
    witness: [
      "computations/markov/markov-trace-atomic-proton-full.witness.json",
      "computations/markov/markov-trace-axiomatic-proton.witness.json",
    ],
    status: "verified",
    // status was "verified" until 2026-08-23 without ever having been checked;
    // the cited witness's own `allPassed` was false. It went "failed" when
    // scripts/check-computation-status.py first compared the two, and back to
    // "verified" once the producer was fixed — which took removing assertions,
    // not adding tolerance.
    //
    // The two red assertions (`anti_self_reciprocal`, `symmetric_under_q_inv`)
    // were SPURIOUS on four counts. They cited "§ anti-self-reciprocal" and
    // "§ q-inverse symmetry" of this block, which has neither section. They
    // were computed on σ_1σ_2σ_1, not on the σ_1^7σ_2^4 this block states.
    // Neither property holds, in convention C or D. And they are unsatisfiable
    // as a PAIR whatever the trace: f(1/q) = f(q) together with f(1/q) = -f(q)
    // forces f == 0, yet both carried expected=1.0 — so the witness could not
    // have gone green under any convention or any braid word.
    //
    // The producer now witnesses what the block claims — the σ_1^7σ_2^4 closed
    // form, its exact denominator, its value at q_0, and ρ_p — and reports the
    // q → 1/q ratio as data. It also moved off float64 (it was downcasting
    // q_0 through `float()`).,
    requires: ["sympy"],
  },
  lean: {
    ref: "qou:QOU.BraidKnot.markov_trace_axiomatic_closed_form",
    validation: "not_checked",
  },
  tags: [
    "markov-trace",
    "hecke-quadratic",
    "axiomatic-reduction",
    "closed-form",
    "atomic-braid",
    "proton",
    "categorical-mass-anchor",
  ],
});
