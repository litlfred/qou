# M2 (Dec 4 2026): premise P_f, the Verma log-det form, and conj:descended-level-zero

Sibling M2 of "Staff every open mass-tower derivation gap" (Carl, 2026-12-04 23:03Z: "make sure
there's an active sibling on each"). Probe and Lean only; no statement, production or register
change. Status changes go on Carl's card.

Lean (lean-direct exit 0, no `sorry`, axioms ⊆ {propext, Classical.choice, Quot.sound}):
- `QOU/MassTheory/MTower/SlotBarCovariance.lean` (any `CommRing`, `q : Rˣ`).
- `QOU/LiftingDescent/DescendedLevelZeroTelescope.lean` (any `CommRing`, abstract jet tower).

## Literature first

Library grep (`quantum dilogarithm`, `Fock–Goncharov`, `Faddeev–Kashaev`): the slot product
∏(1 + x q^{-(2m+1)}) is the inverse Fock–Goncharov Ψ_s, already cited in
prop:mtower-radial-trace-log. Its coefficients 1/(n[n]_q) are classical (Euler's q-exponential
identities). The descent result is an elementary telescoping over a split tower; no library item
treats the QOU jet tower.

## 1. Premise P_f is a consequence of the derived levels and slot additivity, for either statistic

Since #10558 the levels K_m = q^{-(2m+1)} are derived (FramingLevels.lean, de-framing by θ = q²).
With slot-level additivity (assumed principle 2) the slot is h Σ_m ℓ(x K_m), and the coefficient of
xⁿ is s^{n+1}/n · c_n, with c_n = h Σ_m q^{-n(2m+1)} and s = −1 (exclusion) or s = +1 (bosonic).

- `levels_partial_sum`: (1 − t^{2n}) Σ_{m<M} t^{n(2m+1)} = tⁿ(1 − t^{2nM}), any commutative ring.
  The limit M → ∞ is the single archimedean (or t-adic, t = q⁻¹) step.
- `slot_coeff_eq`: the level sum gives c_n (qⁿ − q⁻ⁿ) = q − q⁻¹, i.e. c_n = 1/[n]_q.
- `slot_coeff_bar_invariant`, `..._any_statistic`: c_n and s^{n+1} c_n are invariant under q ↦ q⁻¹.

**Consequence.** Premise P_f (bar covariance of the slot coefficients) holds for the slot built on the
derived levels, whatever the statistic. It does not use P+ (assumed principle 5). The earlier
status notes route P_f through P+ (via the Molien / R-vs-R₂₁⁻¹ chain, F18d); that route is not
needed for P_f. P+ is needed only for the sign pattern (−1)^{n+1}, i.e. −Li₂^q(−x) rather than
Li₂^q(x).

**The Verma log-det form.** With levels derived, h Σ_m ln(1 + x K_m) is, by definition of the
trace, Tr ln(1 + xK)/Tr K on any module whose K-spectrum is {q^{-(2m+1)}}_{m≥0} with multiplicity
one, e.g. M(−ρ). So "the radial factor is a K-normalised log-det over a Verma module" is no longer an
independent assumption: it is item 2 (log from additivity) plus item 5 (factor 1 + y, not
(1 − y)^{-1}) on the derived levels.

**What remains of conj:mtower-verma-origin.** Exactly two adopted principles, both already listed
in rem:mtower-assumed-principles: item 2 (slot additivity) for P_f and the log-det form, and item 5
(P+) for the exclusion sign. Proposed (Carl's card): restate the block as a proposition conditional
on items 2 and 5, with P_f depending on item 2 only.

## 2. P+ does not bite on production data

From `computations/mtower-colour-fidelity.witness.json` (all six pieces p, n, G, bond.p, bond.n,
bond.G, k = 1..20): every fugacity x_k = 1/R̂_k lies in (0, 1) (max 0.997, G at k = 1). The first
bosonic pole is x = q₀ = 1.10998. So with the adopted orientation 1/R̂ (Cauchy–Schwarz range) the
bosonic slot is finite and real on every production word; P+ selects the statistic only for the
counterfactual orientation x = R̂ (where 21 of 24 F12e fugacities exceed q). Equivalently: of the
four combinations {exclusion, bosonic} × {1/R̂, R̂}, finiteness excludes only bosonic × R̂.
So P+ ⇔ "the slot is finite in both orientations", i.e. the statistic is chosen without presupposing
the still-open orientation (item 10 / N24–N25). This is a reformulation, not a derivation.

(The F12e note "only the 2 G-piece values cross q" was for an older chart; on the current witness
none does.)

## 3. conj:descended-level-zero (qou-3d49): counted-once reading PROVED; literal display is an extra condition

Setting from def:descent-involution and lem:descent: ascent L_n, descent D_n with D_n ∘ L_n = id,
trace compatible with ascent (proved for End algebras from cyclicity, `trace_ascent_end`), and the
integrand tower descends, D_n(α^{(n+1)}) = α^{(n)} (lem:descent step 2; commutative case).

- `descended_trace`: tr(τ̂_n α^{(n+1)}) = tr α^{(n)}.
- `trace_telescope`: tr α^{(N)} = tr α^{(0)} + Σ_{n<N} tr((1 − τ̂_n) α^{(n+1)}). The descended part is
  counted once, at level 0; each higher level adds only its transient part. This is the block's
  "enters the tower sum exclusively at level 0" and its double-counting argument, now a theorem.
- `literal_iff_transients_traceless`: the displayed identity "tr(τ̂_n α^{(n+1)}) = base trace for
  every n" holds **iff every transient part is traceless**. The block also says higher levels carry
  transient modes; if any transient has nonzero trace, the literal display fails at the next level.
  So the display as written is not implied; it is equivalent to an extra condition.

Proposed (Carl's card): restate 3d49 as the telescoping proposition (proved, conditional on
lem:descent's connection restriction, which is proved only for commutative A), and either drop the
literal display or keep it as a named conjecture "transients are traceless". The norm ‖·‖ in the
display predates the MassInRing ruling (mass valued in R, no norm) and drops out.

Users to recheck after a restatement: conj:pentagon-uv-commutation, conj:per-braid-mass-tower,
mass-theory.ts.

## Not established

- The noncommutative case of lem:descent (connection restriction) is open; the telescoping uses it.
- Whether the transient parts of the actual mass integrand are traceless (needs the jet integrands).
- P+ itself, and the orientation, remain adopted.

## 4. P+ has a ring-level twin with no order and no archimedean step

Lean `QOU/MassTheory/MTower/SlotStatisticTAdic.lean` (any commutative ring; no sorry).

Put t = q⁻¹ (q > 1 is the t-adic regime). From E(q²x) = (1 + qx)E(x) and B(q²x)(1 − qx) = B(x),
with P_n = ∏_{k≤n}(1 − t^{2k}):
- `excl_coeff`: e_n P_n = t^{n²} e_0; `bos_coeff`: b_n P_n = tⁿ b_0.
- At the fugacity x = q = 1/K₀: `excl_term_at_q` e_{n+1} q^{n+1} P_{n+1} = t^{(n+1)n} e_0, while
  `bos_term_at_q` b_n qⁿ P_n = b_0 for every n.
- `levelProd_constantCoeff`: P_n is a unit of ℤ⟦t⟧ (constant coefficient 1). So the bosonic terms at
  x = q keep constant coefficient b_0 and do not tend to 0: the bosonic series diverges t-adically at
  x = q. The exclusion terms have order ≥ n(n−1), so the exclusion series converges there, and at
  every x = q^d.

The t-adic radius of B is |q|, the same point as its first archimedean pole. So principle 5 can be
replaced by a ring statement: **(T) the slot series converges at every fugacity of the base ring
ℤ[q, q⁻¹], in the t-adic topology.** (T) needs no ordering and no archimedean step, and fits the
MassInRing ruling (mass valued in the ring) and the base-ring strangler. It is still a principle,
not a derivation from the axioms: a word whose fugacity has t-adic valuation ≤ −1 would make (T)
a consequence of ring-valued masses, and no such word has been exhibited (not checked).

## 5. Lead on conj:descended-level-zero (qou-m2tr): the vacuum

Lean `vacuum_transient_trace` (same file): for the identity integrand on a split level M → N → M
(free, finite), the transient trace is rank N − rank M, the rank of the jet complement
Ω¹ = ker r. With the integrand of the vacuum taken to be the identity, the literal display fails at
level 1 on any finite free model whose Ω¹ has rank not zero in R. It holds trivially when Ω¹ = 0
(e.g. A finite étale), where the tower is constant. So in a finite free model the conjecture can
hold non-trivially only if the trace used for the mass kills the Ω¹ block. Caveat: the QOU A
(O_q(SU(2))-type) is not finite, and the mass uses the Markov trace, not the End trace; whether the
Markov trace on the jet level sees Ω¹ is the open question of qou-m2tr. Q6 (carried form, colour
measure): closed in the paper since the 2026-12-04 N16 derivation (colour weights τ(P_k) read at
level k, def:mass-tower-colour-fidelity item 3); nothing to add here.

## 6. qou-m2tr: the transient trace is the Ω¹-coloured invariant

Setting: C ribbon, A_{n+1} = J¹(A_n) = A_n ⊕ Ω¹_n with ℓ, r morphisms of C (prop:jet-prolongation,
braiding naturality). The mass integrand of a braid β ∈ B_k at level n+1 is β acting on
A_{n+1}^{⊗k}, and the mass is its (quantum/Markov) trace.

1. A_{n+1}^{⊗k} = ⊕_{S ⊆ {1..k}} (sector with Ω¹ in the positions S). By naturality of the braiding,
   β maps sector S to sector π_β(S), π_β the underlying permutation. The trace of a block that maps
   one summand to a different summand is 0, so only sectors with π_β(S) = S contribute: S is a
   union of cycles of π_β, i.e. a set of link components.
2. Hence tr α^{(n+1)}(L) = Σ_{colourings c: components → {A_n, Ω¹_n}} J_c(L), the Reshetikhin–Turaev
   invariant with each component coloured by A_n or Ω¹_n (additivity of the ribbon trace on ⊕).
   The descended part is the all-A_n colouring (= tr α^{(n)}, prop:descended-counted-once); the
   transient trace is the sum over colourings with at least one Ω¹_n component.
3. For a knot (one component): transient trace = J_{Ω¹_n}(K). For the unknot: qdim Ω¹_n.

**Consequence.** conj:descended-level-zero (all transients traceless, for every word and level)
holds iff every mixed colouring sum vanishes; at the unknot it requires qdim Ω¹_n = 0 for all n, and
for all knots J_{Ω¹_n}(K) = 0, i.e. Ω¹_n is negligible (zero in the semisimplification), at least
on knots. In the commutative model of lem:descent, A = O(G) and Ω¹_{A/R} ≅ A ⊗ 𝔤* is free of rank
dim G, so qdim Ω¹ = dim G · qdim A (symmetric case), nonzero whenever qdim A ≠ 0. There the
conjecture fails at the unknot, level 1.

Status: argument in prose (standard: RT invariants are additive in colours of a component; Turaev,
Quantum invariants of knots and 3-manifolds, ch. I). Lean has the one-strand case
(`vacuum_transient_trace`); the sector decomposition of A^{⊗k} under β is not formalised. Not
established for the QOU A itself (noncommutative, not finite; Markov normalisation).

## 7. Noncommutative lead: the universal jet complement

For noncommutative A the two-sided jet A ⋉ Ω¹_u(A), Ω¹_u = ker(m: A⊗A → A), still splits over A
(a ↦ a ⊗ 1 is a section of m). So dim Ω¹_u = (dim A)² − dim A, and for the quantum dimension
d = dim_q A (multiplicative on ⊗, additive on ⊕): dim_q Ω¹_u = d(d − 1). Over a domain this vanishes
iff d = 0 or d = 1. So for the QOU algebra the unknot test of conj:descended-level-zero becomes:
is dim_q A ∈ {0, 1}? Not computed yet (needs the categorical dimension of A in C, not the
normalised Markov trace). Whether the comultiplication restricts along r (lem:descent step 2) for
noncommutative A remains open. Lean attempt blocked: Mathlib.LinearAlgebra.TensorProduct.Finite is
missing from the olean cache here.

**dim_q A for the QOU algebra.** By quantum Peter–Weyl (fluid-dynamics/quantum-peter-weyl), A = ⊕_j V_j ⊗ V_j^*
with dim_q(V_j ⊗ V_j^*) = [2j+1]_q², so formally d = Σ_j [2j+1]_q², which diverges at q > 1. Every
partial sum over j ≤ J with J ≥ 1/2 is ≥ 1 + [2]_q² > 1, so no positive truncation gives d ∈ {0, 1}.
The unknot test is therefore not decided without a regularisation of dim_q A (a choice); with any
regularisation that keeps the partial sums' positivity it fails. Recorded as the open part of
qou-m2tr.

## 8. qou-m2tr follow-up (Dec 5): descent without commutativity; regularised dim_q A = 0

- `QOU/LiftingDescent/DescentByNaturality.lean`: R∘L = id and X∘L = L∘Y give R∘X∘L = Y; intertwiners
  compose. With L = ℓ^{⊗k}, R = r^{⊗k}, naturality of the braiding makes the braid integrand descend
  for any A, commutative or not. prop:descended-counted-once no longer needs lem:descent step 2 for
  braid integrands.
- `QOU/LiftingDescent/RegularDimension.lean`: h²[n]² = q^{2n} + q^{−2n} − 2. The shift-invariant values
  of Σ q^{2n} and Σ q^{−2n} sum to −1 (`geometric_pair_sum`); Σ 1 has no shift-invariant value
  (`constant_has_no_shift_value`); the regularised Σ[n]² is 0 iff the constant part is −1/2 = ζ(0)
  (`regular_dim_zero_iff`). Under zeta regularisation dim_q A = 0, so dim_q Ω¹_u = d(d−1) = 0 and the
  unknot test of conj:descended-level-zero passes. Every truncation fails it. The regularisation is
  the one choice. Observation only: d = 0 matches the zero vacuum mass.
- Still open: the transient traces of knotted words (J_{Ω¹}(K) for K nontrivial) in the regularised sense.

## 9. Knotted transients in the Habiro evaluation (Dec 11 2026)

Owner card 2026-12-11 (`cmsg_01CLiYvjTLE97k3bqmy2GDQM2pK5oHzN4MCfj14kydSCYQ`), verbatim option:
*"Habiro cyclotomic evaluation"*.

Why a choice was needed. The zeta rules of section 8 (geometric families continued as
x/(1−x), constant families summed with ζ(0) = −1/2) give 0 for the unknot only at framing 0. At
framing −1, Σ_N [N]² t^{N²−1} converges t-adically to 1 + O(t). Applied to the trefoil's Gaussian
terms, a tail split gives J_A^reg(3_1) = −1/2 − 3t² − … (notes and scripts in
`/mnt/project-files/m2tr-2026-12-11/`). So the zeta rules alone do not settle the question.

Habiro evaluation. Write J'_N(K) = Σ_k C_k(K) P_k(N) with P_k(N) = Π_{i=1}^k {N+i}{N−i}
(Habiro 2008; the corpus's `QCalculus/HabiroCyclotomicSeries.lean` has the trefoil
coefficients). Every P_k is a Laurent polynomial in x = q^N, even under N ↦ −N, and it vanishes
at N = 1, …, k. So Σ_N exchanges with Σ_k term by term, and each N-sum is an even exponential
polynomial with no Gaussian part.

- For A: the k-th term is Σ_N [N]² P_k(N). Its weight is even and vanishes at N = 0.
- For A ⊗ A: the channel sum F(M,N) = Σ_{k = M−N+1, step 2}^{M+N−1} [k] P_j(k) is odd in each
  of M and N, because the summand is odd in k and the range reverses under N ↦ −N. So
  [M][N] F(M,N) is even in each variable and vanishes at M = 0 and at N = 0, in either order of
  summation.

Lean (`QOU/LiftingDescent/HabiroTransientVanish.lean`, ring-first, no sorry):
`geometric_regular_pair` (w_m + w_{−m} = −1), `even_regular_sum` (2·reg Σ f = −f(0)) and
`even_regular_sum_eq_zero`. Every Habiro term of J_A and of J_{A⊗A} therefore regularises to 0,
so J_{Ω¹} = J_{A⊗A} − J_A regularises to 0 on every knot. In the Habiro evaluation, the literal
display of conj:descended-level-zero (all transients traceless) holds for every knotted word.
The evenness and channel-oddness steps are in prose; the Lean carries the regularisation
identity. Restating the conjecture needs the owner's card.

## 10. Item 5 reduced to one sign (2026-12-18)

Owner card tap 15:40:59Z Dec 18 (cmsg_01CLiYvjTLE97k3bqmy2GDQMGRMVCto3ytZR5wWbNgi3Ti), "Lean the swap, record reduction".

- **Swap (proved).** Replacing q by −q sends t ↦ −t and h ↦ −h. Each exponent n(2m+1) has the parity of n, so S_n ↦ (−1)ⁿ S_n. Hence n times the xⁿ-coefficient of the exclusion slot at −q equals that of the bosonic slot at q, term by term in t. Lean: `QOU/MassTheory/MTower/SlotStatisticSwap.lean` (`levelSeries_rescale_neg_one`, `exclusion_neg_eq_bosonic`), CommRing, no division, standard axioms only.
- **Reduction.** The two statistics are one slot read at the two square roots of q². Equivalently, the bosonic slot is the exclusion slot (prefactor h(−q)) on the ladder −q^{−(2m+1)}, the K-weights of the type −1 Verma module. The derived levels (de-framing by the ribbon twist) are type 1. So item 5 is equivalent to: the slot is the log-determinant log det(1 + xK) of the derived module. That is still an assumption, not a derivation.
- **Open lead (two-sided ladder).** Adding the mirror ladder completes the exclusion product, with the Euler factor, to the Jacobi triple product Σ_{n∈ℤ} xⁿ t^{n²}. That sum converges t-adically for every x ≠ 0, so it is total in both orientations. The bosonic two-sided product has poles at x = t^{±(2m+1)} and an Appell–Lerch expansion that depends on the annulus. If bar covariance forces the two-sided ladder, item 5 follows. This is not yet shown.

### 10a. Theta lead worked (2026-12-18, owner card "Try theta lead, then one PR")

- **Product-level bar covariance adds nothing.** c_n = 1/[n] is bar-invariant as a rational function, so for either statistic the x-series Σ s^{n+1}xⁿ/(n[n]) is bar-invariant as a series. The formal bar image of the product, Π(1 + x q^{2m+1}), does not converge for q > 1 and is not the continuation; the zeta-regularised prefactor (Hurwitz ζ(0, 1/2) = 0, so x^{#levels} = 1) treats both statistics alike. Bar covariance therefore does not force the two-sided ladder. **The lead does not derive item 5.**
- **Correction (same day).** A first draft claimed "exclusion ⇔ the orientation is a pure convention". That is wrong in context: item 10 of rem:mtower-assumed-principles already derives the orientation x_k = 1/R̂_k *from* item 5 (the Borromean core's R̂_1 is undefined at a real zero of its Markov numerator in (1, 2), where x_1 = 0 stays defined), so the orientation is not a free bit. What stands is the swap of §10: item 5 is the sign of q in the slot. The singularities of the bosonic slot at x = q^{2m+1} are the t-adic divergence already recorded in SlotStatisticTAdic.
- **Theta (record only).** Two-sided, the exclusion ladder with the Euler factor is Σ_{n∈ℤ} xⁿ t^{n²}, which is orientation-symmetric (x ↔ 1/x). The bosonic two-sided product is reciprocal-theta / Appell–Lerch, with poles at x = t^{±(2m+1)}.

### 10b. q-Askey moment-problem route (2026-12-18, owner card "Yes, after the swap PR")

- **The slot's own measure is statistic-blind.** f(x) = ∫ ℓ(xK) dμ(K) with μ = h Σ_m δ_{q^{−(2m+1)}}, whose moments are c_n = 1/[n]. μ has compact support in (0, q⁻¹], so it is determinate (Hausdorff) and is the same for both statistics. The statistic sits only in ℓ.
- **Two-sided ladders are the two q-Hermite families** (checked symbolically to order t⁵, q³; script /tmp/sw/askey.py, copied to /mnt/project-files/m2-item5-2026-12-18/). The bosonic two-sided product 1/((tz;q)_∞(t/z;q)_∞) is Rogers' generating function of the continuous q-Hermite polynomials (Rogers 1894; Askey–Ismail 1983). The exclusion two-sided product (−tw;q)_∞(t/w;q)_∞ is the generating function Σ h_n(x|q) q^{n(n−1)/2} tⁿ/(q;q)_n of the q⁻¹-Hermite polynomials, x = (w − 1/w)/2 (Askey 1989; Ismail–Masson 1994). The two families are exchanged by q ↦ 1/q (h_n(x|q) = i^{−n}H_n(ix|q⁻¹)), the Askey-scheme form of the swap of §10.
- **Determinacy points the other way.** Continuous q-Hermite (bosonic) has a unique orthogonality measure on [−1, 1]. q⁻¹-Hermite (exclusion) has an indeterminate moment problem with theta-function N-extremal measures. So requiring a determinate moment problem would select the **bosonic** statistic, against item 5, while totality selects exclusion. Both criteria read the same growth dichotomy (an entire generating function ⇔ coefficients ~ q^{−n²} ⇔ indeterminacy). Picking one by its outcome would be choosing by the answer. **The route does not derive item 5.** It shows that item 5 ⇔ "the slot's two-sided completion is the q⁻¹-Hermite (indeterminate) side of the Askey q ↦ 1/q duality".
