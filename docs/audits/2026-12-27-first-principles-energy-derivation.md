# The energies from first principles: what is derived, what is assumed, where it stops

Date: 2026-12-27. Thread "Derive the energies from first principles". Issue #20051, draft PR #20052. Bean `qou-imr0`.

**Scope.** This is a record of a derivation in progress. It changes no block of the paper. No measured value was used or compared while deriving. A rule marked *adopted* was chosen by the owner for this derivation only (`docs/coordination/owner-rulings.md`); it is an assumption, not a result.

**Status words.** *Lean*: a file compiled with no `sorry` and standard axioms, kept with the thread and not in this repository unless a path is given. *By hand*: a written argument, not formalised. *Computed*: numerical. *Open*: a named missing statement.

## 1. Summary

1. The postulates and the frame coaction give an operator and its levels. They do not give a rest energy, a position, a distance or a force.
2. With the adopted rules, a pair of nucleons of isospin 0 is one word, and it is bound with no strength put in. A pair of isospin 1 needs an additional pull.
3. The energy rule "-κ log(trace)" cannot give a positive rest energy to both electron and nucleon at real q > 1 (§4).
4. The rule now adopted repairs this: the energy is the **spread of the logarithm of the braid** (§5). It is positive, additive, unchanged by framing and equal for mirror images at every real q > 1. It is an assumption, not a result.
5. Under the spread, as under the log rule, joining nucleons does not release word energy near q = 1 while each nucleon keeps its own word (§6). So the third nucleon is still not held firmly. **The plain attraction between touching nucleons is the main missing piece.**

## 2. The chain, step by step

| Step | Status | Source or missing statement |
|---|---|---|
| Fibre of rank two; crossing σ = q - e; one Markov trace | proved in the paper, with the hypotheses named there | `prop:transcription-fibre-rank-two`, `prop:fusion-rule-semisimple`, `thm:jones-markov-trace` |
| Operator D = q⁻¹N + (1 - q⁻¹)P | follows from the universal frame coaction and the least calculus (postulate and cited classification) | issue #20051 |
| Which state a braid word gives | open | the operator commutes with every braid, so it cannot tell two words on the same strands and isospin apart |
| Rest energy of a word | does not follow; a rule is adopted | §3 to §5 |
| Position and distance | adopted reading: strands are links of a network; three dimensions for the nucleon only | that a loop is a place; the unit of length |
| Isospin energy of a nucleus | adopted: one word per cluster of touching nucleons | §6 |
| Plain pull between touching nucleons | adopted as a form; strength u open | §6, §7 |
| Motion | K = 1/(4Mℓ²), by hand | the rest energy M and the length ℓ in edges; how a hop acts on the word |
| Four labels per place, and exclusion | one statement gives the count 4, 6, 4, 1 for nucleons in one place (Lean) | why the full twist of the whole nucleus is 1; several places |
| Coulomb energy per site for q² ≠ 1 | open; the owner adopted neither averaging nor a correction at q = 1 | which state of an isospin level carries the charge |
| Binding, beta and alpha energies | do not follow | the open steps above |

## 3. Why the operator gives no rest energy

*Lean, `ConeFormExcluded.lean`.* If P is the closure of N, then tr(NP + PN) = 2 tr(P²) for every word and every state that closes the spinor strand. The paper's route to a rest energy needs the traced square to be a multiple of the cone form, which has no mixed term. That forces the form to vanish. So the rest energy needs a further statement.

*Lean, `RestEnergyLog.lean`.* If the energy is a continuous function of the trace, and separate words add, then it is -κ log(trace). It cannot be the trace itself: two separate copies would not add. The logarithm was already found in `2026-11-28-charge-sector-log-energy.md`. The premise that the energy is a function of the trace was adopted at 11:29 UTC and dropped at 12:13 UTC (§5). κ is the unit of energy and cannot be derived from postulates without a unit.

## 4. The sign problem

Let b be a pure braid with linking numbers l_ij, and z = log q. Correct the trace m(b) by the linking numbers, so that mirror images agree.

**Statement (by hand).** As z → 0,

- -log|m(b)| = -(3/2) Re(z²) Σ l_ij² + higher order;
- if every l_ij is 0, -log|m(b)| = 12 Re(z⁴) Σ μ_ijk² + higher order, with μ_ijk the triple linking numbers (Milnor).

*Why.* To leading order -log|m| is fixed by the variance of the generator of b. At first order the generator is a sum of 2 l_ij times the exchange of strands i and j. In the trace, exchanges of different pairs are uncorrelated, and each has variance 3/4. If all l_ij vanish, the generator starts with one commutator of exchanges per triple. Those of different triples are uncorrelated too, and one nucleon word fixes the size. *Computed:* 17 words on up to six strands agree on the unit circle; the electron and nucleon words agree in seven directions of z.

