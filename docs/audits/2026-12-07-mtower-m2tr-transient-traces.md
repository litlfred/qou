# Transient traces of the jet integrand (qou-m2tr), 2026-12-07

Thread "Fix the mass formula" (milestone qou-mfx1, owner pick 13:34Z: "Transient traces (qou-m2tr)").
Target: `conj:descended-level-zero`, tr((1 − τ̂_n) α^(n+1)) = 0 for every n.
No measured value enters anything below.

## Literature first

- Turaev–Viro and the square of Reshetikhin–Turaev: a state sum built from the Drinfeld-double
  object Σ V_k ⊠ V_k^* evaluates links as Σ J_L(k; q) J_L(k; q⁻¹) [turaev-viro1992; turaev2010].
- Coloured Jones closed forms: trefoil (Masbaum) and figure-eight (Habiro cyclotomic form)
  [masbaum2003; habiro2008]; q-holonomicity [garoufalidis-le-2005].
- Sums with Gaussian exponents q^(±c n²) are false theta functions; their values come from radial
  limits or Borel/quantum-modular continuation, not from geometric or zeta values
  [lawrence-zagier-1999; zagier2010].

## Setting (from the corpus)

`prop:descended-counted-once` gives tr α^(N) = tr α^(0) + Σ_{n<N} tr((1 − τ̂_n) α^(n+1)).
`descended-level-zero-commutative-model.md` shows that for a closure L the transient trace at level
n + 1 is the coloured invariant of L summed over colourings that put Ω_n on at least one component,
and for the unknot it is dim_q Ω_n. That block refutes the conjecture for commutative O(G) and
passes the unknot test on the Peter–Weyl algebra under zeta regularisation (scheme S: a geometric
sum takes its shift-invariant value x/(1 − x), a constant sum takes ζ(0) = −1/2).

## Results

**(A) Finite type: the conjecture forces a stationary tower. Proved (Lean).**
`QOU/MassTheory/MTower/DescendedLevelZeroFiniteType.lean`, `qdimOf_eq_zero_iff`,
`unknot_transient_zero_forces_stationary`: over any ordered field with q > 0, a finite object
⊕ V_k^(m_k) of Rep U_q(sl₂) has dim_q = Σ m_k [k+1]_q = 0 iff every m_k = 0. So for any jet tower
of finite objects, the unknot transient vanishes at level n + 1 iff Ω_n = 0. This generalises the
commutative computation to every finite jet complement. Axioms: propext, Classical.choice,
Quot.sound; no sorry.

**(B) Regularised Peter–Weyl algebra: unknot, unlink and Hopf link pass, by one identity.
Computed (exact, sympy), conditional on scheme S.**
In the Deligne reading A = Σ_k V_k ⊠ V_k^*, J_L(A, …, A) = Σ_n J_L(n; q) J_L(n; q⁻¹)
(unnormalised; this is the Turaev–Viro square). Scheme S satisfies, for every x ≠ 1,

  Σ^S_{m≥1} (x^m + x^(−m) − 2) = x/(1−x) + x⁻¹/(1−x⁻¹) − 2ζ(0) = −1 + 1 = 0.

- Unknot: h² Σ [n]² = Σ (q^(2n) + q^(−2n) − 2) = 0 (x = q²). This is the block's d = 0.
- Two-component unlink: d² = 0.
- Hopf link (zero framing), J(n, m) = [nm]: at each fixed n the inner sum over m is the identity
  with x = q^(2n), so it is 0 term by term in n, whatever the outer regularisation.
  Since the Hopf pairing is multiplicative in tensor products, A ⊗ A and Ω_u ≅ A ⊗ A − A also pair
  to 0, so every transient Hopf trace vanishes under scheme S.

**(C) Any knotted component: scheme S assigns no value. Computed (exact, N ≤ 7).**
For the trefoil and the figure-eight, [N]² J_N(q) J_N(q⁻¹) has q-degrees in [−D(N), D(N)] with
D = 0, 8, 22, 42, 68, 100, 138 (trefoil; second difference of the span 12) and
0, 10, 28, 54, 88, 130, 180 (figure-eight; second difference 16). The summand is Gaussian in N
(terms q^(±c N²)), not an exponential polynomial, so it has no shift-invariant or zeta value.
Output: `computations/probes/mtower/m2tr_transient_trace_probe.out.txt`.

## Verdict

- Finite type: `conj:descended-level-zero` holds iff the tower is stationary (Ω_n = 0). Proved.
- Regularised Peter–Weyl algebra under scheme S: the conjecture holds for every closure whose
  components are unknotted and pairwise linked at most like the Hopf link (unknot, unlinks,
  Hopf); it is undefined, not false, for any closure with a knotted component (trefoil,
  figure-eight; the nucleon closures too, whose coloured Jones degrees grow like −7k² − 11k and
  4k² + 4k (block `mtower-nucleon-colour-recurrence-and-jtp`, PR #10870)).
- So the conjecture on the QOU algebra is now reduced to a named missing ingredient: a
  regularisation of Gaussian (false-theta) sums Σ_N [N]² J_N(q) J_N(q⁻¹) that agrees with scheme
  S on exponential polynomials. Candidates from the literature: the radial-limit / quantum-modular
  value of the false theta function (Lawrence–Zagier), or Borel summation in h. Choosing one is a
  new choice and is the owner's call; none is adopted here.

## Not done

- lem:descent step 2 (connection restriction) for noncommutative A: untouched.
- The jet-level integrands α^(n) of def:mass-identity for words other than braid closures.
