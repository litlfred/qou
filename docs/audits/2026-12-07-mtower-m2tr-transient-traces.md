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

## Part 2: regularising the knotted sums (owner pick 13:42Z, "Research false-theta sums")

**The Lawrence–Zagier route does not apply as it stands.** Their false-theta values are radial
limits of one-sided series Σ χ(n) q^(n²) that converge for |q| < 1 [lawrence-zagier-1999]. The
Deligne square J_N(q) J_N(q⁻¹) is symmetric under q ↔ q⁻¹ and carries both q^(+cN²) and
q^(−cN²), so the sum has no region of convergence in q at all. There is no radial limit to take.

**Scheme Z (perturbative zeta).** Expand the summand in h = ln q at fixed N. The coefficient of
h^k is a polynomial c_k(N) (Melvin–Morton–Rozansky expansion; [rozansky1995] for the trivial
connection; the general statement is not yet ingested, so here it is checked by exact
interpolation with spare points, N ≤ 16, k ≤ 8). Give Σ_{N≥1} N^j the value ζ(−j). On the unknot
and the Hopf link, scheme Z gives 0, as scheme S does. (Scheme S and scheme Z differ only by the
pole terms of single exponentials, which cancel in these symmetric sums.)

**Computed: every knotted closure tested gets the value 0 under scheme Z, at every order.**
For the trefoil and the figure-eight (and the unknot), each c_k(N) is an even polynomial divisible
by N², for example trefoil c_2 = −23 N²(N² − 1)/3 and figure-eight c_2 = 25 N²(N² − 1)/3. Since
ζ(−2m) = 0 for m ≥ 1 (the trivial zeros) and there is no constant term, the Z-value is 0 at every
order in h. The level-1 cable A ⊗ A (needed for the transient Ω_u ≅ A ⊗ A − A) behaves the same
way for the trefoil: at h⁰ and h², |J(V_a ⊗ V_b)|² uses only the monomials a^(2i) b^(2j) with
i, j ≥ 1. Output: `computations/probes/mtower/m2tr_perturbative_zeta_probe.out.txt`.

**Why (argument, not yet formalised).** The unnormalised coloured invariant is odd under the
Weyl reflection N ↦ −N of the colour, so its Deligne square is even and vanishes at N = 0; the
trivial zeros of ζ then kill every term. Nothing in this uses the knot, so we expect the same for
every link and every cable, but that is checked only on the cases above.

**Verdict, part 2.** On the regularised Peter–Weyl algebra the conjecture holds under scheme Z,
but vacuously: every closure has trace 0 at every level, so the transient parts vanish because
all the traces vanish, including tr α^(0). Together with part 1 this gives a dichotomy for
`conj:descended-level-zero`:

- finite jet tower: the conjecture holds iff the tower is stationary (proved);
- regularised Peter–Weyl tower (scheme S or Z): the conjecture holds, but every trace, and hence
  every mass read off it, is 0 (computed for unknot, unlink, Hopf, trefoil, figure-eight, and for
  the trefoil's level-1 cable at low order).

So neither reading gives a nonzero tower for which the conjecture is a real constraint. A useful
form of the conjecture needs a third kind of jet tower: infinite, but regularised so that the
base trace is not 0. Choosing one is a new named choice and is left to the owner; nothing is
adopted here.

## Part 3: the higher jet levels, with the conjecture assumed false (owner 13:58Z)

Owner, verbatim: *"Let's work on the higher level terms and assume this conjecture is false. It
seems like we should always have an more and more terms potentially."*

**Level recursion.** The level-N trace of a closure L is the coloured invariant J_L(A_N, …, A_N),
with A_{n+1} = A_n ⊕ Ω_n (section 6 of the 2026-12-04 M2 audit). If the calculus has a fixed module
E of left-invariant one-forms, Ω_n = A_n ⊗ E, so A_N = A_0 ⊗ (1 ⊕ E)^{⊗N}.
Lean `QOU/MassTheory/MTower/JetLevelTower.lean` (any commutative ring, no order):
`jetLevel_eq` (A_N = A_0 (1 + e)^N); `transient_sum` (Σ_{n<N} A_n e = A_N − A_0: the transients
never stop unless e = 0); `shiftInvariant_total_zero` (if e is a unit, the shift-invariant value of
Σ (1 + e)^n is −e⁻¹ and the infinite tower A_0 + A_0 e Σ (1 + e)^n is 0). So summed to infinity by
the same rule as the vacuum, the whole tower is the vacuum again. A nonzero mass needs the tower
read at a finite level, or normalised.

**Candidates for E (literature).** Woronowicz's 3D calculus on SU_q(2) [woronowicz1987-twisted-su2]:
E = V₂ (adjoint). The 4D bicovariant calculus [woronowicz1989]: E = V₁ ⊗ V₁ = V₀ ⊕ V₂. The
commutative model O(SU(2)) of lem:descent: E = 3V₀ (trivial). For comparison, one extra strand:
E = V₁.

**Computed** (`computations/probes/mtower/m2tr_jet_levels_probe.py`, exact rationals at the
illustrative value q = 2, not q₀; base A₀ = V₁ of dimension 2; levels N ≤ 6):

- dim_q A_N = [2](1 + dim_q E)^N for every E (checked), so the unknot transient grows
  geometrically with ratio 1 + dim_q E.
- E = 3V₀: every normalised invariant J_L(A_N)/dim_q(A_N)^c is constant in N. The levels only
  multiply the trace, so mass ratios between links with the same number of components do not move.
- E = V₂, V₀ ⊕ V₂ or V₁: A_N spreads over colours up to dimension 2N + 2 (or N + 2), and the
  normalised invariants do not settle. Trefoil J/dim falls (0.262 → 0.0027 for V₂ at N = 6);
  figure-eight and Hopf grow without bound (Gaussian growth of J in the colour at real q > 1).

So once the conjecture is dropped, which calculus E is used decides everything above level 0. A
trivial E gives an overall factor and no new physics. A nontrivial E turns the jet tower into a
walk over colours, the same object as the colour tower Σ_k w_k, but with weights fixed by E
instead of by the one-row rule. In that case the raw level sum diverges, so a slot functional (the
log chart) has to tame it. Choosing E is a named choice, not adopted here.