So with one κ > 0, at real q near 1, **the electron comes out negative and the nucleon positive.** Both are positive only when z lies within 22.5 degrees of the imaginary axis. On the unit circle itself every pure braid has rest energy zero or more, because the crossing is unitary. The owner's correction, "we cant limit q to unit circle", rules that out as a repair.

## 5. The adopted rule: the spread of the logarithm

Adopted by the owner on 2026-12-27, 12:13 UTC, for this derivation only. It replaces -κ log(trace).

Take a word on n strands. Its blocks J have trace weights [2J+1]/[2]ⁿ for each eigenvalue, and the weights add up to 1. Let λ_i be its eigenvalues, with logarithms followed continuously from q = 1. Define

**E(b) = (κ/2) Σ w_i |log λ_i - mean|².**

| Property | Status |
|---|---|
| Unchanged by a framing factor | Lean, `spread_shift` |
| The mirror image has the same energy | Lean, `spread_mirror`, given that its logarithms are the negatives |
| A word repeated k times has k² times the energy | Lean, `spread_scale` |
| Separate words add | Lean, `spread_add` |
| Zero or more when the weights are | Lean, `spread_nonneg` |
| Depends only on the conjugacy class | by hand: eigenvalues and weights do |
| Near q = 1: (3/2)κz² Σ l_ij², or 12κz⁴ Σ μ_ijk² if all l_ij = 0 | by hand, as in §4; now positive for real z too |

The Lean statements are for any weights of total 1 and any function in place of the logarithm (`SpreadEnergy.lean`; framing, repetition and additivity over any commutative ring). That the weights and logarithms are those of a braid is the reading.

Exact for the electron word σ²: E = 8κz²[3]/[2]⁴.

Computed, in units of κ:

| q | electron | antielectron | σ⁴ | σ⁶ | nucleon |
|---|---|---|---|---|---|
| 1.1 | 0.0135 | 0.0135 | 0.0542 | 0.1219 | 0.0010 |
| 1.2 | 0.0488 | 0.0488 | 0.1951 | 0.4389 | 0.0138 |
| 1.4 | 0.1573 | 0.1573 | 0.6291 | 1.4156 | 0.1839 |
| 1.8 | 0.4084 | 0.4084 | 1.6334 | 3.6752 | 2.6307 |

**Isospin energy by the same rule.** For a spinor strand linked once round isospin n/2,

E(n) = 2κ(n+1)² z² [n][n+2] / ([2]²[n+1]²),

which tends to (κ/2) n(n+2) z² as q → 1. With -κ log(trace) on the unit circle this energy falls again at large isospin, and large groups of neutrons then bind by themselves. With the spread that does not happen in the cases computed (n up to 199, six values of q from 1.02 to 2.5).

**What is against it.**

1. It gives up the reading "energy = log of the trace". It agrees with that rule only to leading order, and only on the unit circle.
2. It is not shown to be the only rule with these properties.
3. It is not unchanged when a strand is added by a Markov move: σ on two strands closes to a single unknotted loop and has a positive spread. So it belongs to a braid class at a fixed number of strands, not to the closed link.
4. It needs positive weights. General complex q is not covered.
5. Following the logarithm from q = 1 is a choice when eigenvalues pass through -1 or meet.
6. Repetition gives σ², σ⁴, σ⁶ the exact ratios 1 : 4 : 9 at every q. That is a consequence, not a fit, and it was not compared with any mass.

## 6. Light nuclei

Adopted: each connected cluster of touching nucleons is one word with one spinor strand; its isospin energy is E(2T); plus u for each touching pair. A nucleons of isospin T, at rest, release A·E(1) - E(2T) + u·(touching pairs).

