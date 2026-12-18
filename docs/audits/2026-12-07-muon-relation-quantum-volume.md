# A quantum volume in the muon relation (2026-12-07)

Thread "Make the muon relation fully quantum". Source: conjecture audit 2026-12-07, row
`muon-lepton-relation` ("mixes a classical invariant with a q-deformed one"). Preregistration:
[`computations/probes/muon_quantum_volume/PREREGISTRATION.md`](../../computations/probes/muon_quantum_volume/PREREGISTRATION.md),
output `probe.out.txt` beside it. Lean:
[`QOU/MassTheory/MuonQuantumVolume.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonQuantumVolume.lean).
Nothing is wired; no measured value enters a proof.

## Literature (read first)

- Corpus 2026-12-05/06 (Kashaev audits): the Kashaev invariant, the coloured Jones at
  e^{2πi/N} and the Turaev–Viro invariant at e^{2πi/r} live at roots of unity; a real
  q₀ > 1 is never one (`real_gt_one_not_rootOfUnity`). None of them can be evaluated at q₀.
- Corpus 2026-11-29 (carrier-gap route 1): −log(x; q⁻¹)_∞ = Li₂^J(x)/ħ_q exactly, the
  Faddeev–Kashaev quantum dilogarithm at real q in the ħ_q chart.
- Thurston: S³∖4₁ is two regular ideal tetrahedra of shape ζ₆, Vol(4₁) = 2·Cl₂(π/3).
  Faddeev–Kashaev 1994: the quantum dilogarithm Ψ(U), UV = qVU, satisfies the pentagon.

## The replacement

The relation needs a q-object of 4₁ that is defined at real q, tends to Vol(4₁) at q = 1 and
lives in the same chart as ħ_q = 1 − q⁻¹. One tetrahedron is one quantum dilogarithm, so:

    Q_J(q) = 2·Im Li₂^J(ζ₆),   Li₂^J(x) = Σ xⁿ/(n·[n]_{q⁻¹}),   [n]_p = 1 + p + ⋯ + p^{n−1},

and Q_J/ħ_q = −2·Σ_{k≥0} arg(1 − ζ₆ q⁻ᵏ) exactly. The quantum relation reads
m_μ/m_e = Q_J(q)/ħ_q². A bar-symmetric alternative uses the quantum dimension
[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹): Q_S(q) = 2·Σ sin(nπ/3)/(n·[n]_q). Its own chart is q − q⁻¹, not
ħ_q, so it is a labelled alternative.

## Noncommutative evaluation (owner check)

- The muon relation contains no 6j symbol and no vertex operator. Its only q-object is ħ_q.
- Upstream, the only noncommutative evaluation is the Markov trace tr_M(β_Bor) in the proton
  pin (Hecke algebra H₃, used in closed form). Not re-checked here.
- Q_J is the scalar value of Ψ(U) at the shape ζ₆. Its noncommutative content is the
  pentagon (the 2–3 move); one scalar relation for one knot does not test it. A
  noncommutative evaluation of 4₁ at real q is the Andersen–Kashaev state integral, which the
  2026-11-29 route 2 already tested against a different bar (one-loop term), with a negative.

## Results (all four predictions hold)

| | Q_J (ħ_q chart) | Q_S (quantum dimension) |
|---|---|---|
| first-order term, predicted | +ħ_q·(π/3 − Cl₂(π/3)) = +0.032256·ħ_q | +(t²/3)(Cl₂(π/3) − √3/2) = +0.049639·t², q = eᵗ |
| scaling check, q = 1 + 10⁻⁴ | 0.032253 | 0.049639 |
| V(q₀)/Vol − 1 | +1.448 × 10⁻³ | +2.604 × 10⁻⁴ |
| m_μ, muon-only replacement | +0.1449 % (6,859× today's residual) | +0.0261 % (1,234×) |
| m_μ, same replacement in the proton pin | +0.0186 % (881×) | +0.0034 % (159×) |

Today: +2.112 × 10⁻⁵ % (Conditional). The bar was "no worse than today"; every reading fails
it. This is scope (a): these two objects alone do not keep the accuracy. It does not refute a
quantum relation; whether to accept the accuracy cost is a modelling choice for the owner.

Why the two-pin reading is milder (proved, `two_pin_elimination_unit`): with one carrier X in
both relations, m_μ/m_e = (m_p/m_e + 12)/(2·F_Bor(q₀')). The carrier drops out; it moves m_μ
only through q₀', which damps the shift by D = −0.128.

Direction (proved, `jacksonInt_le`, `one_le_jacksonInt`, `le_balancedInt`): for q > 1 every
term of the Jackson series is at least the classical 1/n² term, and every term of the
quantum-dimension series is at most it.

## Why Q_J moves with q: the scale operator (owner question, 18:26Z)

Owner, verbatim: *"so is this saying that each time we could upload Q level we have to restart
the dialogue them calculation that it doesn't commute with scale? That there's some operator
here which I suppose is coming from the dirac operator?"*

**Yes, Q_J has to be recomputed at every q.** Vol(4₁) is one number at every q. Q_J(q) is a
function of q, Q_J = Vol + ħ_q·(π/3 − Cl₂(π/3)) + O(ħ_q²). If q₀ is solved from a pin that
contains Q_J, the Newton solve recomputes Q_J at each step (a geometric product, cheap).

**The operator is the dilation x ↦ p·x, p = q⁻¹, and it does not commute with x.** Proved in
`MuonQuantumVolume.lean`:

- `dilate_mul_x`: T_p ∘ x = p · x ∘ T_p. Dilation and multiplication by x form a Weyl pair,
  the same pair UV = qVU on which the Faddeev–Kashaev quantum dilogarithm Ψ is built.
- `x_mul_jacksonDeriv_jacksonDilogTrunc`: the Jackson derivative D_p f(x) = (f(x) − f(px))/((1 − p)x),
  the difference quotient of that dilation, sends the truncated Jackson dilogarithm
  Σ_{n≤N} xⁿ/(n·[n]_p) exactly to Σ_{n≤N} xⁿ/n, the truncated −log(1 − x), at every N.
  Classically x·d/dx Li₂(x) = −log(1 − x); so Q_J is the Jackson antiderivative of the same
  integrand, and the q-dependence is the step size of that derivative.
- `qPochhammer_succ`: (x; p)_{N+1} = (1 − x)·(px; p)_N, the q-difference equation of one
  tetrahedron's product.

**Dirac operator: a reading, not shown.** The operator forced here is the Jackson derivative,
a first-order scaling operator on one variable. A q-Dirac operator would be a candidate source:
on the standard Podleś sphere (Dąbrowski–Sitarz 2003, arXiv math/0209048, cited in the corpus at
`QCltQBesselAndLittleQJacobiBridge.lean`) its eigenvalues are balanced q-numbers ±[l + ½]_q.
Balanced q-numbers are the Q_S chart, not the Jackson Q_J chart, so if the Dirac operator is
the source, it points to Q_S (the closer variant, +0.0034 % two-pin) and to the chart
q − q⁻¹ rather than ħ_q = 1 − q⁻¹. Not tested; it would need its own preregistration.

## Using the result on the open gaps (owner question, 19:08Z)

Owner, verbatim: *"how can we use to close gaps?"*

1. **The volume reaches the 211 ppb muon gap only through q₀.** By `two_pin_elimination_unit`,
   with one carrier in both relations m_μ/m_e = (m_p/m_e + 12)/(2·F_Bor(q₀)): the carrier leaves
   the formula but still fixes q₀, so a relative change δ in the volume moves m_μ by 0.128·δ.
   Closing the gap needs V(q₀) = Vol(4₁)·(1 − 1.6469 × 10⁻⁶) in both pins (≈ Vol·(1 − 1.74·ħ_q⁶)),
   or the offset 11.99955224 in place of 12 (the target of the 2026-11-29 route 3). Every
   quantum volume tested here is above Vol and about 100× too large, so none closes it.
   (Corrected the same day: an earlier draft said the volume could not reach the gap at all.)
2. **The Kashaev root-of-unity gap (K3/K4).** K3 says only the ħ-derivative of the log carries
   Vol/ħ²; K4a says the Kashaev family has no point at real q₀. The Jackson derivative and the
   energy readout below give that derivative reading at real q, in the ħ_q chart.
3. **The mixed-chart objection.** The energy readout is a q-consistent object closer to
   Vol(4₁) than Q_J.

### Energy readout (preregistered: `PREREGISTRATION-energy.md`; output `probe-energy.out.txt`)

E(q) = −ħ_q²·∂_{ħ_q}(Q_J/ħ_q) = Q_J − ħ_q·∂_{ħ_q}Q_J. Lean: `energyReadout_eq` (the two forms
agree; the one archimedean step, `QOU/Transcendental/MassTheory/MuonEnergyReadout.lean`) and
`energyReadoutPoly_quadratic` (formal derivative, any commutative ring) (on V + c₁ħ + c₂ħ² it gives V − c₂ħ², so the linear term
cancels exactly). From 1/[n]_p = (1/n)(1 + (n − 1)ħ/2 + (n² − 1)ħ²/12 + …),
c₂ = (√3/2 − Cl₂(π/3))/6, so E = Vol + 0.024819·ħ_q² + O(ħ³).

| | predicted | result |
|---|---|---|
| (E − Vol)/ħ_q² at q = 1.01, 1.001 | → 0.024819 | 0.025065, 0.024844 |
| E(q₀)/Vol − 1 | ≈ +1.2 × 10⁻⁴ | +1.319 × 10⁻⁴ |
| m_μ, muon-only | ≈ +0.012 % | +0.0132 % (626× today) |
| m_μ, two-pin | ≈ +0.0016 % | +0.0017 % (81× today) |

All predictions hold; B2 fails. E is the closest quantum volume tested (Q_J 881×, Q_S 159×,
E 81× in the two-pin reading). A quick look at E(q₀) was run before the preregistration and
is disclosed there.

### The proton offset 12 (preregistered: `PREREGISTRATION-offset12.md`; output `probe-offset12.out.txt`)

Idea: `energyReadoutPoly_quadratic` shows that an energy readout turns a second-order coefficient
into a constant offset (E[Q]/ħ² = V/ħ² − c₂), so the pin's −12 might be such an offset. Test:
replace the pin by m_p/m_e = E[G]/ħ_q², G = 2·V·F_Bor, with no fitted constant, and read off
what it puts where production has 12.

| G | effective offset at q₀ | own q₀ shift | muon residual there |
|---|---|---|---|
| 2·Vol·F_Bor | −543.77 | +1.5 × 10⁷ ppb | −22.6 % |
| 2·Q_J·F_Bor | −544.80 | (not needed; offset already fails) | — |

Prediction O1 held (dominated by the first-order term of F_Bor, hundreds, not 12). Scope (a): an
energy readout of the whole pin object does not produce the 12. The structural point stands:
an offset of this kind comes from a second-order coefficient, so a derivation of 12 would need
an object whose first-order term vanishes and whose second-order term is 6·(something equal to 2).

### Quantum torsion (owner question, 19:23Z)

Owner, verbatim: *"Are we warping the volume through the quantum torsion?"* Partly. With
p = e^{−ε}, −log(x; p)_∞ = Li₂(x)/ε − ½log(1 − x) + O(ε), and ε = ħ_q + ħ_q²/2 + …, so
Q_J/ħ_q = Vol/ħ_q + (π/3 − Cl₂(π/3)) + O(ħ_q). The π/3 is the one-loop factor (1 − z)^{−1/2} of
the two tetrahedra at z = ζ₆; since |1 − ζ₆| = 1 it is a pure phase. The −Cl₂(π/3) = −Vol/2 is the
chart shift from ħ_q to ε. The full 4₁ torsion (√−3, behind the 3^{−1/4} of the Kashaev
asymptotic) needs the gluing (Neumann–Zagier) determinant, which Q_J leaves out. The energy
readout removes the whole first-order term.

### Dirac chart (preregistered: `PREREGISTRATION-dirac.md`; output `probe-dirac.out.txt`)

Q_D = 2Σ sin(nπ/3)/(n·[n]_{q^{1/2}}) with ħ_D = q^{1/2} − q^{−1/2}, balanced like the
Dąbrowski–Sitarz Dirac spectrum. D1 held: (Q_D − Vol)/t² = 0.0124097 at q = 1.001 against
0.0124097 predicted. D2 held: the chart dominates, (ħ_q/ħ_D)² = 0.9009 at q₀, so m_μ moves by
−9.90 % (muon-only) and −1.24 % (two-pin). B2 fails by 10⁵. If a q-Dirac operator sets the chart,
it is not this balanced one at q^{1/2} paired with Vol/ħ².

### Where the gap comes from, and a higher-readout attempt (owner, 20:58Z)

Owner, verbatim: *"keep pusing. where come from exactly? can we derive?"*

**Exactly where.** With one carrier in both relations the model asserts the volume-free identity
(m_p + 12·m_e)/m_μ = 2·F_Bor(q) at the common q. At the muon root q_μ = 1.10997859564: data side
8.938279359, model side 8.938277194, so 2·F_Bor is short by 2.4228 × 10⁻⁷ relative
(≈ 0.066·h⁸, h = q − q⁻¹). The gap therefore lives in the proton pin's structure (2, q⁻³, the 12,
or a missing term in F_Bor at order h⁸), or equivalently in a common volume 1.6469 × 10⁻⁶ below
Vol. F_Bor's trace (4 + h² − 3h⁴ − h⁶)/(h² + 4) is an exact closed form, so the missing piece is
a new term, not a truncation.

**Higher readouts** (preregistered: `PREREGISTRATION-higher-readouts.md`; output
`probe-higher-readouts.out.txt`). E_n = Π_{k≤n}(1 − ħ∂_ħ/k) removes orders 1…n exactly (Lean:
`energyStep_monomial`, `readoutFactor_zero`, `readoutFactor_eq_zero`). At q₀, E_n[Q_J]/Vol − 1 =
+1.4 × 10⁻³, +1.3 × 10⁻⁴, −5.8 × 10⁻⁶, −1.3 × 10⁻⁷, +6.0 × 10⁻⁸, −1.1 × 10⁻⁸ for n = 0…5. No n
hits either target within 1 % (H2 holds). The closest is n = 3 against the muon-only target
(39 % off). The E_n converge to Vol like a Richardson extrapolation, so they approach the
classical value rather than explain the gap. H1 holds for n = 1, 2; for n = 3 the q → 1 limit is
not yet settled at q = 1.001 (0.00043, 0.00062).

**Derivation status.** No derivation found. Every object tested is either first order in ħ (too
big, wrong sign) or an extrapolation back to Vol. A derivation needs a new term of relative size
2.4 × 10⁻⁷ in the volume-free identity, with a structural reason for its order.

### A missing braid term (owner card 21:10Z; preregistered: `PREREGISTRATION-braid-term.md`; output `probe-braid-term.out.txt`)

In additive form the pin needs an extra +4.4776 × 10⁻⁴ m_e on the model side
(`two_pin_offset_target`: w = m_p/m_e + 12 − 2·F_Bor·m_μ/m_e at the common q, no volume). That
is the order of the connected Borromean charge traces (q² − 1)⁴ already in the corpus
(`NucleonWeightSpaceQTrace.lean`). Results at q_μ: |t_p| = 1.764 × 10⁻⁴ (0.39 of the target),
t_n = 7.26 × 10⁻⁵ (0.16), Δt = |t_p| + t_n = 2.490 × 10⁻⁴ (0.56). No hit; both predictions
(W1 no hit, W2 right sign) hold. These terms are the first candidates with the right sign and
order, but none has the right size, and all use the adjacent insertion, which the code's
all-pairs default sets to zero. Reaching the target with a weight κ on the non-adjacent pair
Q₁₃ would need |1 − κ| = 2.54, which matches no quantum integer at q_μ ([2] = 2.02, [3] = 3.04).
Computed after seeing the target, so not a test.

### Quantum dimensions for the assembly integers (owner, 22:04Z; preregistered: `PREREGISTRATION-assembly-qdims.md`; output `probe-assembly-qdims.out.txt`)

The assembly m_p = 2·(m_μF_Bor − 6m_e) uses two classical counts, 2 = dim V_{(2,1)} and
6 = |𝔖₃|. Lifting them to quantum dimensions, with the pin re-solved for q:

| d | e | muon residual |
|---|---|---|
| 2 | 6 (production) | +2.112 × 10⁻⁷ |
| 2 | [3]_q! | +1.139 × 10⁻⁴ (540×) |
| [2]_q | 6 | −4.717 × 10⁻³ |
| [2]_q | [3]_q! | −4.602 × 10⁻³ |

A2 holds (no lift passes). A1 fails in part: the e-lift alone moves the residual by 1.1 × 10⁻⁴,
not more than 10⁻³, because [3]_q! enters only beside the large 2·m_μF_Bor term. Both lifts are
first order in h², so neither reaches the 10⁻⁷ scale; the integers stay integers here, as the
audit's rule for ranks would have it.

### Braided all-pairs charge insertion (2026-12-08; preregistered: `PREREGISTRATION-braided-allpairs.md`; output `probe-braided-allpairs.out.txt`)

Owner, 2026-12-08 00:04Z, verbatim: *"Address gaps"*. The production all-pairs insertion is 0 on
W_p because the static Q₁₃ cancels Q₁₂ + Q₂₃. In a braided category the non-adjacent pair is
carried by a crossing, Q₁₃^{1±} = σ₁^{±1}Q₂₃σ₁^{∓1}, Q₁₃^{2±} = σ₂^{∓1}Q₁₂σ₂^{±1} (all equal to the
static Q₁₃ at q = 1). This is the noncommutative evaluation of the charge vertex. Connected
term t_br = q·tr((Q₁₂ + Q₂₃ + Q₁₃^{br})V³)/(9[2]_q³) at q_μ, against w = 4.4776 × 10⁻⁴:

| form | closed form | value | /target |
|---|---|---|---|
| 1+ | 2(q−1)³(q+1)³/(3q²(q²+1)³) | +6.080 × 10⁻⁴ | 1.358 |
| 1− | −2q²(q−1)³(q+1)³/(3(q²+1)³) | −9.230 × 10⁻⁴ | 2.061 |
| 2+ | 2(q−1)³(q+1)³/(3(q²+1)³) | +7.491 × 10⁻⁴ | 1.673 |
| 2− | −2q⁴(q−1)³(q+1)³/(3(q²+1)³) | −1.137 × 10⁻³ | 2.540 |
| average (primary) | −(q−1)⁴(q+1)⁴/(6q²(q²+1)) | −1.757 × 10⁻⁴ | 0.392 |

No hit (B2 holds). B1 holds: single forms are O((q−1)³), the bar-symmetric average is
O((q−1)⁴). Lean (`QOU/MassTheory/BraidedChargeInsertion.lean`, sorry-free, over a commutative ring
with `q` a unit, operators recorded by their nine entries): the static all-pairs
sum is 0, the four braided traces in closed form, and the averaged insertion
4·tr(Q_adj V³) + Σ tr(Q₁₃^{br}V³) = −6(q−1)⁴(q+1)⁴(q²+1)²q⁻⁶. The averaged braided term comes out
almost equal to the adjacent |t_p| (0.392 against 0.394), so making the charge vertex
noncommutative does not supply the missing 2.5·|t_p|.

Build note: `lean-verify` against the restored cache saw older field-typed oleans for
`NucleonWeightSpaceTraces`/`TwoTerm` (the CommRing restatement of 2026-12-07 is not yet in the
cache), so the new file writes its 3×3 matrices out with the same entries instead of importing them.

### The associator in the charge insertion (2026-12-08; preregistered: `PREREGISTRATION-associator.md`; output `probe-associator.out.txt`)

Owner, 2026-12-08 00:37Z, verbatim: *"Check vertex operators and associator"*. The corpus works in
the strict Jimbo picture, where the associator is the identity. Drinfeld–Kohno gives the
braided-equivalent picture (U(sl₂), Φ_KZ) with σ = q^{1/2}Pe^{ħt/2}, 1/κ = ±log q/(πi). In the
bracketing (12)3 the pair charge Q₂₃ arrives only through the associator, as Φ⁻¹Q₂₃Φ.

Φ_KZ is computed exactly, not by an ODE stepper: the normalised Frobenius solutions at z = 0 and
z = 1 are summed to 140 terms and matched at z = ½ (truncation ≈ 2⁻¹⁴⁰), at 45 digits. A first
run with an RK4 stepper reached the braid relation only to 4 × 10⁻¹⁵ and failed the 30-digit V0
bar; it was voided, not loosened. With the series, V0 holds: braid defect 3 × 10⁻⁴⁶ and
tr V³_KZ equals the Jimbo trace to 7 × 10⁻⁴⁶, for both signs of 1/κ, in the convention
σ₂ = Φ⁻¹σ₂^{loc}Φ. ‖Φ − 1‖ = 4.4 × 10⁻³ at q_μ.

| candidate | t at q_μ | /target |
|---|---|---|
| K1 adjacent, with associator (primary) | 1 × 10⁻⁴⁷ (zero) | 0 |
| K2 adjacent, without associator | −3.09 × 10⁻⁶ | 0.007 |
| K3 all-pairs, with associator | 3 × 10⁻⁴⁹ (zero) | 0 |

A1 holds. A3 (null) holds: no hit. A2 fails, and the failure is the finding: the associator's
effect is not a 10⁻³ correction but cancels the adjacent insertion completely,
tr(Φ⁻¹Q₂₃Φ·V³) = −tr(Q₁₂·V³), at q = q_μ, 1.3 and 2 and for both signs of 1/κ, to 10⁻⁴⁴.

Why, in part (proved). Let J reverse the tensor factors. J swaps σ₁ with σ₂^{loc} and Q₁₂ with Q₂₃,
and the KZ duality Φ(B, A) = Φ(A, B)⁻¹ (Drinfeld, cited) gives JΦJ = Φ⁻¹. From these alone,
`QOU/MassTheory/AssociatorChargeReflection.lean` (sorry-free, axioms propext, Classical.choice,
Quot.sound; any commutative ring `R`, operators in any `R`-algebra with a cyclic trace) proves

  tr(Φ⁻¹Q₂₃Φ·(σ₁σ₂⁻¹)³) = tr(Q₁₂·(σ₂σ₁⁻¹)³) = tr(Q₁₂·V⁻³).

So the associator-carried term is the Q₁₂ insertion against the mirror word.

Why, the rest (proved, owner "Go", 00:50Z). In the KZ picture σ₁, σ₂ and Φ are sl₂-module maps, so
V = σ₁σ₂⁻¹ preserves the spin-3/2 line spanned by u = uud + udu + duu (projector E) and its
complement. On the line V acts as q·q⁻¹ = 1. On the complement det σ₁ = det σ₂ = −1, so det V = 1
and V² − τV + 1 = 0 there (τ = tr V − 1 = −1.0437 at q_μ). Hence

  V³ + V⁻³ = 2E + (τ³ − 3τ)(1 − E),

and every charge operator with tr Q = 0 and tr(QE) = 0 (Q₁₂: 4 − 2 − 2 = 0 on both counts) has
tr(Q(V³ + V⁻³)) = 0. Lean, same file: `cube_add_inv_cube` (through the commutative subalgebra
generated by V, V⁻¹, E), `trace_mul_cube_add_inv_cube`, and
`trace_adjacent_associator_insertion_eq_zero`, which gives K1 = 0 from the hypotheses. Every
hypothesis was checked numerically at q_μ to 10⁻⁴⁶ (VE = EV = E, the quadratic relation on the
complement, JΦJ = Φ⁻¹); J s₁ J = σ₂^{loc} and JQ₁₂J = Q₂₃ are exact. All four theorems are
sorry-free with axioms propext, Classical.choice, Quot.sound. The proof does not need the value
of Φ, only that it commutes with sl₂ and satisfies the KZ duality.

In the Jimbo picture the first hypothesis fails (‖VE − E‖ = 0.14 at q_μ): the U_q(sl₂) spin-3/2
line is the q-symmetriser, not u, so Q₁₂ is no longer orthogonal to it. This is why the corpus's
t_p is nonzero there (−0.0633 against +0.0610).

Reading. Charge insertions Q⊗Q are not module maps, so a braided equivalence need not preserve
them: the Jimbo picture and the KZ picture give different t (corpus t_p against K2 = −3.1 × 10⁻⁶),
and in the associator-consistent KZ picture the adjacent charge term vanishes identically for the
Borromean word V³. The associator therefore cannot supply the missing 2.5·|t_p|; it
removes t_p instead. This is a question for the model, not a fit: which picture the charge vertex
is defined in. Nothing is wired.

## Evaluator note

A first confirmatory run used `mpmath.nsum`; it returned wrong values for these slowly
convergent alternating series (V/Vol − 1 = −2.6 % for Q_J). The script now sums Q_J in its
product form and Q_S directly, both geometric, and the q → 1 scaling check (B1) confirms the
predicted coefficients to five digits. Script: `/mnt/project-files/muon-quantum-volume-2026-12-07/probe.py`.

## Open

- Whether the owner adopts Q_J (accuracy cost, chart-consistent) or keeps Vol(4₁) with the
  audit's mixed-chart caveat.
- The 4₁ versus T(2,4) gap (the muon word closes to T(2,4)) is untouched.