1. **Two, three and four nucleons release 2, 2 and 4 times E(1) at u = 0,** for any rule E with E(0) = 0. The third nucleon adds nothing.
2. **E₄ = 2E₃ for every u at rest** (Lean, `OneWordRatios.lean`, for the operator's form of E). Only motion can change this.
3. **The word energy does not supply an attraction near q = 1 (by hand).** Suppose that deleting the other nucleons' strands gives back each nucleon's word. Then its l and μ are among those of the joined word, and squares only add. So at leading order joining costs energy or changes nothing; it never releases any. If the nucleons may rearrange but the total Σμ is conserved, the same holds, because the μ are whole numbers and Σμ² ≥ Σμ. Whether rearrangement conserves that total is open.
4. **Two neutrons.** At rest, isospin 1 costs E(2) - 2E(1), and joining can release at most the word energies of both. With the spread rule the cost is larger at q = 1.05, 1.1, 1.15 and 1.2, so the pair is not bound there whatever the joined word is. At q = 1.25 and 1.3 the bound does not decide. (Computed; u = 0.)
5. **A strand linked round whole nucleons cannot supply u either.** Its weight is 1 on isospin 0, for any colour, but the deuteron and the alpha have 1 and 6 touching pairs.
6. **With motion** (computed at given K and u, which are not derived, with the operator's isospin energy near q = 1): the third nucleon is held weakly or not at all at u = 0, and firmly at K = 0.3, u = 2. The lowest three-nucleon level has spin 1/2, given ordinary spin at q = 1.
7. **The isospin energy and the cell weights of the binding model exclude each other for nucleons at rest:** matching them needs ρ = -2, and ρ² = [2][3]/[4] is positive with ρ > 0 in the model.

## 7. The pressure as the source of the pull

The paper forces a shunt q + 1/q - 2 on the graph of colour levels (`prop:aether-shunt-forced`). If the same shunt holds in space, which is an assumption:

- at real q > 1 the pressure of a source falls by 1/q per edge, so a pull with a range follows, and the energy per nucleon stays finite in a large nucleus;
- on the unit circle the shunt is negative, the field is a wave that starts as 1/r, and the energy per nucleon keeps growing with size until the nucleus reaches about k/2 edges, for q = exp(iπ/k).

So real q is the better setting for the pull too. Equal sources attract in the Gaussian form, which the paper states as a hypothesis. **The unit of length comes first.** κ is an energy, and the crossing clock gives a tick τ, with one edge crossed by light in one tick. Among the adopted statements, those with κ do not contain τ and those with τ do not contain κ. So the number κτ is free: any value satisfies all of them (by hand). It fixes how many edges apart two nucleons must be to be held.

- A pair of isospin 0, held only when touching at m edges, needs 2E(1) > 7.80 K, with K = 1/(4Mℓ²). Near q = 1, E(1) and M are both of order κz², so m stays finite as q → 1 only if κτ grows like 1/z².
- *One statement that does this, not adopted:* the turn of the nucleon word per tick is its word energy. Its turn W, over 6 ticks, satisfies 2 sin(W/2) = h²√[3] with h = q - 1/q (Lean, `NucleonClock.lean`), and its word energy is κW²/[2]². Then κτ = [2]²/(6W), and the needed distance is m = 6.8 edges as q → 1, 6.6 at q = 1.1 and 5.2 at q = 1.4, with u = 0 (computed). The pressure reaches 1/log q edges, 10.5 at q = 1.1, so it reaches a neighbour. With touching nucleons two edges apart the pair is not held at these q. On 2026-12-27, 11:24 UTC, the owner chose to keep looking rather than take the turn as the rest energy.

**The strength does not follow from the rest energy:** in that form a source's own energy and the energy of a pair have the same sign, so sources that attract have negative own energy.

## 8. Open statements, in order of effect

1. **The strength u** of the pull between touching nucleons, or a proof that motion and the isospin energy do without it.
2. **Why the spread:** a statement that forces this rule and no other.
3. **Which braid joins two touching nucleons,** and what a rearrangement conserves.
4. **How a hop acts on the word.** The computations took the overlap to be 1.
5. **The number κτ, and the distance between touching nucleons in edges.** With M they give K (§7).
6. **Why the full twist of a whole nucleus should be 1,** and exclusion over several places.
7. **Which state of an isospin level carries the charge,** from five nucleons on, for q² ≠ 1.

## 9. Literature and corpus

- V. Jones, *Index for subfactors* (1983): the trace is positive for every number of strands at q = exp(iπ/k). Cited from memory.
- S. Majid, arXiv:math/9810038, Prop. 2.4: the braided adjoint coaction. In the bibliography.
- I. Heckenberger and K. Schmüdgen (1998): classification of the calculi. Cited from memory.
- M. Kotani and T. Sunada; J. Baez, *Topological Crystals*, arXiv:1607.07748: a crystal from a finite graph. From a search, not read in full.
- J. Milnor: triple linking numbers. From memory.
- One web search (2026-12-27) for the spread of the logarithm of a braid in the Markov trace found no direct source. That is not a proof of novelty.
- Corpus: `2026-11-28-charge-sector-log-energy.md` has the logarithm; `2026-12-10-second-cumulant-double-row.md` treats a different second cumulant, of a transfer matrix the corpus does not define. No earlier use of the spread as a rest energy was found by a text search; a full corpus check was not made.
