# The energies from first principles: what is derived, what is assumed, where it stops

Date: 2026-12-27. Thread "Derive the energies from first principles". Issue #20051, draft PR #20052. Bean `qou-imr0`.

**Scope.** This is a record of a derivation in progress. It changes no block of the paper. No measured value was used or compared while deriving. A rule marked *adopted* was chosen by the owner for this derivation only (`docs/coordination/owner-rulings.md`); it is an assumption, not a result.

**Status words.** *Lean*: a file compiled with no `sorry` and standard axioms, kept with the thread and not in this repository unless a path is given. *By hand*: a written argument, not formalised. *Computed*: numerical. *Open*: a named missing statement.

## 1. Summary

1. The postulates and the frame coaction give an operator and its levels. They do not give a rest energy, a position, a distance or a force.
2. **By the owner's ruling of 12:20 UTC the energy of a state is what the q-ILP minimises** (§5): crossings first, then the full-trace action, on a fixed number of strands with inactive pairs.
3. It gives a rest cost that is positive, additive and equal for mirror images at every q: the number of crossings.
4. **It gives no attraction between nucleons.** Two nucleons together cost exactly as much as two apart, for pn, nn and pp, and any braid that really joins them costs more.
5. **One number from its two levels needs a new constant,** the energy of a crossing measured against κ. The length of an edge stays free.
6. What it lacks, and what could be added to it, is listed in §5.4 and §5.5. The pull is to be weighted by quantum pressure on the nucleon graph (§5.6), which has to lie on Bring's surface or a quadratic extension of it (§5.8, §5.9).

## 2. The chain, step by step

| Step | Status | Source or missing statement |
|---|---|---|
| Fibre of rank two; crossing σ = q - e; one Markov trace | proved in the paper, with the hypotheses named there | `prop:transcription-fibre-rank-two`, `prop:fusion-rule-semisimple`, `thm:jones-markov-trace` |
| Operator D = q⁻¹N + (1 - q⁻¹)P | follows from the universal frame coaction and the least calculus (postulate and cited classification) | issue #20051 |
| Which state a braid word gives | open | the operator commutes with every braid, so it cannot tell two words on the same strands and isospin apart |
| Rest energy of a word | does not follow; the q-ILP is adopted as its source | §3 to §5 |
| Position and distance | adopted reading: strands are links of a network; three dimensions for the nucleon only | that a loop is a place; the unit of length |
| Isospin energy of a nucleus | adopted earlier: one word per cluster of touching nucleons; not given by the q-ILP | §5.4, §7 |
| Plain pull between touching nucleons | adopted as a form; strength u open | §5.5, §7, §8 |
| Motion | K = 1/(4Mℓ²), by hand | the rest energy M and the length ℓ in edges; how a hop acts on the word |
| Four labels per place, and exclusion | one statement gives the count 4, 6, 4, 1 for nucleons in one place (Lean) | why the full twist of the whole nucleus is 1; several places |
| Coulomb energy per site for q² ≠ 1 | open; the owner adopted neither averaging nor a correction at q = 1 | which state of an isospin level carries the charge |
| Binding, beta and alpha energies | do not follow | the open steps above |

## 3. Why the operator gives no rest energy

*Lean, `ConeFormExcluded.lean`.* If P is the closure of N, then tr(NP + PN) = 2 tr(P²) for every word and every state that closes the spinor strand. The paper's route to a rest energy needs the traced square to be a multiple of the cone form, which has no mixed term. That forces the form to vanish. So the rest energy needs a further statement.

*Lean, `RestEnergyLog.lean`.* If the energy is a continuous function of the trace, and separate words add, then it is -κ log(trace). It cannot be the trace itself: two separate copies would not add. The logarithm was already found in `2026-11-28-charge-sector-log-energy.md`. The premise that the energy is a function of the trace was adopted at 11:29 UTC and dropped at 12:13 UTC (§6). κ is the unit of energy and cannot be derived from postulates without a unit.

## 4. The sign problem of the log rule

Let b be a pure braid with linking numbers l_ij, and z = log q. Correct the trace m(b) by the linking numbers, so that mirror images agree.

**Statement (by hand).** As z → 0,

- -log|m(b)| = -(3/2) Re(z²) Σ l_ij² + higher order;
- if every l_ij is 0, -log|m(b)| = 12 Re(z⁴) Σ μ_ijk² + higher order, with μ_ijk the triple linking numbers (Milnor).

*Why.* To leading order -log|m| is fixed by the variance of the generator of b. At first order the generator is a sum of 2 l_ij times the exchange of strands i and j. In the trace, exchanges of different pairs are uncorrelated, and each has variance 3/4. If all l_ij vanish, the generator starts with one commutator of exchanges per triple. Those of different triples are uncorrelated too, and one nucleon word fixes the size. *Computed:* 17 words on up to six strands agree on the unit circle; the electron and nucleon words agree in seven directions of z.

So with one κ > 0, at real q near 1, **the electron comes out negative and the nucleon positive.** Both are positive only when z lies within 22.5 degrees of the imaginary axis. On the unit circle itself every pure braid has rest energy zero or more, because the crossing is unitary. The owner's correction, "we cant limit q to unit circle", rules that out as a repair.

## 5. The q-ILP as the source of energy

**Setup** (`def:confinement-ilp`, `def:confined-particle`, and the extension with inactive pairs in the thread "Review the classified vertex operators"). The variable is a braid word on a fixed number of strands. Constraints: every live block character is nonnegative, particles are neutral (all pairwise linking numbers of their strands are 0; for a nucleon), and the active strands contain a colourless state. Objective: fewest crossings, then least full-trace action.

### 5.1 One number

- The two levels are an order, not a number. Any energy that keeps the order has the form E = ε·(crossings) + κ·log(action), with ε large enough against κ. The logarithm is needed because crossings add over separate words and the action multiplies.
- **So one new constant is needed, the ratio ε/κ,** and nothing in the setup fixes it. One of the two is the unit of energy.
- With the crossing clock a word of c crossings lasts c ticks. That makes c a duration, not an energy. It does not fix ε, and it does not fix the length of an edge.

### 5.2 Signs, mirror images, separate words

| Word | Crossings | Full trace at q = 1.11 |
|---|---|---|
| one free strand | 0 | 2.011 |
| electron σ₀σ₁σ₀ | 3 | 5.621 |
| its mirror image | 3 | 3.005 |
| muon σ₀⁴σ₁⁻¹ | 5 | 4.285 |
| nucleon (σ₀σ₁⁻¹)³ | 6 | 8.120 |
| its mirror image | 6 | 8.120 |

- **Crossings:** never negative, equal for mirror images, additive. They do not depend on q. Proton and neutron tie.
- **Action:** the electron and its mirror image differ for q ≠ 1, because the trace of the mirror word is the trace at 1/q. The nucleon and its mirror image agree.
- The number of crossings belongs to a word on a given number of strands. The Hopf link costs 3 as σ₀σ₁σ₀ and 2 as σ₀².

### 5.3 Two nucleons cost at least as much together as apart

**(a) If each nucleon keeps its own word.** Deleting the strands of B removes crossings and adds none. If what is left is allowed for A, and the same for B, then c(joint) ≥ c(A) + c(B), and the two words side by side reach it. So the joint minimum is the sum. This is the owner's ruling of 2026-11-15 that each particle passes the test alone. *Lean, `NoCrossingRelease.lean`: `crossings_split` and `min_adds`, for the count and the minimum; that deletion acts this way on braids is by hand.*

**(b) If the nucleons may rearrange completely.** Ask only that the whole is neutral and that no strand can be pulled free.

*Claim (by hand).* A neutral braid in which none of n strands can be pulled free has at least 2n crossings on those strands. *Proof.* A strand meets every other strand as often with + as with -, so its number of crossing ends is even. With none it is free. With two it meets one strand only, once + and once -. A strand that crosses to the other side and back with opposite signs stays on the same side of the one it meets (always in front, or always behind), and it meets nothing else, so it can be lifted off. So each strand has at least four ends, and a crossing has two (`two_mul_le`, Lean). Inactive or active pairs do not help: their ends only add. ∎

A nucleon reaches this bound: 6 for 3 strands. So A nucleons cost at least 6A crossings however they rearrange, and A separate nucleons cost exactly 6A.

*Computed.* At exactly 2n crossings the pairs that meet form cycles. All single cycles on n = 4, 5 and 6 strands were listed; none gives a non-trivial braid. Only n = 3 does. So on six strands, 12 crossings means two separate nucleons, and any joined neutral word costs more. The paper's own two-nucleon program agrees: its cheapest bonded word costs 16 with the character test and 20 with the matrix test (`knots-particles-confinement/collision-lagrangian-height.md`).

*Found independently by the vertex-operator thread:* the shortest joined neutral word has 16 crossings, by a hand proof and an example. A single linked loop between the nucleons costs 14. Its action is lower than side by side in one direction (0.77 against 1 at q = 1.11), so with the action first it would bind, but nn and pp as well as pn.

**(c) The second level does not help.** Among the words that tie at 12 crossings all are two separate words, and the action of separate words is the product. So the energy together is the energy apart.

The proof uses nothing about isospin, so pn, nn and pp agree, and many neutrons do not bind either. Nothing binds.

### 5.4 Every energy rule in use, against the q-ILP

| Rule | With the q-ILP |
|---|---|
| Rest energy: -κ log(trace), then the spread | replaced by crossings, then action. Mirror images agree at the first level only |
| Isospin energy of one word | **gap.** The program picks a word, and a word commutes with isospin, so it cannot see the total isospin |
| Pressure, and the plain pull u | **gap.** There is no attraction (§5.3) and no distance |
| Coulomb energy | **gap.** The nucleon words carry no term for charge, and there is no distance |
| Motion of nucleons | **gap.** Words have no places |
| Binding, beta and alpha energies | follow from the rows above, so gaps |
| `def:q-energy` (rest value = trace) and its held rewording | would need new wording. The paper stays as it is until the owner has seen it |

### 5.5 What could be added to the q-ILP

| Addition | Kind | Derived or chosen | What it gives |
|---|---|---|---|
| Total isospin T as a block variable, like the colour block | variable | derived in form: the full trace over one block is [2T+1] times the character | κ log[2T+1]. If joined nucleons are one block and separate ones are not, two release 2 log[2] at T = 0 and log([2]²/[3]) at T = 1. **It fails:** T = 1 binds too, and the release of many neutrons, A log[2] - log[A+1], grows with A. It also stays below the cost of joining |
| -u for each touching pair | objective | chosen, with a free constant | the pull by hand. This is the added pull that the q-ILP was meant to avoid |
| Superpositions of words instead of one word | variable: amplitudes | chosen; the amplitude of the emitting braid σ² is derived, proportional to h = q - q⁻¹ | see below |
| Charge, as the ruled term QPair·hol | objective | chosen | no fall-off with distance |
| Places | variable | chosen ("links are strands") | needed for motion, range and Coulomb |

**Superpositions.** A program that picks one word only sees diagonal values. In quantum mechanics a pull from exchange comes from mixing: the ground state is lowered by (amplitude)²/(cost of the excited state). Here the excited state is an active pair, 2 crossings above, and the amplitude is proportional to h.

- *One isospin pair shared by two nucleons, second order, near q = 1 (by hand):* the lowering is proportional to T(T+1). The part that needs both nucleons is attractive for T = 1 and repulsive for T = 0. **That is the wrong way round for a bound pn pair and unbound nn.**
- *One colour pair:* no effect between two nucleons at second order, because each is colourless.
- *Colour pairs near q = 1 (second order, `colour_exchange.py`; v is the emission amplitude, D the cost of an active pair).* It depends on which quarks may emit:
  - **All quarks alike: exactly nothing,** to every order. The emission operator is then the total colour of a nucleon, which is zero.
  - **Only the quark next to the pair's strand,** which is what a cost of 2 crossings allows: each two nucleons release (2/3) v²/D. This is a pull that comes from the braids. But it is the same for pn, nn and pp, it is the same for every pair of nucleons at any separation, so it grows as A(A-1)/2 and does not saturate. And the nucleons turn into octets at no crossing cost.

**So mixing words gives a pull only together with places.** If strands can cross only where their nucleons touch, a pull of the second kind acts between touching nucleons only. That is the form u of §7, with u of order h² against the cost of a crossing. It would still need the constant ε, a cost for octets, and an isospin part to separate pn from nn. *Not derived and not computed.*

### 5.6 Quantum pressure on the nucleon graph

The owner, 12:30 UTC: the pull is not limited to touching nucleons, and it needs a weight from the topology of the nucleon graph. This replaces the proposal above that strands cross only where nucleons touch. The paper's quantum pressure supplies such a weight (`prop:field-sum-quantum-pressure`): a unit source at y makes the field **G(x, y) = (L + m²)⁻¹** at x, with L the graph Laplacian and m² = q + 1/q - 2 the forced shunt. G adds up all walks from x to y on the graph, so it depends on the topology. That the pull between two nucleons is proportional to G is our reading. That equal sources attract is the paper's Gaussian hypothesis.

*A link to mixed words (by hand).* If an active pair can also step along the graph, at amplitude 1 per edge and with cost m² above its lowest value, then the exchange of one pair between x and y has the weight G(x, y). So "pressure" and "exchange of a pair" have the same form.

**(a) The empty sites must carry the field too.** If the nucleons are the only nodes, then m² Σ_y G(x, y) = 1 at every node (part (b) of the proposition). The total field energy, each nucleon's own part included, is then the same for every graph, and nothing binds. With the nucleons inside a larger network, a nucleon's own part is the same everywhere, and the pairs give the binding.

**(b) Topology, pairs only** (computed, nucleons as the only nodes, sum of G over pairs):

| q | chain of 4 | star of 4 | square | tetrahedron |
|---|---|---|---|---|
| 1.1 | 163.8 | 163.9 | 164.4 | 164.6 |
| 1.5 | 7.97 | 8.02 | 8.42 | 8.64 |
| 2.5 | 1.042 | 1.038 | 1.220 | 1.361 |

Closed loops help, and the tetrahedron is best. Near q = 1 the differences are small.

**(c) Inside a face-centred network** (computed; box of radius 11 with free ends; touching pair = 1):

| q | next neighbours | twice the touching distance | per nucleon, A = 4, 13, 43, 141 |
|---|---|---|---|
| 1.1 | 0.63 | 0.43 | 1.4, 4.5, 10.5, 22.3 |
| 1.5 | 0.58 | 0.37 | 1.4, 4.3, 9.4, 18.4 |
| 2.5 | 0.47 | 0.26 | 1.4, 4.0, 7.6, 12.6 |
| 5 | 0.35 | 0.15 | 1.3, 3.6, 6.0, 8.6 |

- **Size.** The energy per nucleon has a finite limit, at most 1/(2m²) times the coupling, but it is reached only when the nucleus is much larger than the range. The range is about 1.4/log q touching distances for q near 1, so about 15 at q = 1.1. For smaller nuclei the energy per nucleon still grows with A.
- **Shape.** For 141 nucleons the round shape has the most pull at each of these q. Stretching by 1.5 loses 2 to 2.5 percent, stretching by 2.5 loses 10 to 13 percent. **So this pull alone never deforms a nucleus.** A changing shape needs something that opposes it: Coulomb repulsion, motion, or a weight that depends on isospin.

**(d) Which nucleons touch** should not be put in. The arrangement becomes a variable of the program, with one nucleon per site, and the least energy selects it.

**Open:** the strength of the source, the length of an edge against the distance between nucleons, and what opposes the pull (§5.7).

**Checked against PR 21207 (28 December).** `StaticEnergyQuadraticAction.static_pair_le` bounds the energy of two opposite static charges, for a gauge action quadratic in the field, by a constant that does not depend on their distance. So that order gives no pull that grows with distance. No step here uses such a pull: the pressure pull is proportional to G(x, y), which is at most G(x, x) and falls off with distance for q ≠ 1 real, and the other pulls act at contacts. The theorem gives neither the sign nor the strength of a pull that falls off, so those stay open.

### 5.7 The program chooses the arrangement, and what opposes the pull

*Computed before the ruling that nucleon graphs lie on Bring's surface; §5.8 says what survives.*

All computed on the face-centred network; scripts `arrangement.py` and `motion_shape.py` in the thread's folder. No measured value was used.

**Pull alone.** With the arrangement free and one nucleon per site, a search at q = 1.1 and 2.5 gives compact clusters at both: 1, 3, 6, 8, 12, 18 and 36 touching pairs for A = 2, 3, 4, 5, 6, 8 and 13. Three nucleons form a triangle, four a tetrahedron, six an octahedron, thirteen a centre with its twelve neighbours. The search is random with three starts, so these are the best found, not proved least.

**Repulsion between charges.** Take the field of the same network without the shunt, 1/(8πr), with every site carrying the mean charge, and strength c against the pull. For 43 and 141 nucleons, at q = 1.1 and 2.5:

| q | A | stretching starts to pay at c about | the round cluster is already unbound above c |
|---|---|---|---|
| 1.1 | 141 | 0.99 | 0.72 |
| 2.5 | 43 | 0.46 to 0.50 | 0.33 |
| 2.5 | 141 | 0.29 to 0.33 | 0.23 |

So in these cases the repulsion pulls the cluster apart before it changes its shape. **Charge repulsion with this pull does not explain deformed bound nuclei.**

**Motion.** Let nucleons be waves on a region of the network with walls, at most four per level, and let the region change its stretch at fixed size. The least energy of motion is round for 4, 16, 40 and 80 nucleons. It is stretched for 8, 20, 24, 28 and 56, and flattened for 12. The gain over round is up to 7 percent for 8 nucleons and about 2 percent for 20 to 28 (regions of 321 and 555 sites agree on these signs). **So motion does make the shape change with the number of nucleons, and it comes from the topology of the graph through the levels of its Laplacian.**

Assumed for motion: the hop is the network's own (one unit per edge, as in the owner's network view), four nucleons per level, and walls at the edge of the region. The four per level is tied to the exclusion statement that is still open.

**What the program then is.** Variables: the braid of each nucleon and the arrangement. Objective: crossings, minus the pressure pull on the graph, plus motion on the graph. Two constants are open: the strength of the pull and the energy of a hop, each against the energy of a crossing. A result of the thread "Prove so(N) and sp(N) braid relations" fits this: if bonds treat like nucleons alike, an additive readout of the atom trace is only quadratic in Z and N (reported as proved in Lean there, not checked here), so surface and shell effects need the graph or its levels.

### 5.8 Nucleon graphs on Bring's surface

> **Read with §5.19.** The owner, 13:47 UTC: *"I didn't want to abandon the fCC. I wanted to combine it"*. Sections 5.8 to 5.15 look at graphs on the surface alone. They are results about that case and not the settled model.

The owner, 12:34 UTC: *"all of these graphs need to lie on brings surface...."* The paper does not name a nucleon graph there. Its nucleon lattice is face-centred in three dimensions (N47, a choice). The words fit two readings.

**Reading A: the graph is drawn on the surface without crossing bonds.** Any number of nucleons is allowed. Bring's surface has Euler number -6, and each region has at least three sides, so for A ≥ 3 nucleons (standard, by hand)

> **bonds ≤ 3A + 18.**

- The triangle, the tetrahedron and the octahedron fit; they can already be drawn on a sphere.
- At most 45 bonds for 10 nucleons (all pairs), 51 for 11, and close to 3 per nucleon for large A. The bound per nucleon is highest at A = 11 (4.64), then falls towards 3. **So with a fixed energy per bond the energy per nucleon is bounded, with no range put in.**
- A large ball of the three-dimensional face-centred lattice does not fit with all its contacts. Adding sites outwards, the bound is first broken at 39 nucleons (136 bonds, 135 allowed). So this reading conflicts with N47 for larger nuclei.

- The complete graph on A points can be drawn on genus 4 for A ≤ 10 (Ringel and Youngs: genus ⌈(A-3)(A-4)/12⌉). So if the pull only counts bonds, up to ten nucleons all touch each other, there is no shape to choose. Shapes begin at A = 11. Once motion is counted, groups of four can be special after all (§5.10).

**Reading B: nucleons sit on the sites of a regular tiling of the surface.** Three graphs are natural. All three are vertex-transitive (computed from the symmetry group, `bring_graphs.py`; the first two spectra agree with the paper).

| Sites | Neighbours | Triangles | Tetrahedra | Levels of the Laplacian (multiplicity) | Filled at, four per level |
|---|---|---|---|---|---|
| 30 corners of the {5,4} tiling | 4 | 0 | 0 | 0 (1), 2 (11), 4 (5), 5 (4), 6 (5), 7 (4) | 4, 48, 68, 84, 104, 120 |
| 24 pentagons of the {5,4} tiling | 5 | 0 | 0 | 0 (1), 5-√5 (6), 4 (5), 6 (5), 5+√5 (6), 10 (1) | 4, 28, 48, 68, 92, 96 |
| 12 vertices of Kepler's polyhedron | 5 | 20 | 0 | 0 (1), 5-√5 (3), 6 (5), 5+√5 (3) | 4, 16, 36, 48 |

- The tetrahedron and the octahedron never occur. The triangle occurs only on the 12-site graph. The tightest clusters are a pentagon on 30 sites and a square on 24.
- **Size.** With four per site at most 120, 96 or 48 nucleons fit. Larger nuclei need more per site, or a covering surface with more sites. Neither is given. The four per level is still assumed; the tiling does not supply it.
- **Pressure.** Near q = 1 the field is almost even over the whole surface. At q = 1.1 the farthest site still feels 98 to 99 percent of the pull between neighbours, so the graph's topology hardly matters. At q = 2.5 it is 27, 39 and 56 percent.
- **Motion.** The surface is finite, so "far apart" does not exist on it. The threshold 7.80 of §7 for two nucleons came from infinite space and does not carry over. What a separated pair is has to be said first.
- **Length.** The tiling fixes an edge against the curvature radius of the surface: 1.0613 radii for {5,4}. The radius itself stays free, so the length of an edge against κ is not fixed.
- The strengths of the pull and of the hop stay open.

**What survives of §5.7.** Under reading A the compact clusters up to thirteen nucleons satisfy the bond bound, and for A up to 6 they are planar, so they fit. The stretched and flattened shapes there were cut from the three-dimensional lattice, so they need redoing under either reading.

### 5.9 A quadratic extension

The owner, 12:36 UTC: *"brings surface or an apporiate quadratic extension (of vaccum ring?)"*. The paper already has the second object. The aether ring (`def:aether-parameter`) is the quadratic extension k[x]/(x² - δx + 1) of the vacuum ring k, with δ the loop value and with roots q and 1/q. The paper does not connect it with Bring's surface.

**If δ is the same everywhere on the surface.** The extension gives two copies of the surface, labelled q and 1/q. Sites, neighbours, distances and levels do not change. The pressure doesn't use the extension either, since m² = δ - 2 already lies in the vacuum ring. What it adds is two states per site. The paper's remark on the neutron-proton split has q ↔ 1/q swapping the two nucleon weight sectors, so the two states *could* be proton and neutron. With two spin states that would be the assumed four per level. This is a reading, not a derivation.

**If δ is a non-constant meromorphic function on the surface.** Then the extension is a double cover y² = δ² - 4, which may split. It is branched where δ² - 4 vanishes to odd order. So the arithmetic and the geometric readings are the same construction.

*Which double covers keep the symmetry* (exact computation over the field with two elements, `all_branchings.py` and `double_covers.py`; the first two items agree with an independent computation in the Bring geometry thread; not in Lean):

- **No connected unbranched double cover keeps S₅, or even A₅.**
- Branched over the 24 pentagon centres there is exactly one that keeps S₅. It has genus 19 and 60 corner sites with 4 neighbours each. Every bond changes sheet, so it has no triangle. Its levels are those of the 30-site graph together with 8 minus each of them. At four per level they fill at 4, 20, 84, 100, 140, 156, 220, 236 and 240.
- S₅ also allows covers branched over the 30 corners, over the 60 edge midpoints, and over each union of these sets.

*Which one comes from the aether ring* (by hand). Let δ be a coordinate on the quotient of Bring's surface by S₅. That quotient is a sphere with three special points, over which the surface has ramification 5 (pentagon centres), 4 (corners) and 2 (edge midpoints). Put δ = 2 and δ = -2 at two of the three.

- If one of them is the pentagon point, δ² - 4 has odd order exactly at the 24 centres. The extension is then the genus 19 cover above.
- If they are the corner and edge points, every order is even. The cover is unbranched and symmetric, so by the first item it splits, and **q is already a function on Bring's surface**. Odd permutations swap q and 1/q, even ones fix q.

In both cases q takes every complex value on the surface; it is not confined to the unit circle.

*Does q vary in the paper?* Yes (corrected after the owner's message of 12:41 UTC: *"q is already assumed to vary... q_0 is just our local patch of universe"*). An earlier version of this section called it a new assumption, which was wrong.

- `descent-to-zero` gives q a value at each point p of the base curve M₀, namely q(p) = 1 + |⟨L_ϑ, F_A⁺⟩|(p). `terminal-morphism-brings` fixes the Euler characteristic of M₀ at -6, which is that of Bring's surface. Its own construction, however, works at one fixed q at a time.
- `substrate-parameter-locality` and `computational-spacetime-observer` still label the variation a conjecture.
- *Within one nucleus:* the pointwise formula allows it, but no block found gives a profile of q inside a nucleus. `alpha-decay-gamow-tunneling` takes q₀ inside the nucleus and lets q tend to 1 outside. `w-boson-mass-discrepancy` shifts q at an interaction vertex.

*What the paper's q(p) does to the extension* (by hand). It is real and at least 1. So wherever q(p) > 1 the two roots are told apart by size, and q(p) itself is a global choice of root. **The extension then splits into two copies, even though q varies, and it gives no new sites.** The two copies meet only at points where q(p) = 1. The connected 60-site cover needs a complex-valued q for which some loop on the surface exchanges q and 1/q. So the obstacle to the growing covers is that q(p) ≥ 1, not that q varies.

*Effect on §5.8.* The pressure there uses one shunt m² = δ - 2 for the whole surface. With a varying q the shunt is m²(p) = δ(p) - 2, larger where q(p) is larger. Those figures hold only where q is nearly constant. The owner's wording of 12:45 UTC is that a non-constant q inside a nucleus isn't directly observable. So q is taken constant across a nucleus below, as an approximation; indirect effects are not excluded.

**Large nuclei.** One double cover only doubles the room: 60 sites, or 240 nucleons at four per site. A tower has no upper limit. Without branch points, the smallest step that keeps S₅ is made of four quadratic extensions together. It has 16 sheets, 480 sites and genus 49 (the first cohomology mod 2 is two copies of the irreducible four-dimensional module, `bring-h1-mod-two`). It can be repeated. Reading A needs none of this, because plain Bring already takes any number of nucleons.

### 5.10 The two readings side by side

The owner skipped the choice between the readings, so both are worked out. q is constant across the nucleus. K is the energy of a hop. No measured value was used. "Best found" means a random search, not a proof.

**Motion under reading A.** Every corner holds one nucleon, so a nucleon can only trade places with a neighbour. By exclusion the cost is K Σ over bonds of (1 + P), where P swaps the spin-isospin labels of the two nucleons. It is between 0 and 2K per bond. It is 0 for a pair with antisymmetric labels, so a group of four different nucleons, all touching, costs nothing. (Waves with four nucleons per level, as in §5.7, do not fit here: they put several nucleons on one corner while counting its bonds once.) For a complete graph the cost is exactly K[A(A-1)/2 + sum of contents of the Young diagram], which the code reproduces.

**A, bonds only, energy b per bond** (`swap_shapes.py`; exact energy for each graph, best graph found, A ≤ 10 and 12):

| Pull per bond | Best arrangement for equal protons and neutrons | Neutrons alone |
|---|---|---|
| b = 0.5 K | separate groups of four | separate pairs |
| b = K | 8 is still level with two separate groups of four | pairs; larger pieces only draw level |
| b = 1.25 K and 1.5 K | one piece, not all pairs bonded | one piece from 3 on |
| b ≥ 2 K | one piece with every bond allowed (54 found at A = 12) | one piece |

- **Groups of four** are preferred when b is below a threshold between K and 1.25 K. The upper end is exact: eight nucleons all touching cost 20 K for 16 extra bonds.
- **Special numbers.** Weak pull: multiples of 4. Strong pull: the bond count alone has its kink at 10 and 11, the largest number that can all touch and the next.
- **Large A** (by hand). The energy per nucleon tends to a value between 3b - 1.875 K and 3b. The first comes from a trial arrangement of groups of four with every allowed bond between them. So it levels off. At b = 3K, twelve nucleons already have 10.1 K each, above the limit of at most 9 K, so there is a peak at some finite size.

**A, pull through the graph** (Green function of the nucleons' own graph): at q = 1.1 the pull hardly notices how many bonds there are, so from b = K on the best graphs are trees, with A - 1 bonds, except at 2, 3 and 4. At q = 2.5 groups of four stay separate up to about twice K. Here b is the pull of a lone bonded pair.

**B, 30 corners** (`site_shapes.py`, Hartree-Fock with pull -u G(x, y) between every pair, also on one site; `full_sites.py` for filled sites). r is the pull between neighbours over K.

- **Four per site** follows from exclusion, if spin and the proton-neutron label are both counted.
- **Weak pull** (r ≤ 0.3): nucleons spread over the whole surface. Special numbers 4, 48, 68, 84, 104, 120, from the level multiplicities. For neutrons alone 2, 24, 34, 42, 52, 60.
- **Strong pull** at q = 2.5 (r ≥ 1): sites fill with four each and form a compact patch. Five sites make a pentagon. With filled sites only, the special numbers are 20, 32, 48, 72, 88 and 100. The full calculation there did not settle on stable special numbers.
- **Per nucleon** the pull keeps growing with A. With filled sites it goes from 1.6 at A = 4 to 58.6 at A = 120 at q = 1.1, and from 5.6 to 29.9 at q = 2.5 (units of the neighbour pull). **It does not level off**, because the surface is smaller than the range of the pull.
- **Neutrons alone.** At q = 1.1 and r = 0.1, forty nucleons have energy -0.12 K each with equal numbers and +0.93 K each as neutrons only. At r = 0.3 the neutrons are below zero too, from about 16 on. Two neutrons always gain, because on a finite surface they cannot get out of range.

**Side by side.**

| | A: bonds don't cross | B: corners, four per site |
|---|---|---|
| Shapes | separate groups of four, then one piece | spread out, then compact patches of full sites |
| Special numbers | multiples of 4 (weak); 10 and 11 (strong) | 4, 48, 68, 84, 104, 120 (weak) |
| Energy per nucleon | levels off | keeps growing |
| Largest nucleus | none | 120 |
| Two neutrons | bind at any pull | gain at any pull |
| Free numbers | K and b/K | K, u/K, and q through the range |

**Against measured values, for comparison only.** Nuclei with equal closed shells are 4, 16, 40, 56 and 100, and two neutrons do not bind. A gives 4 and 16 only as multiples of four. B gives only 4. Both bind two neutrons as well as a proton and a neutron, because the pull does not depend on the labels. Energy per nucleon levels off in nature, as in A and not in B.

**So the first missing piece is the same in both readings: a pull that depends on isospin and spin** (§5.36: the ruled bond depends on isospin). Neither reading derives the ratio of pull to hop.

### 5.11 What can tell a proton-neutron pair from a neutron pair

*By hand; five nucleons and fewer also computed over every connected graph (`spin_pull.py`). Nothing here is adopted. That two neutrons do not bind and a deuteron does is used only as a test.*

Two nucleons in their lowest state are symmetric in space. By exclusion they are then either spin 1, isospin 0 (proton-neutron only) or spin 0, isospin 1 (all three pairs). A pull has to separate these two.

- **An exchange that carries both spin and isospin does not separate them.** The operators P (swap of all labels) and (σ·σ)(τ·τ) take the same value on both, -1 and -3.
- **An exchange that carries isospin only** favours isospin 1 if it pulls equal isospins together, which is the wrong way round. With the opposite sign it favours isospin 0. *Corrected at 15:15 UTC:* this section first gave only the first sign. The bond ruled on 7 December has the second (§5.36).
- **An exchange that carries spin only** and pulls equal spins together lowers the energy with S(S+1) and favours spin 1. That is the right way round.

Write the bond energy as -b - 2c S₁·S₂ + K(1 + P), with c ≥ 0 the strength of the spin-only exchange. The spin 1 pair has -(b + c/2), the spin 0 pair -(b - 3c/2).

> **If b ≤ 3c/2 and b + c/2 ≤ 2K, then no number of neutrons binds in any arrangement**, since every bond between neutrons costs at least 0. The deuteron still binds. For c < b helium-4 is below two deuterons.

At b = 1.25 c and K = 2c the computed five-nucleon state is no better than helium-4 and a free nucleon.

**But bonds that don't cross then fail on helium-4.** Four different nucleons, all touching, have three pairs of each kind (as in `2026-12-27-spin-isospin-pair-ratio.md`), so B(⁴He)/B(²H) = 3 + 3V₀₁/V₁₀, with V₁₀ and V₀₁ the pulls of the two pairs. If two neutrons do not bind then V₀₁ ≤ 0, and **the ratio is at most 3**. The measured ratio is 12.7 (comparison only). The reason is that trading places costs a lone pair nothing, so any pull at all binds it.

**What is needed instead.** A pair must pay for staying close, and that requires empty places to move into. Reading A with only the nucleons as corners has none. §5.6(a) reached the same conclusion for the pressure: the empty places must carry the field. Then a sum over pairs is no longer capped at 3 (§5.13). The other way out is an energy that is not a sum over pairs, such as triangle and tetrahedron terms.

**Open.** Whether the q-ILP has an exchange that carries spin only, and with which sign. The paper's braid weights carry no spin and order the pairs the wrong way at A = 2 (`bond-log-ratio-is-a-free-energy`).

### 5.12 The port-reduction conjecture: does the q-ILP give it?

`conj:kirchhoff-tellegen-port-reduction-hypothesis` already separates the two pairs at A = 2, 3, 4. It uses the matrix I + L(δχ) + G, with L a graph Laplacian, G skew with entries ±g, g = q - 1/q, and energy increasing in its determinant. It is a conjecture. **The q-ILP does not give it as it stands.** Piece by piece:

| Piece | From the q-ILP? |
|---|---|
| Shift δχ = 2/δ - 1 for two neutrons | The size is familiar: it equals -m²/δ, the shunt over the loop value. The q-ILP doesn't put it on a pair. |
| Skew coupling g = q - 1/q | The size is the coefficient h of a crossing (σ - σ⁻¹ = h). The determinant of a pair gains g², as an emission and its return would. That the coupling is skew is not derived. |
| Shift on spin 0 pairs, skew coupling on spin 1 pairs | No. Our q-ILP gives a crossing no spin label, and proton and neutron cost the same six crossings. The conjecture assigns this by hand. |
| Factor -5/3 | No source found in the q-ILP. |
| Coupling multiplied by √2 in the triangle and √3 in the tetrahedron | No. |
| Energy unit and the function of the determinant | No. |

**Where its helium-4 comes from** (`port_check.py`, dimensionless log det at the input q₀). The ratio of helium-4 to the deuteron is 11.67 with the factor √3 and all six pairs skew, which reproduces the paper's figures. Without the factor it is at most 4.85. With the skew coupling on the four proton-neutron pairs only, as the conjecture words it, and no factor it is at most 3.56. So most of helium-4's binding comes from the √3 rule. This stays above the bound of 3 in §5.11 because a determinant is not a sum over pairs.

**Larger neutron groups** (by hand). If every neutron pair carries the shift δχ < 0, then det(I + L(δχ)) < 1 for any graph on which the matrix stays positive, so neutrons alone never bind. But in a group of three or more, some pairs have spin 1, and the conjecture says nothing about those.

**So it would be a separate assumption.** The size of the couplings is natural here; the spin rule is what a derivation has to supply.

### 5.13 Empty places, and whether a crossing can carry spin

**Spin on a crossing: not in the paper.** The frame coaction and the twist belong to the SU(2) that acts on each strand. In the paper's nucleon that SU(2) is isospin: its weights tell proton from neutron (`np-split-galois-pairing`). Spin appears only as a second, separate factor added to each strand (`constituent-magnetic-moment`), with no braiding stated there. (Corrected in §5.17: `nucleon-q-tensor-element` does give spin and isospin the same quantum-group coproduct.) So the twist can give a pull that depends on isospin, not one that depends on spin alone. A braiding on the spin factor would be a new statement.

**Empty places** (exact numerics on the 30 corners of {5,4}, `helium_exact.py`; not in Lean). Two or four nucleons, any number on a corner that exclusion allows. K is the energy of a hop. A pair on the same corner is pulled by v if it has spin 1 and isospin 0, and by x·v if it has spin 0 and isospin 1. Helium-4 is computed with its full spin and isospin state.

| x (weaker pull / stronger pull) | Helium-4 over deuteron | at v/K |
|---|---|---|
| 0 | largest value found 4.8 | 7 |
| 0.5 | 4.9, 13.0, 15.4, 14.1 | 3, 4, 5, 6 |
| 0.75 | 11.9, 21.7, 22.2 | 3, 4, 5 |
| 1 | 22.4, 30.7, 29.1 | 3, 4, 5 |

- **The cap of 3 is gone,** even for a sum over pairs. The deuteron is spread over the surface and weakly bound, while helium-4 sits on one corner.
- **On the closed surface the spin 0 pair must still be pulled** for a ratio near the measured 12.7 (comparison only; no value of v or x is adopted). With no pull on it the ratio stays below 5. With unlimited room this changes (§5.14).
- **Range.** With the pull taken from the graph at q = 1.1, almost even over the whole surface, and no pull on the spin 0 pair, the ratio stays at 3 (`empty_places.py`, an upper bound on the energy of helium-4). A pull that hardly falls off cannot make helium-4 compact.
- **Two neutrons.** On a closed surface they cannot get far apart, so any pull lowers their energy a little. Whether they bind has to be decided where there is unlimited room (§5.14, which also corrects the strengths asked for here).

### 5.14 Two nucleons with unlimited room

Unrolling Bring's surface gives the endless {5,4} tiling of the hyperbolic plane. Each corner has the same surroundings out to two steps. There two nucleons can separate, so "bound" has a clear meaning: an energy below that of two free nucleons. The pull acts on one corner only, as in §5.13 (`endless_tiling.py`, `open_room.py`; numerical, with growing balls, not in Lean).

- **Lowest level of one free nucleon:** about 0.267 K. It is not zero, because the tiling is curved. Extrapolated from balls of up to 16,737 corners.
- **Least pull that binds a pair:** about 3.7 K. The ball of radius 7 gives 4.10 K, and larger balls lower it. **So with unlimited room a weak pull does not bind two nucleons.**
- The deuteron therefore needs v > 3.7 K, and two neutrons stay unbound when x·v < 3.7 K.

Helium-4 over the deuteron, each measured against free nucleons:

| x | v/K = 5.5 | 6 | 7 | 8 | two neutrons stay unbound up to v/K of about |
|---|---|---|---|---|---|
| 0.25 | 12.8 | 10.3 | 8.0 | 7.0 | 14.8 |
| 0.5 | 19.3 | 15.1 | 11.2 | 9.4 | 7.4 |
| 0.75 | 26.1 | 19.9 | 14.5 | 12.0 | 4.9 |

Helium-4's energy is taken from the closed surface, which is good only where it sits on one corner; the deuteron's comes from a ball with walls, which makes its binding slightly too small. So the ratios are approximate, and less reliable at smaller v.

**What this shows.** A bound deuteron, unbound neutron pairs and a ratio near the measured 12.7 (comparison only) are possible together, for example around x = 0.5 and v between 6 and 7 K. At x = 0.75 they are not: the ratio falls to 12.7 only where two neutrons already bind. This corrects §5.13, which asked for x up to three quarters. **It is a test of what is possible, not a derivation:** v and x are free here and none is adopted.

**The requirements are now:** empty places; a pull that falls off within a few corners; and a weaker pull on the spin 0 pair, no more than about 0.55 of the other. The q-ILP supplies none of the three yet.

### 5.15 The pull from moving pairs and strands

**What the q-ILP fixes.** An active pair costs two crossings, D = 2ε. The program assigns this to one word in one place, so we read it as the cost of a pair that stays put. **What it does not fix:** the amplitude t for a strand or a pair to step to a neighbouring corner, the amplitude g to emit a pair, and the cost D_c of a corner whose strands are not colourless (at the level of crossings that cost is zero). These three are free below. Everything assumes that steps are rare: t and g much smaller than D and D_c. Nothing is adopted.

**1. A nucleon moves only if all three strands step.** In between, both corners are coloured. To lowest order the hop is

> **K = 6 t³/D_c².**

*Meaning of D_c.* In every formula of this note D_c is the cost of the whole in-between state, in which two corners are coloured. If each coloured corner costs c, then D_c = 2c. It is assumed to be the same whichever strands moved.

The 6 is exact (`strand_moves.py`, twelve labels per strand with exclusion).

**2. Neighbouring nucleons pull on each other without any pair.** One strand steps across and one steps back. Exclusion limits this by the labels. The energy, compared with two nucleons that do not touch, in units of t²/D_c (exact in the same program, and by hand):

| Spin, isospin | Energy |
|---|---|
| 1, 0 (deuteron) | -2/9 |
| 0, 1 (two neutrons) | -2/9 |
| 1, 1 | +62/27 |
| 0, 0 | +14/3 |

So the two pairs that are symmetric in space are pulled, the other two are pushed apart, and **the pull reaches one edge only**, to this order.

**3. The strength against a hop.** Dividing, **pull/K = D_c/(27 t).** A rarer step means a stronger pull in units of the hop, because the hop needs three steps and the pull two. On the endless tiling a pull between neighbours only binds a pair once it passes 2.7 K (ball of radius 5; the true value is lower, `neighbour_threshold.py`). So a pair binds when t/D_c is below about 1/73.

**4. Active pairs add to it.** With the quark-next-to-the-pair rule of §5.5, two nucleons on one corner release (2/3) g²/D. Each further edge multiplies the pull from a pair by about t/D, so it also falls off fast.

**So the first two requirements of §5.14 follow in form:** a short range and a pull that can beat the hop both come out when steps are rare. The number t/D_c is not derived. This reading puts the pair's cost at one place. The quantum pressure of §5.6 instead takes m² = q + 1/q - 2 as the cost of the pair's lowest state, which gives a long range near q = 1. **The two readings exclude each other unless t is fixed by D = t(4 + m²),** and then steps are not rare.

**5. Spin 0 against spin 1.** The two pulls in the table are equal, and must be:

> **Any energy that treats spin and isospin alike gives the deuteron and the neutron pair the same pull.** Exchanging the two labels turns one pair into the other and leaves the nucleon as it is.

If the crossing acts on isospin and not on spin (§5.13, but see the correction in §5.17), it does break this symmetry. As a test, replace the exchange of isospin labels in item 2 by one crossing, σ = h/2 + (d/2)·(swap), with h = q - 1/q and d = q + 1/q. The pulls become d/6 ∓ 5h/2 for spin 1 and d/6 ∓ 3h/2 for spin 0, in units of 2t²/(3D_c).

- **The size of the difference is then derived,** and it vanishes at q = 1. With the sign that favours the deuteron, the ratio is x = (d + 9h)/(d + 15h): 0.76 at q = 1.1, 0.66 at q = 1.5, and never below 5/8.
- **The sign is not.** The crossing and its inverse give opposite signs. If both count equally, as the mirror symmetry of the crossing count suggests, the difference cancels. (With colour crossing too it does not: see §5.17.)
- Whether 0.76 is small enough is open. The bound of 0.55 in §5.14 was for a pull on one corner, not between neighbours.
- **With the paper's own crossings the sign comes out wrong.** The energy of item 2 is (2t²/3D_c) times the sum, over one strand from each nucleon, of (swap of spins)(swap of isospins); this gives back all four entries of the table. The sum of the spin swaps alone is 5 for spin 1 and 3 for spin 0. Put a positive crossing in place of the isospin swap, with q on the symmetric pair and -1/q on the antisymmetric one. The pull becomes d/6 - 5h/2 for spin 1 and d/6 - 3h/2 for spin 0. So for q > 1 the deuteron is pulled less than two neutrons, and it is pushed apart once q passes √(8/7) = 1.069. `up-quark-properties` says that every quark carries positive crossings and that reversing them is parity. If the exchanged strand crosses in that same direction (our assumption, the paper does not say), this crossing cannot be what favours the deuteron.

**Still missing:** t and D_c. A search of the paper's blocks on hopping, coloured states and the crossing energy found no statement that fixes either of them. A spin difference with the right sign is missing too.

### 5.16 A trial: let the crossing act on spin too

This is a trial, not adopted. It starts from isospin braided and spin a plain factor (§5.13; §5.17 corrects this reading of the paper). Here item 2 of §5.15 is repeated with the swap of spins, the swap of isospins, or both replaced by a crossing. "Positive" has q on the symmetric pair, "inverse" is its inverse. Pulls are in units of 2t²/(3D_c); a negative number pushes apart. The formulas are exact, from the sums 9, 5 and 3, 3 and 5, and -1/3 over the nine pairs of strands.

| Spin | Isospin | Deuteron | Two neutrons | Deuteron, neutrons at q = 1.1 |
|---|---|---|---|---|
| swap | swap | d/6 | d/6 | 0.33, 0.33 |
| swap | positive | d/6 - 5h/2 | d/6 - 3h/2 | -0.14, 0.05 |
| positive | swap | d/6 - 3h/2 | d/6 - 5h/2 | 0.05, -0.14 |
| positive | positive | d²/12 - 2hd - 9h²/4 | the same | -0.51, -0.51 |
| inverse | inverse | d²/12 + 2hd - 9h²/4 | the same | 1.02, 1.02 |
| positive | inverse | d²/12 + hd/2 + 9h²/4 | d²/12 - hd/2 + 9h²/4 | 0.61, 0.23 |

- **Braiding spin and isospin in the same way does nothing for the difference.** The two are then treated alike, and item 5 of §5.15 applies.
- **Positive crossings on spin alone give the right sign.** For q between √(8/7) = 1.069 and √(5/4) = 1.118 the deuteron is pulled and two neutrons are pushed apart. Below that window both are pulled, the deuteron more; above it both are pushed apart.
- **Opposite crossings on the two also give the right sign,** with a ratio of 0.37 at q = 1.1.

So the sign asks for spin and isospin to be braided **differently**. The frame coaction acts on every object of a quantum universe (`frame-vs-framing`), so if spin is such an object it carries one too. That gives a place for a crossing on spin, but it does not say that its direction differs from that of isospin.

**Missing:** a statement about how spin is braided, and in which direction compared with isospin. The windows in q above are not a way to choose q, which is fixed elsewhere.

### 5.17 Inside a nucleon, the Fermi rule makes spin and isospin cross in opposite directions

**Correction.** §5.13 and §5.16 said that the paper leaves spin unbraided. `nucleon-q-tensor-element` gives spin and isospin the same quantum-group module and the same coproduct. A coproduct does not choose between a crossing and its inverse, since both commute with it. So the paper has room for a crossing on spin and does not state its direction.

**The rule.** The colour part of a nucleon takes one number, -1/q, from each crossing of neighbouring strands (`colour-singlet-flavour-generator`). Fermi's rule asks the same of the whole crossing: colour, spin and isospin together must take one number on the nucleon, the same for both neighbouring pairs, and it must go to -1 at q = 1.

> **Statement.** Let spin and isospin each be two-dimensional with crossing eigenvalues q (symmetric pair) and -1/q (antisymmetric pair), or the inverses. For q⁴ ≠ 1 the nucleon meets this rule exactly when spin and isospin cross in opposite directions. If either one is left as a plain swap, it never does (q² ≠ 1).

*Why.* In a nucleon a pair of strands is either symmetric in both spin and isospin or antisymmetric in both, and both cases occur. With the same direction the two cases take q² and 1/q². With one plain swap they take q and 1/q. With opposite directions they take q·(1/q) = 1 and (-1/q)(-q) = 1. A state with this property exists and is unique up to scale: the (2,1) block of the crossing and the same block with inverse crossings are dual to each other, so their product holds exactly one invariant. `fermi_direction.py` checks existence and uniqueness at q = 1.1 and 1.5. This is a hand proof, with no Lean yet.

**What it uses.** (a) Spin is braided by its own two-state crossing; (b) the crossing of a strand is the product of its three parts; (c) the rule asks for a common number, not for exactly -1. The paper's own rule (`colour-singlet-exterior-flavour-symmetric`) asks for exactly -1, with q on the flavour part. Opposite directions give -1/q instead, so (c) is a weaker rule than the paper's. A single four-state crossing on spin and isospin together would meet the paper's rule as it stands, but it does not keep the separate quantum-group actions on spin and isospin.

**The pull between nucleons.** Take the q-deformed nucleons above and replace the swap of a strand between them by the full crossing, colour included. The strands that meet are the neighbouring ones, and the other eight pairs are taken to give the same (assumption). The colour part gives q³/[3] for the crossing and q⁻³/[3] for its inverse, with [3] = q² + 1 + q⁻². The two differ by h, so **the difference between the deuteron and two neutrons does not cancel even if both directions count equally.** This replaces the statement in §5.15 that it cancels. In the same units as before:

| q | Isospin crosses with colour: deuteron, two neutrons | Spin crosses with colour: deuteron, two neutrons |
|---|---|---|
| 1 | 0.333, 0.333 | 0.333, 0.333 |
| 1.05 | 0.331, 0.360 | 0.360, 0.331 |
| 1.1 | 0.325, 0.436 | 0.436, 0.325 |
| 1.2 | 0.304, 0.731 | 0.731, 0.304 |

- **Both pairs are pulled in every row.**
- **The favoured pair is fixed by one yes-or-no question: does spin or isospin cross in the same direction as colour?** The deuteron is favoured exactly when it is spin.
- The paper writes its flavour crossing in the same direction as colour. If isospin is that flavour, spin is the reversed one and the sign is wrong. On the other hand `up-quark-properties` says that the direction of a crossing marks handedness and that flavour is separate data, which fits spin crossing with colour. The paper does not settle it.

**Free or missing now:** t, D_c, and this one choice.

### 5.18 The axioms do not say which of the two follows colour

**The axioms hold either way.** Read colour, spin and isospin as three separate factors, each with its own crossing. In one factor, replace every crossing by its inverse and the twist by its inverse. The result is again a balanced braided category. Its aether is the same object with the coproduct turned over by one inverse crossing, which is again a Hopf algebra, and the Haar integral and the frame coaction carry over. The order on braid words is the mirror image of the old one, so it stays well-founded. So both answers to the question of §5.17 satisfy the four axioms of `quantum-universe`, and **no argument from those axioms alone can decide it.** (Hand argument, no Lean. It assumes that the three factors are separate.)

**The other places that could decide it do not.**

- The quantum group is given alike for spin and isospin (`nucleon-q-tensor-element`), and a coproduct allows both directions.
- `colour-singlet-exterior-flavour-symmetric` writes flavour with colour, but it treats flavour as a single factor and says nothing about spin.
- `up-quark-properties` makes the direction of a crossing the mark of handedness and flavour separate data. This leans towards spin following colour, but it is a description and proves nothing.

**What opposite directions mean.** For the two-state crossing, reversing it is the same as reading it at 1/q instead of q, with the two strands exchanged. The two values are the two roots of x² - δx + 1 = 0. So the Fermi rule asks one of spin and isospin to be read at the root q and the other at the root 1/q. The register of named choices (N32) allows one choice of root for everything, so this would be a second choice, whichever of the two is reversed.

**So this is a new statement to be chosen, or to be derived from something outside the axioms.** Which nucleon pair is bound must not be the reason for the choice.

### 5.19 Keeping the face-centred lattice

The owner, 13:47 UTC: *"I didn't want to abandon the fCC. I wanted to combine it"*. How the two combine is being worked out separately. So the results are sorted here by what they need, and the binding thresholds are given for both.

**These do not depend on the graph:** the hop 6t³/D_c² and the neighbour energies (§5.15, items 1 and 2), the ratio pull/K = D_c/(27t), the Fermi rule for spin and isospin (§5.17) and the statement about the axioms (§5.18).

**These use a surface graph:** the bond counts and shapes (§5.8 to §5.10), the endless {5,4} tiling (§5.14), and the threshold 2.7 K of §5.15, item 3.

**Thresholds for a pair to bind, in units of the hop K:**

| Pull | Endless {5,4} tiling | Face-centred lattice |
|---|---|---|
| On the same corner only | about 3.7 | 17.85 |
| Between neighbours only | below 2.7 | 5.80 |
| Between neighbours, never two on one corner | not computed | 7.80 |

The face-centred column is for an endless lattice with the pair at rest. With w = 1.34466 (Watson's integral for that lattice) the entries are 24/w, 2/(w - 1) and 2w/(w - 1). They are derived by hand and checked on periodic boxes (`fcc_threshold.py`).

- **On the face-centred lattice a pair needs about twice the neighbour pull, or more,** because each nucleon has twelve places to go and gains more by moving freely. In terms of the strand step, t/D_c must be below about 1/157 (1/211 if two nucleons never share a corner), against about 1/73 on the tiling.
- The helium-4 to deuteron ratio on this lattice is in §5.20.

### 5.20 Both cases side by side on the face-centred lattice

The owner's answer at 13:53 UTC was *"Leave it open, carry both"*. Here both cases of §5.17 are worked out for two and four nucleons. The setting is the endless face-centred lattice, with hop K, a pull between neighbours only, and never two nucleons on one corner. The stronger of the two pulls is v and the weaker is x·v. The Fermi rule gives x(q): 0.92 at q = 1.05, 0.745 at 1.1 and 0.415 at 1.2.

**Two nucleons.** A pair binds when its pull passes 7.80 K (§5.19).

| v | Spin crosses with colour | Isospin crosses with colour |
|---|---|---|
| below 7.80 K | neither pair binds | neither pair binds |
| 7.80 K to 7.80 K/x | **deuteron binds, two neutrons do not** | two neutrons bind, deuteron does not |
| above 7.80 K/x | both bind, deuteron deeper | both bind, two neutrons deeper |

So if isospin crosses with colour, no strength v binds the deuteron and leaves two neutrons unbound. That case would need a further term which treats the two pairs differently.

**Four nucleons (helium-4).** With all four in the same state of motion, half of each pair is of one kind and half of the other, so each pair feels v(1 + x)/2. This is the same in both cases. The pushes in the other two channels do not act on this state. Energies in units of K:

| v | x | Stronger pair | Weaker pair | Helium-4 | Helium-4 over stronger pair |
|---|---|---|---|---|---|
| 9 | 0.745 | 0.15 | unbound | 5.9 | 38 |
| 10 | 0.745 | 0.47 | unbound | 9.4 | 20 |
| 10.47 | 0.745 | 0.66 | unbound (at the edge) | 11.0 | 17 |
| 12 | 0.6 | 1.43 | unbound | 13.2 | 9 |
| 14 | 0.5 | 2.68 | unbound | 17.7 | 7 |

The pair energies are exact. The helium-4 values come from a random-walk calculation with the script's time step, which reads about 3% high on a pair where the exact answer is known (`fcc_helium.py`).

- **The cap of 3 from §5.11 does not apply here,** because the corners around the nucleus are empty.
- The ratio falls as v grows and takes a wide range of values. Comparison only: the measured ratio is about 12.7, which lies inside that range. This selects nothing, since v/K = D_c/(27t) times a factor in q and t/D_c is free.
- Left out: hops blocked or changed by a neighbour, energies of three or four nucleons together, Coulomb, and three nucleons.

### 5.21 On the covering with the quadratic extension

At 14:00 UTC the owner chose *"Covering with quadratic extension"* for combining the face-centred lattice with Bring's surface (draft PR 20773). Every site then has two places, on the sheets q and 1/q, and every contact joins opposite sheets. Two questions for this derivation follow.

**1. Does it settle whether spin or isospin crosses with colour? No.**

- Passing to the other sheet replaces q by 1/q in every coefficient, so it reverses the crossings of colour, spin and isospin together. "Crosses the same way as colour" therefore means the same on both sheets. The choice of §5.17 stays a single choice for the whole surface, and both cases stay open.
- **What it does supply** is a reason for a step that §5.17 only assumed: both directions of the crossing occur, one on each sheet. If the two sheets have equal weight, both directions count equally. The table of §5.17 then holds as it stands, and the difference between the deuteron and two neutrons does not cancel.
- If the sheets exchanged spin and isospin but left colour alone, the two cases would be averaged and the difference would cancel exactly. That would need a separate rule, because it is not what replacing q by 1/q does.

These are hand arguments. How a strand crosses from a place at q to a place at 1/q is not defined anywhere yet, and the second point relies on it.

**2. How does a nucleon hop?** This depends on what a sheet means.

- **If a sheet is only the root used to describe a place,** a nucleon keeps its charge along a contact. The hop of §5.15 and the results of §5.19 and §5.20 stand.
- **If the sheets are proton and neutron,** one contact would change the charge. The one-step hop K is then not allowed, and §5.19 and §5.20 do not carry over. A nucleon can move by two contacts at a time, with a new amplitude K₂, which is free. A proton and a neutron that may share a site then bind when the pull passes **115 K₂** (24 divided by the lattice average of g²/(1 - g²), with g the average of the hop phases; `fcc_threshold.py`). Two neutrons have no contact, so this pull never binds them, whichever of spin and isospin follows colour. That comes from the reading of the sheets, not from the Fermi rule, and it treats a proton and a neutron with spin 0 and spin 1 alike.

**Missing:** which of the two meanings a sheet has, K₂ in terms of the strand step, and the crossing between places at q and 1/q.

### 5.22 The pull against the hop, if strands and nucleons move as N64 says

The thread on alpha and beta decay (`joint-alpha-beta.md`, section 9) found a relation for the number t/D_c, which was free until now. Checked here against §5.15 and §5.17; it agrees.

**The extra assumption.** Anything that moves slowly has energy (rest energy) + p²/(2·rest energy). `2026-12-27-nucleon-motion-from-n64.md` derives this for one strand from the choice N64 and a reading of time. Here it is used for a nucleon of mass M and for a single strand of mass m, on contacts of length l. On the face-centred lattice this gives t = 1/(4ml²) and K = 1/(4Ml²).

> **Then (D_c/t)² = 6 M/m, and (pull/K)² = (2g²/27)·M/m,** where g is the entry of the table in §5.17 (1/3 at q = 1).

The step from the assumptions to these formulas is checked in Lean by that thread; the file is not in the repository.

**What follows:**

- **If three strand masses add up to the nucleon, M = 3m,** then D_c/t = √18 = 4.2. Steps are then not rare, so the formulas of §5.15 cannot be trusted there. Taken at face value they give a pull of 0.16 K.
- **To bind two nucleons** on the face-centred lattice (7.80 K) a strand must be lighter than a nucleon by a factor of at least 4321 at q = 1.1.

So **strand steps give a binding pull only if a single strand is thousands of times lighter than the nucleon.** Nothing in the paper says that it is. Either strands do not move by themselves in the way N64 describes, which is possible because a single strand is coloured, or the binding pull has another source.

**The other source at hand is the active pair.** Two nucleons on one corner release (2/3)g_p²/D (§5.5), with g_p the amplitude to emit a pair. If the rest energy is the crossing count, M = 6ε, then D = 2ε = M/3 and pull/K = 8(g_p·l)². It binds when it passes 17.85, so when g_p·l is above 1.5. No light strand is needed. **Missing:** g_p as an energy. This pull is the same for the deuteron and for two neutrons, so the difference must still come from elsewhere.

### 5.23 How strongly a nucleon emits an active pair

§5.22 left one number missing: the amplitude g_p to emit an active pair, as an energy. The braid gives it once the crossing clock is used.

**1. The amplitude per loop (derived, near q = 1).** Emission is one loop of a quark strand around a strand of the pair, that is σ² = 1 + hσ. Acting on a colourless pair, the part of σ that leaves the colourless state has size √8/3. In the convention of §5.5 this is **√(2/3)·h per loop** (`pair_amplitude.py`). For general q the size is h√([2][4])/[3], which agrees with the alpha and beta decay thread.

**2. From a loop to an energy (uses two rulings and one reading).** One crossing is one tick τ, and energy is minus the logarithm of the weight. **Reading:** a crossing kept for one tick has weight 1/q, so ε = (log q)/τ. A loop is two crossings, so it takes two ticks. The amplitude per unit time is then g_p = √(2/3)·h/(2τ), and

> **g_p/ε = √(2/3)·h/(2 log q), which tends to √(2/3) = 0.82 as q goes to 1.** So the amplitude is not a free number under this reading.

**3. The pull on one corner.** With the cost D = 2ε,

> **u = (2/3)g_p²/D = ε·h²/(18 log²q), which tends to (2/9)ε.**

With the rest energy as a crossing count, M = 6ε, this is M/27 near q = 1 and M/26.8 at q = 1.1. The dependence on q is weak.

**4. Against the hop.** With K = 1/(4Ml²), u/K = (4/27)(M·l)² near q = 1. On the face-centred lattice a pull on the same corner binds a pair above 17.85 K, so

> **two nucleons bind when M·l is above 11,** that is, when a contact is longer than about 11 times the nucleon's own length 1/M.

This needs no light strand. What remains is one geometric number, the length l of a contact against 1/M. Comparison only: the length chosen in N47 gives M·l of about 10, by the other thread's figure. That is close to the threshold, and on the wrong side of it.

**How far to trust it:**

- **It needs one direction of the loop to win.** See §5.25: if loops of both directions add with equal weight, the emission is exactly zero.
- g_p/D is 0.41, so second order is a rough guide. §5.24 solves the same model without this approximation.
- If the loop took one tick instead of two, g_p would double, u would be M/6.7, and the threshold would be M·l = 5.5. The second-order formula is then not reliable (g_p/D = 0.82).
- The formula uses the emission rule of §5.5, only the quark next to the pair's strand. If all quarks emit alike, the pull is exactly zero.
- The problem noted in §5.5 remains: the nucleons turn into octets at no crossing cost.
- The pull is the same for the deuteron and for two neutrons, so it does not say why only one of them is bound.
- The motion relation for a nucleon is the assumption of §5.22, now needed only for the nucleon and not for a single strand.

**Missing:** l against 1/M, a cost for octets, and the difference between spin 0 and spin 1.

### 5.24 The same pull without the second-order approximation

The emission model of §5.23 can be solved numerically to all orders. One emitting quark per nucleon is coupled to eight kinds of octet pairs, each pair costs D, and at most n pairs are allowed on a corner (`pair_all_orders.py`; colour exact at q = 1).

| g_p/D | second order, u/D | at most 1 pair | at most 2 | at most 3 | at most 5 |
|---|---|---|---|---|---|
| 0.20 | 0.027 | 0.018 | 0.026 | 0.026 | 0.026 |
| **0.41** | 0.112 | 0.023 | 0.088 | 0.100 | 0.101 |
| 0.82 | 0.448 | -0.063 | 0.178 | 0.296 | 0.346 |

- **If a corner may hold several pairs, the estimate of §5.23 holds to about 10 percent.** At g_p/D = 0.41 the pull is 0.20 ε, or M/30, and two nucleons bind on the face-centred lattice when M·l is above 11.5.
- **If a corner may hold only one pair, the pull is about five times weaker,** M/130, and the threshold is M·l above 24. The two nucleons then compete for the one pair.
- For g_p/D = 0.82 (the loop taking one tick) the result has not settled at five pairs, and with one pair the pull turns into a push.
- Each nucleon also lowers its own energy by 0.40 ε through its own pairs. That would change M = 6ε by about 7 percent; it is not included.

So how many pairs a corner may hold matters more than the higher orders. The q-ILP picks words with any number of crossings, so it sets no limit of one. That favours the first case but does not prove it. Treating several pairs as independent of each other is an assumption of the model.

### 5.25 Two limits on the pair pull: the loop's direction, and the length of a contact

**1. Loops of both directions cancel.** The thread on alpha and beta decay asked whether they do. They do, exactly:

> **σ² + σ⁻² = 2 + h², a plain number.** (From σ² = 1 + hσ and σ⁻¹ = σ - h, for every q.)

So if a quark strand loops the pair's strand both ways and the two amplitudes add with equal weight, the colourless pair stays colourless. No pair is activated, and the pull of §5.23 and §5.24 is zero. The pull needs a rule that makes one direction count more, or that keeps the two apart as different outcomes. The paper's quarks carry positive crossings, which would pick one direction, but the paper does not say this about a loop around a pair.

On the covering with the quadratic extension both directions occur, one on each sheet (§5.21). Whether they add there depends on how a strand passes between the sheets, which is not defined yet.

**If only the totals of the two directions must agree, a little of the pull survives.** This is from the thread on alpha and beta decay (`joint-alpha-beta.md`, section 10). Give both directions equal weight and keep the histories with as many loops one way as the other. The long-time growth is then the least, over a tilt μ between the directions, of the largest growth factor. The least value is not at μ = 0, because a crossing has mean q³/[3], about 1/3, in a colourless pair. Near q = 1 it is at μ = -(2/3) log q, and the emission amplitude is multiplied by tanh|μ|.

*Two nucleons (checked here by hand, to lowest order).* The loop step tilted by μ is proportional to 2cosh μ + 2h·sinh μ·σ + h²e^(-μ), so each emission carries the factor tanh μ. By symmetry both nucleons have the same μ, whether neutrality is asked of each or only of the pair. The two factors have the same sign, so the pull keeps its sign and is multiplied by tanh²μ.

At q = 1.1 that factor is 0.004. Two nucleons on the face-centred lattice would then need M·l above about 170 instead of 11. **So with no preferred direction the pair pull is far too weak on short contacts.**

**2. No statement in the paper fixes the length of a contact without a measured value.**

- N47 sets it to 3/2 pion lengths. That is a choice, and the pion length is calibrated. It cannot be used in this derivation.
- N64 gives a lattice spacing, but the number of its steps in one contact is not derived (`2026-12-27-nucleon-motion-from-n64.md`, section 5).

*In steps of the N64 lattice* (from the thread on alpha and beta decay, `joint-alpha-beta.md`, section 11; the arithmetic was checked here). Let one crossing take the time light needs for one lattice contact l₁. With the lattice relation m·l₁ = 2 log q for a strand and M = 3m (an assumption), this agrees with M = 6ε. For l = k·l₁ it gives M·l = 6k·log q, so pull/K = (4/3)k²h² to leading order. At q = 1.1 binding then needs k of about 20 if one loop direction wins, and about 300 if both occur equally often. The whole number k is still free. This replaces an earlier version of this paragraph, which took the crossing tick to be the lattice tick and gave k = 4.

**So the pair pull is conditional on two open statements:** which loops count, and the length of a contact.

### 5.26 The strength of the quantum-pressure pull

§5.6 took the shape of the pull from the paper's quantum pressure, G = (L + m²)⁻¹, and left its strength open. This section asks what fixes it.

**What the paper fixes: the shape, not the source.** In `field-sum-quantum-pressure` and `interacting-quantum-pressure` the source J of a particle is an arbitrary number, with either sign. The second block writes the pair energy as +½ J·G·J, with which equal sources repel. So neither the strength nor the sign of a pull is given there.

**A reading that fixes the source: the field is a local change of log q.** This is a trial and is not adopted. The owner has said that q varies and that q₀ is our local patch. A nucleon of six crossings has weight q⁻⁶ per tick (§5.23). If log q changes by f at its place, the weight changes by e^(-6f). So its source is its crossing count, 6, with nothing free in it. Let the field cost (s/2)·f·(L + m²)f per tick, with a stiffness s. Summing over f gives

> **an energy -36 G(x, y)/(s τ) for two nucleons at x and y.** It is a pull, because a field coupled to the crossing count acts on everything with the same sign.

In units of the crossing cost ε on the face-centred lattice (`varying_q_pull.py`), s times the pull is:

| q | same corner | neighbours |
|---|---|---|
| 1.05 | 82 | 20 |
| 1.1 | 42 | 10 |
| 1.2 | 21 | 5.0 |
| 1.5 | 9 | 1.9 |

- **Everything now rests on the stiffness s, and the paper gives no energy for a change of q.** A search of its blocks found none. `computational-spacetime-observer` calls the promotion of q to a local field an open conjecture.
- **s cannot be near 1.** In endless matter with one nucleon per site, the pull outgrows the rest energy unless s is above 3/(m² log q), which is about 3500 at q = 1.1 (by hand). This is a bound from stability and not a value.
- The pull is the same for the deuteron and for two neutrons, since both have twelve crossings.
- It fits the owner's statement that a non-constant q inside a nucleus is not directly observable: here it would show only through the pull. That is our reading of the statement.

**Missing:** the energy that a change of q costs. With it, the strength would follow.

### 5.27 What could set the cost of a changing q, and what the frame coaction says

**What the frame coaction gives** (draft PR 20784, `prop:varying-parameter-reading`). A reading that no change of frame alters sees a varying q only through its average. So a non-constant q inside a nucleus is not directly observable. The variation still shows at first order in a product with a second varying quantity, such as the density of nucleons. The pull of §5.26 is of that second kind, so the frame coaction allows it. **But it gives no energy for a change of q,** and no length.

**Three candidate rules:**

| Rule | What it adds | What it leads to |
|---|---|---|
| q is constant inside a nucleus | nothing | no pull from q. The nuclear pull must come from elsewhere |
| the cost is a new constant s | one free number | the pull of §5.26. Nuclei are stable only if s is large, above about 3500 at q = 1.1 |
| the cost comes from the twisted Dirac operator | nothing | a derived s, but far too small by the estimate below |

**Estimate for the third rule.** `dirac-square-varying-parameter` gives the square of the Dirac operator when q varies. It is an operator and not yet a cost. A cost appears when the strand fields are summed out. As a stand-in we took one strand field with the paper's shunt m² = q + 1/q - 2 on the face-centred lattice and continuous time (`induced_stiffness.py`). It gives **s of about 0.0005 for each field,** nearly the same for q from 1.1 to 1.5. The bound needs 3500, 500 and 44 at q = 1.1, 1.2 and 1.5. So the cost is too small by a factor of about 10⁵ or more, and the pull would make nuclei collapse. The true operator has more terms and may change the number and even the sign, but it is unlikely to make up such a factor.

### 5.28 A small difference on top of a common pull

Every candidate for the main pull so far treats the deuteron and two neutrons alike: the active pair, the quantum pressure and a varying q. The exchange of strands does not (§5.17). So a common pull v₀ could bind both almost equally and the strand exchange could decide which of them is bound.

- With the N64 motion relation and M = 3m, the exchange pulls at q = 1.1 are 0.21 K and 0.15 K (from the table of §5.17). The difference is 0.05 K. The order of the two depends on whether spin or isospin crosses with colour.
- A pair binds at 7.80 K on the face-centred lattice. So v₀ would have to lie in a window only 0.05 K wide, less than one percent of its size.

**So this route needs a coincidence, and nothing derived so far supplies it.** The two numbers are rough, because steps are not rare at M = 3m (§5.22).

**Still missing:** a pull that differs between the deuteron and two neutrons by an amount comparable to the pull itself.

### 5.29 Two whole nucleons looping around each other

This is the first candidate in which the pull itself differs strongly between the deuteron and two neutrons.

**1. The loop is one number on each pair (proved for each factor, checked numerically).** Let the three strands of one nucleon go once around the three strands of the other. That is 18 crossings, and it keeps both nucleons whole. On a pair of nucleons each factor gives a power of q, read from the contents of the Young diagrams:

| Factor | Pair | Power of q |
|---|---|---|
| colour | two colourless nucleons | 6 |
| spin or isospin | pair with total 1 | 10 |
| spin or isospin | pair with total 0 | 6 |

`nucleon_loop.py` applies the 18 crossings to six strands and finds the same powers.

**2. The two pairs differ strongly.** With spin and isospin crossing in opposite directions (§5.17), the powers combine as follows:

| | Deuteron (spin 1, isospin 0) | Two neutrons (spin 0, isospin 1) |
|---|---|---|
| Spin crosses with colour | 6 + 10 - 6 = **10** | 6 + 6 - 10 = **2** |
| Isospin crosses with colour | 6 + 6 - 10 = **2** | 6 + 10 - 6 = **10** |

If spin and isospin crossed the same way, both pairs would have 22.

**3. Whether it gives a pull depends again on which loops count.**

- **Only one direction:** the energy is linear in the power. It is a pull or a push according to the direction.
- **Both directions with equal weight, adding:** the gain per loop is log cosh(n log q), with n the power. It is always a pull. With one crossing per tick and M = 6ε, the pull at q = 1.1 is M/26 for n = 10 and M/570 for n = 2. On one corner of the face-centred lattice the first binds when M·l is above 10.7 and the second when it is above 50. **Between these lengths exactly one of the two pairs is bound.** It is the deuteron if spin crosses with colour, and two neutrons if isospin does.
- **Both directions, with equal numbers of loops each way:** exactly nothing. The loop is a number here, so a loop and its inverse cancel. This is stricter than in §5.25, where a little survived.

**Not covered:** the time a pair of nucleons spends looping instead of doing something else. The estimate assumes that they loop all the time, so it is an upper value. The other two pairs, spin and isospin both 1 or both 0, have power 6.

**So two open statements now decide this step,** and both have appeared before: whether spin or isospin crosses with colour, and which loops count. **Missing:** a rule for the loops. The paper's words contain crossings of both signs, and the q-ILP charges both the same.

### 5.30 The cost of a changing q from the paper's Dirac action

The owner, 14:41 UTC: *"Derive it from twisted Dirac"*. The paper has its own action for this operator: tr(𝒟²), plus the coupling to a state ψ (`qou-canonical-action`). So no fields need to be summed out, and the stand-in of §5.27 is replaced by this.

**The cost.** Write 𝒟 = q⁻¹N + (1 - q⁻¹)P = P + eM, with e = 1/q and M = N - P. Let e vary from place to place, e = c + ν. The action is exactly quadratic in ν, and the second-order part is

> **tr(νMνM) = Σ M_xy M_yx ν_x ν_y,** summed over pairs of places.

**It is never a positive cost (proved, two lines).** Suppose M has no part that stays at one place, M_xx = 0, as holds for any antisymmetric difference operator. Then the symmetric matrix M_xy M_yx has zeros on its diagonal, so its eigenvalues add up to zero. Unless it vanishes, some are positive and some negative. So whichever overall sign the action has, some changes of q lower it. On the face-centred lattice with equal steps along contacts, 62 percent of the waves have the opposite sign to the constant one (`dirac_cost.py`).

**The source.** A state ψ pushes on e at x with S(ψ)_x (Mψ)_x. For a nucleon resting at one place this is M_xx = 0. So in this action a resting nucleon does not pull on q at all, to first order.

**Conclusion.** **The paper's Dirac action gives no stable cost for a changing q, and no pull from it between nucleons at rest.** The pull of §5.26 does not follow. Two ways to change this lie outside the action as the paper states it: the fourth power tr(𝒟⁴), where the first term quadratic in curvature appears, and a version with 𝒟 and its transpose, whose cost is positive but acts at each place separately. Neither is adopted.

*Assumed:* M has no diagonal part. If the representative N has one, it adds a term at each place that must be known.

### 5.31 Hints from the literature: crowding, channels and strings

The owner, 14:41 UTC: *"Is there somewhere in the phyid x literature that we can look for hints the pull that binds? And where would we see it in terms of the braid relations/ vertex operators/transfer matrices?"* The abstracts of the three papers named here were read; the papers themselves were not.

**1. Crowding.** De Forcrand and Fromm (arXiv 0907.1915) find strongly bound nuclear matter in the strong-coupling limit of lattice QCD. By the coordinator's reading, the attraction there comes from nucleons displacing the surrounding pions. *Test here* (`crowding.py`): let active \g\g pairs come and go on the contacts of the face-centred lattice, each with weight w = q⁻² per tick for its two crossings, and let a nucleon make a pair at its contacts less likely by a factor λ.

> **For independent pairs the energy between neighbours is -log[(1 + w)(1 + wλ²)/(1 + wλ)²] per tick. It is always a pull,** because (1 + w)(1 + wλ²) - (1 + wλ)² = w(1 - λ)².

So the pull needs no light strand and no preferred direction of loops, only positive weights. It is the same for all pairs of nucleons. At q = 1.1, with M = 6ε:

| Pairs | Nucleon's effect on a contact | Pull | M·l to bind on this lattice |
|---|---|---|---|
| independent | blocks it (λ = 0) | 1.05 M, larger than the rest energy | above 1.4 |
| independent | two extra crossings (λ = q⁻²) | M/65 | above 11 |
| at most one per site | blocks it | M/12 | above 4.8 |
| at most one per site | two extra crossings | about M/4000 | above 90 |

*Derived:* the sign of the pull for independent pairs. For pairs that exclude each other it was computed on two small periodic cells, 18 and 27 sites, and is a pull in each. *Chosen:* that all pairs are summed over (the q-ILP takes only the cheapest word, which has no pairs), that pairs sit on contacts, whether they exclude each other, and λ. The q-ILP does not forbid a pair at a nucleon; it charges crossings, which suggests λ = q⁻² and not 0. A nucleon also shifts its own energy by its effect on twelve contacts, which is not included in M.

**2. Channels.** In the golden chain (arXiv cond-mat/0612341) neighbours prefer one fusion channel, and the energy is the Temperley-Lieb projector on it. The powers of q in §5.29 are weights of this kind. The spectral parameter of a transfer matrix would set the time a loop takes, which is one of the missing numbers.

**3. Strings.** In a chain whose energy is the sum of Temperley-Lieb projectors, a flipped place hops with amplitude 1 and two neighbouring ones feel a diagonal term of size q + 1/q (standard for the XXZ chain; sign and regime as for its bound states). **So there the crossing itself fixes pull/hop = q + 1/q, with nothing free.** On a line the threshold is 2, so a pair is bound for every q ≠ 1. On the face-centred lattice the threshold is 7.80, and q + 1/q is 2.01 at q = 1.1. So the same rule does not bind there near q = 1.

**4. A pion vertex that depends on spin** is worked out in §5.32.

**What this changes.** Crowding is the first pull whose sign follows with no preferred direction. Its size depends on the four choices above. It does not separate the deuteron from two neutrons; the loops of §5.29 or the vertex of §5.32 could.

### 5.32 A pion-type vertex: spin tied to direction

The owner, 14:43 UTC: *"Try all"*. This is the fourth idea of §5.31. The other thread has the second and third.

**What was already in this repository.** `2026-12-04-g5-exchange-sign-tensor.md` shows that a coupling of spin to direction does nothing to two neutrons, for every q, and that it needs two separate crossings between the nucleon pair and a pair of strands standing for the direction. A bond letter, or one crossing, contains none of it. `2026-09-03-tensor-coupling-cannot-unbind-singlet.md` has the classical version in Lean.

**What is new: the threshold on the face-centred lattice** (`pion_vertex.py`). A field of isospin 1 has the range of the active pair, m² = q + 1/q - 2. It couples to a nucleon through τᵃ Σ_d (σ·d) φᵃ(x + d), summed over the twelve contacts d. Exchanging it once between two nucleons at rest gives an energy of strength λ. Nucleons hop with amplitude K and never share a corner. The least λ that binds:

| q | Deuteron | Two neutrons |
|---|---|---|
| 1.1 | **8.0 to 8.1 K** | about 310 to 330 K |
| 1.5 | **8.2 to 8.3 K** | about 90 K |

*Control:* the same program gives 7.80 K for the plain pull between neighbours, the exact value of §5.19. The numbers are extrapolated from four pair sizes, and the ranges are the spread between two fits.

- **Between those two values exactly the deuteron is bound.** The window is a factor of about 40 at q = 1.1, where the exchange difference of §5.28 had a window of under one percent.
- **The part that depends on direction does the work.** At equal binding (0.2 K), that part alone binds the deuteron at 9.3 K, against 11.0 K for the whole, and never binds two neutrons. The part without direction is the same for both pairs and needs 391 K.
- **The open choice of §5.18 is not used.** Only spin can be tied to a direction in space, so the favoured pair is the deuteron, whichever of spin and isospin crosses with colour.

**Derived and chosen.** *Derived, given the vertex:* which pair is favoured, and the thresholds. *Chosen:* the vertex itself, that its field has isospin 1 and the range of the active pair, one exchange with nucleons at rest, ordinary (q = 1) spin matrices, and the strength λ, which stays free. No word of the q-ILP between two nucleons has been shown to contain the two crossings with a direction.

**The missing statement.** *Which strands carry the direction of a contact, and does the least word of two touching nucleons cross them twice?* The vertex follows only if it does. §5.34 shows that an active pair cannot do this.

### 5.33 Where the four ideas stand

The thread on joint alpha and beta decay worked out the second and third ideas of §5.31 (`joint-alpha-beta-2026-12-27/binding-hints.md` in the project files). One of its statements was checked here on six strands at q = 1.1 and 1.3 (`nucleon_nine.py`): **nine crossings of one nucleon over another act on spin, or on isospin, as q⁴ times one crossing of two doublets.** This explains the powers 10 and 6 of §5.29. It holds when both nucleons have the same inner word, and was checked for two such words. With different inner words the crossing exchanges the words.

| Idea | Gives a pull? | Tells the deuteron from two neutrons? | Still chosen |
|---|---|---|---|
| Crowding (§5.31) | yes, every version tried | no | summing over pairs, where they sit, whether they exclude each other, a nucleon's effect on them |
| Channels | one pair pulled, the other pushed | yes, which one depends on the loop direction and §5.18 | one number λ: its sign is the direction of the loops, its size their duration |
| Strings | on a line for every q ≠ 1; on this lattice only for q above 7.67 | not tested | the energy itself |
| Spin tied to direction (§5.32) | yes, above 8 K | yes, the deuteron | the vertex and its strength |

**Crowding does not supply the missing λ.** It gives the same factor for every pair of nucleons, so it can only add a common pull. λ is what separates the pairs.

### 5.34 The active pair cannot carry the direction of a contact

*Question from §5.32:* can the two strands of an active \g\g pair stand for the direction of a contact, and does the cheapest braid of two touching nucleons cross them twice? **No to both.**

**1. A pair that comes from the vacuum and returns to it leaves no trace of direction (proved).** A pair starts and ends with total spin 0. Every braid word commutes with the quantum group of spin. So whatever word is used, and however many pairs, what is left on the two nucleons also commutes with it. By Schur's lemma it is one number on total spin 1 and one number on total spin 0. The three states of total spin 1 are never told apart, so none of them can be lined up with a contact. In the four-strand language, the element X_q that ties spin to direction gives zero on a pair of total spin 0. *Checked* on 200 random words of 14 crossings each, with one pair and with two, at q = 1.1 and 1.3 (`direction_pair.py`).

**2. The cheapest braid does not touch the pair (by §5.3).** Its 12 crossings are two separate nucleons, and the pair stays inactive. If even one strand of the pair is caught by the nucleons, at least 7 strands cannot be pulled free, so a neutral word costs at least 14.

**3. Crossing twice is not enough in a neutral word (computed).** Each nucleon is one doublet strand here, as §5.33 allows. The shortest words with any part along X_q have four crossings, all four between the nucleons and the pair. But they leave strands linked or exchanged. Among words that return every strand to its place with every two strands unlinked, none with up to 8 crossings has such a part. Longer ones were not searched.

**What a pair can still do.** It can make the energy depend on the total spin, as the loops of §5.29 do. It cannot supply the vertex of §5.32, so that vertex does not follow from the q-ILP.

**Where a tie between spin and direction could come from.** It must be something that does not commute with spin alone, so it cannot be a braid word. The paper has one such object: the connection as the first-order part of the frame coaction, X → Λ¹ ⊗ X (`prop:connection-jet-of-coaction`). If the frame acts on spin ½ in the usual way, this map is Σ σᵢ ⊗ eⁱ at q = 1, which is the form of the trial vertex, with eⁱ a direction **of the frame**. That is the twisted Dirac route the owner chose for the changing q.

**The missing statement is one the paper already lists as open.** *Which frame direction in Λ¹ belongs to each of the twelve contacts?* In geometry this map is called a soldering. The named choice **N28** says that the frame directions themselves are derived (four of them: three spin directions, which are the only ones at first order, and the inner form θ), and that the soldering is chosen. So the vertex of §5.32 needs the lattice version of N28, not a new kind of assumption.

**On the face-centred lattice only one number is left (computed, at q = 1).** Ask that the map respect the 24 rotations of the lattice, acting on the frame in the usual way. Then the map from contacts to directions is unique up to a factor: contact d goes to the vector d (`solder_fcc.py`). So the shape Σ_d (σ·d) of the trial vertex is forced, and only its strength is free. The assumption is that rotations of the lattice act on the frame. For q ≠ 1 the quantum group does not contain these rotations, so the argument holds only at lowest order in q - 1.

**What still does not follow:** the factor, that isospin enters through τᵃ, and what plays the field that carries the exchange.

### 5.35 The strength of the spin-direction pull, from the Dirac operators in the paper

*Question:* does a Dirac operator in the paper fix the strength of the vertex of §5.32?

**1. The operator in the action has no such vertex.** `dirac-power-expansion-action-terms` says that 𝒟 = q⁻¹N + (1 - q⁻¹)P carries no Clifford action. So nothing in it multiplies a direction by a spin matrix. The frame-coaction candidate of §5.34 is therefore an addition to the action, not a part of it.

**2. The spinor operator in the paper gives strength zero for a nucleon at rest (by hand).** `woronowicz-3d-kostant-quillen-bismut-spinor` has 𝔸 = q⁻¹D + ħ_q m Γ, with ħ_q = 1 - q⁻¹ and DΓ = -ΓD. *Reading chosen here:* D contains σ·p, and Γ is the mass term, so a nucleon at rest is an eigenstate of Γ. Let the mass term φ = ħ_q m vary in space. The square then gains the term q⁻¹[D, φ]Γ, which is of the form σ·∇φ. But this term anticommutes with Γ, so its mean value in any eigenstate of Γ is zero. **A varying q gives no pull that ties the spin of a resting nucleon to a direction.** The operator also contains no isospin.

**3. What would give it: a mass term that can turn (trial, not in the paper).** Replace mΓ by m(Γ cos θ + Γ' sin θ τᵃnᵃ), with a second matrix Γ' that anticommutes with D and Γ. Rotating the angle away leaves

> **(q⁻¹/2) σ·∇θᵃ τᵃ,**

which does not vanish at rest (`turning_mass.py`). So the shape, the isospin and the strength of the vertex all follow from this one assumption. This is the standard pion of chiral models.

**4. One number is still missing, and the paper has already shown that it is free.** The pull is the square of the vertex divided by the stiffness f² of the angle, the energy a slowly changing θ costs: ½ f² ∫ |∇θ|². With the thresholds of §5.32, and the hop K = 1/(4Mℓ²), the deuteron binds when

> **f² ℓ/M is below √2 q⁻²/(8 λ_c), with λ_c the threshold in units of K:** 0.018 at q = 1.1 and 0.0095 at q = 1.5.

`chiral-relations-leave-pion-decay-constant-free` proves that the leading chiral relations leave f free. It is the same kind of gap as the cost of a changing q (§5.27, §5.30): the vertex can be derived, the stiffness cannot.

**The missing statement.** *What does it cost to change a field from one place to the next?* The changing q and the turning angle both wait for it. The action's tr(𝒟²) gives no positive answer for q (§5.30).

**Lean.** The statement of §5.34 that braid words with vacuum pairs see no direction is checked in Lean (`QOU/Nuclear/BraidWordsNoDirection.lean`; no `sorry`, standard axioms). It has two parts. What a word leaves on the nucleons commutes with the symmetry. On a block with one top state, which lowering spans, only multiples of the identity do that. So this covers every total spin. It is stated for any category that is linear over a commutative ring, without matrices. That one total spin of the quantum group forms such a block is standard and is not part of the file.

### 5.36 The ruled bond already separates the deuteron from two neutrons

*Pointed out by the thread on nucleon graphs.* By the ruling of 2026-12-07 the bond between two nucleons is e = q - σ, with each nucleon an isospin doublet (`2026-12-27-bond-moves-proton.md`). §5.10 and §5.11 used a pull that ignores isospin and missed this.

**What it does.** e is [2] = q + 1/q on the isospin 0 combination of a proton and a neutron, and 0 on isospin 1. So with energy -g e on each contact and g > 0:

- **Two neutrons are never bound by it,** for any g and any number of neutrons.
- **The deuteron is bound on the face-centred lattice once g[2] passes 7.80 K** (§5.19), so once g passes 3.88 K at q = 1.1.
- **Four touching nucleons** with isospin 0 have a total pull of 6g at q = 1, three times that of the deuteron at rest (computed). So the limit of 3 in §5.11 applies to nucleons that cannot move into empty places. With empty places the ratio could be larger or smaller. *Corrected at 16:10 UTC:* §5.40 finds about 2.3 to 2.4 for this bond, not a larger value.

This does not use the open choice of §5.18, a direction in space, or a loop direction.

**How it relates to the missing number λ.** Near u = 1 the transfer matrix of §5.31 is R(u) = h + λ(σ + σ⁻¹), and σ + σ⁻¹ = [2] - 2e. Over a contact of duration τ this is an energy -g e with

> **g = -2λ/(hτ),** up to a constant that is the same for every pair.

So the strength g of the ruled bond and the number λ of the channel route are one unknown, if the bond acts for one contact at a time and on isospin alone. The ruled sign, g > 0, then fixes the sign of λ. It does not fix its size.

**What is still open.** The size of g against the hop K, whether the bond needs contact or has a range, and what spin does. The sheets of the covering are no longer read as proton and neutron, by the same thread, so the two-contact threshold of §5.21 is not needed for that graph.

### 5.37 The size of g

**The starting point.** The thread on alpha and beta decay found that if all contacts are equal, and the order round a triangle must not matter, the only non-trivial contact is one bare crossing (`binding-hints.md`, "Contacts round a triangle"). With spin and isospin crossing in opposite directions, one pass pulls the deuteron by 2 log q and pushes two neutrons by the same. *Question:* is that the ruled bond -g e, and does it give g?

**1. As it stands, no.** The ruled bond gives two neutrons exactly 0, not a push. The difference matters most for helium-4. Below are the lowest contact energies when all nucleons touch and share one space wave, near q = 1, in units of ε, with one pass per tick (`bond_constant.py`):

| What crosses | Two neutrons | Deuteron | Three nucleons | Helium-4 |
|---|---|---|---|---|
| spin and isospin, opposite ways | +2 | -2 | 0 | **0** |
| isospin only | +1 | -1 | 0 | **0** |
| isospin only, equal nucleons feel nothing (the ruled bond) | 0 | **-2** | -3 | **-6** |

In the first row the energy is -ε[S(S + 1) - T(T + 1)] for any touching group. It is zero whenever spin and isospin are equal, so a compact helium-4 gains nothing.

**2. The ruling supplies what is missing.** That e is 0 on two equal nucleons fixes the common constant. One inverse isospin crossing, measured so that equal nucleons feel nothing, has weight 1 on isospin 1 and size q² on isospin 0. So its logarithm is

> **-(2 log q/[2])·e per pass, which is the ruled bond with g = 2 log q/([2]τ) for one pass per tick τ.**

Then g[2] = 2ε = M/3 for every q, and g tends to ε = M/6 as q goes to 1. The sign g > 0 is the choice of the inverse crossing.

**3. Is it enough?** The deuteron binds on the face-centred lattice when M·l is above:

- **2.4** if a pass takes one tick,
- **7.3** if its nine crossings take nine ticks, because the pull is then M/27.

At q = 1.1 these are 5 and 13 steps of the N64 lattice, as the other thread found. Two neutrons never bind.

**4. The sign that thread left open.** The crossing has a negative value on both favoured pairs and a positive one on the other two. Two nucleons in a symmetric space wave have antisymmetric labels, so the exchange rule for fermions gives the same factor -1 to both favoured pairs. The sign cancels there, and only the size is left.

**What is given, what is chosen**

| Step | Status |
|---|---|
| The bond is e = q - σ, zero on equal nucleons | ruled |
| A contact is one bare crossing | follows if all contacts are equal and order does not matter; both are assumptions |
| Only isospin crosses | chosen, to match the ruled bond; the two-way version fails for helium-4 |
| The energy is the logarithm of the weight, over the time of a pass | the ruling "Trace is weight, log is energy", with the crossing clock for the time |
| Whether a pass takes 1 or 9 ticks | open |

**The conflict that remains.** M = 6ε counts crossings, and every crossing costs. By that count a pass of two nucleons costs 9ε instead of gaining 2ε. The gain comes from the second rule, the logarithm of a weight, whose unit is κ in §5.1. So in general

> **g[2]/M = (1/3)·(κ log q/ε).**

**The size of g is the ratio κ/ε of §5.1,** the one constant the q-ILP leaves open, and not a new unknown. The value M/3 assumes that both rules run on the same clock, so that κ log q = ε. Nothing found so far proves that. It also remains to be said why a pass is weighed by its logarithm and not charged for its crossings.

### 5.38 One rule for crossings and weights

§5.37 ended on a conflict: counting crossings charges a pass of two nucleons, and the logarithm of its weight rewards it.

**The rule.** Give each braid word w the weight x^c(w)·ρ(w), with c its number of crossings, x < 1 a cost factor and ρ its value on the state. In each round of length τ add the weights of the allowed words. The energy is -log of the sum, divided by τ. Write x = e^(-ετ).

- **One word alone** gives E = ε·c - log|ρ|/τ. That is the form of §5.1, with κ = 1/τ. So a crossing costs, and its weight counts too.
- **When x is small** only the cheapest word matters, and the sum becomes the q-ILP: crossings first.
- **At a contact** both "nothing" and "one pass" are allowed. The sum is 1 + x⁹ρ, which is above 1 when ρ > 0. **So there is a pull even though the pass costs nine crossings.** The conflict was between a cheapest word and a sum.

**Status: a labelled probe, not an energy rule.** The ruling of 2026-12-04 keeps the cheapest word as the ground state, and allows averages over the partition function Z = Σ q^(-cost) only as a labelled probe. The sum above is of that kind, so nothing in this section replaces the q-ILP. (Added at 15:35 UTC; the thread on alpha and beta decay pointed it out.)

**What it says about the ruled bond.** For one contact of two strands the sum is 1 + s·x·σ, with s the sign from exchanging two strands. It is a multiple of e = q - σ exactly when s = -1 and x = 1/q:

> 1 - σ/q = e/q.

So **if** the ruled bond is this sum, then x = 1/q, that is **ετ = log q**. This is the equal clock that §5.37 had to assume, and it fixes the ratio κ/ε of §5.1. That φ = -1/q makes 1 + φσ reproduce itself is from the thread on alpha and beta decay. New here is reading its size as the cost of one crossing.

*Extra inputs in this reading* (from the same thread, `contact-strength.md`):

- The q-ILP as written leaves x free. The paper has x = 1/q only in the definition of Z (`q-ilp-crystal-limit`), without the weight ρ and without the sign s.
- σ⁻¹ is left out. With σ⁻¹ allowed at the same x and sign, the contact is 1 - (σ + σ⁻¹)/q. That is -q⁻² on isospin 1 and 2 + q⁻² on isospin 0, which is not a multiple of e.
- With isospin alone, x = 1/q is the break-even point: a word of n crossings has size at most qⁿ. For smaller x no word pays for its crossings. For larger x the gain has no limit. With colour and spin the bound is different.

**What it gives for two nucleons** (`one_rule.py`). The weight of a pass with its exchange signs is q⁵ for the deuteron and q for two neutrons, by the same thread. Let light take k rounds to cross a contact, l = kτ. Then, with x = 1/q:

| q | Pull, deuteron | Pull, two neutrons | Deuteron binds for k above | Two neutrons bind for k above |
|---|---|---|---|---|
| 1.05 | 2.05 M | 1.77 M | 3.33 | 3.59 |
| 1.1 | 0.91 M | 0.67 M | 2.56 | 2.98 |
| 1.2 | 0.36 M | 0.19 M | 2.13 | 2.92 |
| 1.5 | 0.07 M | 0.02 M | 2.11 | 4.58 |

- If k is a whole number, then at q = 1.1 and 1.2 the value k = 3 binds both, and k = 2 binds neither. At q = 1.5, k = 3 and 4 bind only the deuteron.
- Near q = 1, with x left free, no pair binds for k below 3.04, whatever x is.
- **These pulls are not small against M near q = 1,** because crossings then cost almost nothing. The motion relation K = 1/(4Mℓ²) and the rest energy M = 6ε are then not reliable.

**Two things that do not fit.**

1. *The bond at nucleon level.* This sum pulls two neutrons too. The ruled bond gives them 0. So a pass of whole nucleons is not the ruled bond, only the contact of two strands has its form. The exchange of isospin alone (§5.37) does.
2. *The crossing clock.* If one crossing takes one tick, a word of c crossings lasts c ticks. Its energy is then ε·c/c = ε at the first level, the same for every word, and M = 6ε is lost. **So "one crossing is one tick" and "energy counts crossings" cannot both hold under one rule.** The rule needs one round of a particle's braid per tick, whatever its length. Results in §5.22 to §5.25 that use both are affected in the same way.

**Also open.** A free nucleon is one fixed word here. If its own other words were added to the sum, its rest energy would fall below 6ε.

### 5.39 Planck time and Wick time

The owner, 15:58 UTC: *"there is plank time tick which is complete reeb circuit. then there is the wick time that is sub-plank and on which the crossings CNA happen. they are already related"*. This settles the conflict of §5.38: energy is counted per Planck tick, and crossings take place inside it. It replaces "one crossing is one tick".

**What the paper gives.** With ħ_q = 1 - 1/q, one Reeb circuit lasts t_P = q/(q - 1), so ħ_q·t_P = 1 (`discrete-planck-step`). By the owner's remark of 21 December, Wick steps go down the tower: step j has the share q^(-j)·ħ_q of the circuit, j = 0, 1, 2, … (`down_step_sub_planck`). Let each crossing take one step.

**1. Every braid fits inside one tick (from the paper's own sum).** The first c steps take

> ħ_q(1 + q⁻¹ + … + q^(-(c-1))) = **1 - q^(-c)** of the circuit,

which is below 1 for every c. The sum is in `spacetime-length-distance-layers`. So a nucleon (6 crossings) and a pass of two nucleons (9) each fit in one Planck tick, and "one round is one tick" holds for a word of any length. With equal steps of size ħ_q only q/(q - 1) crossings would fit, 11 at q = 1.1.

**2. The part of the tick that is left is q^(-c).** This is the factor x^c of §5.38 with x = 1/q. Its logarithm counts crossings:

> **-log(part left)/t_P = c·log q/t_P, so ε = log q/t_P and M = 6 log q/t_P.**

**3. What this settles.**

- *The two energy rules share one clock.* κ = 1/t_P and ε = log q/t_P, so κ log q = ε, and the open ratio of §5.1 is 1/log q. §5.37 had to assume this.
- *A pass takes one tick, not nine.* So the pull of the ruled bond is g[2] = M/3, and the deuteron binds on the face-centred lattice once a contact is longer than 2.4/M.

**4. What is given and what is read in**

| Step | Status |
|---|---|
| One tick is one Reeb circuit; crossings happen in Wick time | ruled |
| Wick steps shrink by 1/q each | ruled on 21 December; the size of a step is in Lean |
| Each crossing takes one step | a reading. The paper models one step as one braiding, but with equal steps |
| The weight of a word is the part of the tick it leaves | **chosen.** It is what turns the time into an energy |

*The thermal step does not give the cost by itself.* σ_q multiplies a state of Reeb weight n by q^(-2n). Braid words commute with the torus, so they have weight 0 and σ_q leaves them unchanged. The cost of a crossing comes from the shrinking steps, not from σ_q.

**5. What changes in earlier sections.** In §5.23 and §5.24 a loop of two crossings took two ticks. It now takes one. The amplitude g_p doubles, and by §5.24 its result has not settled: with one pair per corner the pull becomes a push. **So the pair pull of §5.23 no longer has a reliable size.** The nine-tick rows of §5.37 fall away. The lattice relation in §5.25 keeps its form if light crosses one lattice step per Planck tick, which is an assumption.

**A caution on units.** M = 6 log q/t_P is in the paper's internal units. If t_P were read as the Planck time in seconds, M would be near the Planck mass. The ratios used here, such as g/M, do not depend on the unit. The paper also records two different expressions for the Planck time (`energy-scale-planck`); this section uses q/(q - 1).

### 5.40 Helium-4 with the ruled bond

*Asked by the thread on nucleon graphs.* Do four nucleons bind more than two separate deuterons, if touching pairs pull with strength v in the channel spin 1, isospin 0 only? v = g[2] is the pull and K the hop, on the endless face-centred lattice with never two nucleons on a corner. A random walk carries the full spin-isospin state of the four (`fcc_four_mixed.py`). It reads a single pair about 3 percent too deep at time step 0.004, so the last column uses a pair from the same program.

| v/K | Two deuterons, exact | Two deuterons, same program | Helium-4 | Gain |
|---|---|---|---|---|
| 10 | 0.94 | 0.96 to 1.05 | 1.10 | not resolved |
| 11 | 1.81 | 1.88 | 2.07 ± 0.03 | 0.2 |
| 12 | 2.86 | 2.99 | 3.25 ± 0.03 | 0.25 |
| 13 | 4.06 | 4.15 | 4.65 ± 0.04 | 0.5 |
| 14 | 5.36 | 5.45 | 6.17 ± 0.03 | 0.7 |
| 17 | 9.76 | about 10 | 11.7 | 1.7 |

Rows 11 to 14 come from a longer run (four seeds for helium-4, two for the pair, time 12, `fcc_four_long.py`), and the energies had stopped changing. The errors are statistical only.

- **Four nucleons bind with the ruled bond alone from about v = 11 K upwards.** At 11 K and 12 K the gain is small, so the exact edge is uncertain. At 10 K it can't be told from zero.
- **Between 7.8 K and about 10 K there may be deuterons with no helium-4.** With v = M/3 and K = 1/(4Mℓ²) (§5.39, conditional), v = 11 K means Mℓ of about 2.9.
- **Helium-4 is only 2.2 to 2.4 times as deeply bound as the deuteron.** For very strong pulls the ratio goes to 3. Comparison only: the measured ratio is about 12.7. **So the ruled bond alone does not make helium-4 special.** The cases of §5.20, with a second and weaker pull in the other channel, gave 7 to 38.

**The missing piece** is a pull that two neutrons feel as well, too weak to bind them alone. The ruled bond has none.

### 5.41 Two ways out of 12 against 16

*Asked by the owner (15:59 UTC): the q-ILP compares crossings first, and two nucleons cost 12 apart and at least 16 joined and neutral. How is that resolved?*

**(a) Add up all braids in a tick.** Not derived.

- Wick time gives a factor q^(-1) per crossing, given the reading of §5.39. With it a joined word at 16 is suppressed by q^(-4), which is 0.68 at q = 1.1, not forbidden. So a pull exists although 12 is the cheapest.
- It does not say why to add braids up instead of taking the cheapest. That is an extra rule. By the ruling of 2026-12-04 the sum is a labelled probe.
- It does not give the minus sign of the ruled bond and does not exclude the inverse crossing.

**(b) Do not charge for photons.** Three versions, `free_contact*.py`:

| Version | Result |
|---|---|
| Every photon crossing is free | Fails. The nucleon is itself three photon letters, (σ₀σ₁⁻¹)³, so it would cost 0 |
| Only photon letters written between nucleons are free | Depends on how the word is written: a photon at the contact uses a crossing of two strands of the same nucleon |
| **A crossing is free when its two strands belong to different nucleons** | Can be read off any word. The nucleon keeps its cost 6. Joined neutral words then cost 12 as well |

With the third version the count ties at 12 and the action decides. The joined words tried are built from k commutators of the loops of one strand around two strands of the other nucleon. The numbers are the lowest full trace found in a random search of up to 2000 words for each k, divided by that of two separate nucleons.

| k | q = 1.02 | q = 1.1 | q = 1.3 |
|---|---|---|---|
| 1 | 1.00000 | 0.9990 | 0.917 |
| 2 | 0.99999 | 0.9959 | 0.452 |
| 3 | 0.99998 | 0.9909 | -0.018 |
| 6 | 0.99995 | 0.9739 | -1.127 |

- **The action picks the joined side.** So this rule does give a pull.
- **It gives the same pull to pn, nn and pp.** The full trace adds over all isospin states of the word and does not know which pair it is (§5.4). Split by isospin, the k = 1 words lie below 1 in both channels at q = 1.1: 0.9972 at the lowest for isospin 0 and 0.9984 for isospin 1.
- **No lowest word was found.** Every further photon is free and lowers the action again, and at q = 1.3 the action goes below 0, where its logarithm has no meaning. This is a search and not a proof that there is no minimum. If there is none, the q-ILP has no ground state under this rule, and something must limit the number of photons. The length of a tick does not: every word fits into one (§5.39).
- The middle level of the cost, the number of active pairs, was not compared here.

**So neither way resolves 12 against 16 by itself.** Free photons between nucleons is the more promising one, and it still lacks two things: a limit on the number of photons, and a reason for isospin 0 to gain more. The ruled bond e = q - σ has the second by construction: it is [2] on isospin 0 and 0 on isospin 1.

**One quark of each nucleon.** The alpha and beta thread derived what e gives when it acts on one quark of each nucleon: the isospin 1 pull is r = (3D - 1)/(D(D + 1)) of the isospin 0 pull, with D = q² + 1 + q⁻². Checked here separately by projecting the six strands (`tangent_photon.py`): 0.6667, 0.6653, 0.6616 and 0.6484 at q = 1, 1.05, 1.1 and 1.2, as the formula says. This is the kind of weaker pull that §5.40 lacks. Which of the two readings of the bond holds, whole nucleon or one quark, is not derived.

### 5.42 Does the ruled bond follow from photon words?

*Question left by §5.41.* Take a word between two nucleons and average it over the inner states of both, each with isospin 1/2, for total isospin T. By Schur's lemma the result is one number for each T, so it has the form a + b·e with e = q - σ the ruled bond on whole nucleons. The ruled bond alone means that T = 1 gets exactly nothing. Computed at q = 1 to 1.3 (`photon_channels.py`), no inner word:

| Word at the contact | T = 0 | T = 1 | T = 1 over T = 0 |
|---|---|---|---|
| One photon letter, σσ'⁻¹ (mean of the four letters), q = 1 | -1/6 | +1/18 | -1/3 |
| The same at q = 1.1 | -0.180 | +0.047 | -0.26 |
| Smallest neutral word, (σσ'⁻¹)³, averaged with its inverse, less 1, q = 1.05 | -1.06·10⁻⁴ | -0.86·10⁻⁴ | 0.809 |
| The same at q = 1.1 | -1.57·10⁻³ | -1.27·10⁻³ | 0.808 |
| The same at q = 1.2 | -0.0220 | -0.0176 | 0.803 |

- **One photon letter** acts at q = 1 as (1/9)·(τ_A·τ_B)/2, the pure product of the two isospins with no constant part. If it lowers the energy of a deuteron, it raises that of two neutrons by a third as much. It is one factor of a word and not a closed neutral word, so using it means using a first-order amplitude and not the q-ILP cost.
- **Neutral photon words, averaged with their inverses,** lower the trace in both channels, more for T = 0. The shift falls like (q - 1/q)⁴ as q goes to 1 (from the values at 1.05 and 1.1). The commutators of §5.41 give the same numbers to all digits printed.
- **So the ruled bond does not follow from either.** Its shape needs a crossing of whole nucleons. One photon letter overshoots, because it pushes two neutrons apart. Neutral words undershoot, because they pull two neutrons 0.81 times as strongly.
- **A single word does not do this** (correction, found by the alpha and beta thread and checked here). At q = 1.1 one of the two smallest words shifts T = 0 by -3.95·10⁻³ and T = 1 by -5.25·10⁻³, and its inverse by +0.82·10⁻³ and +2.72·10⁻³. So **the cheapest word favours two neutrons, 1.33 times.** The part that changes sign under inversion is the larger one, and only the average removes it.
- **So neutral photon words favour the deuteron only if words and inverses are averaged.** Picking the cheapest word, as the q-ILP does, gives the wrong pair. With the average, a deuteron would bind and two neutrons not for 7.80 < v/K < 9.6, if spin plays no part and the action is read separately for each isospin. Both are further choices, and the size is not fixed.

### 5.43 Free photons have no cheapest word

*Question left by §5.41: what limits the number of photons?* If they are free, nothing does.

Take the two free commutators X and Y of §5.41 and H = X^m Y^n. All their crossings are between the two nucleons, so N·H^k costs 12 for every k, with N the two nucleons side by side. X alone only turns: its eigenvalues have size 1. Some products do more: the largest eigenvalue of H is complex and larger than 1 in size. The full trace of N·H^k then grows in size and keeps changing sign as k grows, so it has no lower bound.

| q | m, n | Largest eigenvalue of H | Full trace over the separate value at k = 9, 25, 41 |
|---|---|---|---|
| 1.05 | 60, 105 | -0.050 ± 1.051i | 0.25, -0.84, -2.5 |
| 1.1 | 9, 27 | -0.016 ± 1.059i | 0.28, -0.16, -1.9 |
| 1.2 | 2, 8 | -0.205 ± 1.078i | -0.55, 3.8, -15.5 |
| 1.3 | 1, 4 | -0.327 ± 1.129i | -0.41, -13.1, 207 |

*Computed, `no_minimum.py`; the step from the eigenvalue to the missing bound is by hand. At q = 1.02 the search was too short to find such a product.*

Consequences:

- **With free crossings between nucleons the q-ILP has no ground state** at these q.
- **Charging them at the first level brings back 12 against 16, and no bond.** The same holds if photons are counted at a second level before the action: no photon is then always the cheapest.
- **So an ordered cost gives either no bond or no ground state.** A cap on the number of photons in one tick would give both, but the cap is then a free number that sets the strength.
- **A finite price per crossing is not enough if the energy contains the trace itself:** the trace falls geometrically in k and the price grows only linearly (correction, from the alpha and beta thread, `finite-photons.md`). With the logarithm of the trace the question is open.
- **The logarithm is not defined on every neutral word,** because the full trace takes negative values. E = ε·(crossings) + κ·log(action) therefore needs a rule for those words, even with a finite price.

### 5.44 The order of the input strands

*Owner, 16:22 UTC: does the sum have to do with the ambiguity of the order of the input strands, and a weighted count over the arrangements?* **Yes for the shape of the weights. Not for the preference for the deuteron.** The argument for two strands was suggested by the coordinating session and is checked and extended here.

**Setting.** σ² = hσ + 1 with h = q - 1/q. For an order w of n strands let T_w be its shortest positive braid, with ℓ(w) crossings. Put S = Σ a_w T_w over the n! orders, with a_1 = 1.

**Assumption (order ambiguity).** Changing the order of the input changes S by a factor only: σ_i S = c S for every i.

*Claim (by hand).* Then a_w = c^ℓ(w), and c = q or c = -1/q. *Proof.* Let s_i w be longer than w. Compare the coefficients of T_w on both sides: a_(s_i w) = c·a_w. Compare those of T_(s_i w): a_w + h·a_(s_i w) = c·a_(s_i w). The first gives a_w = c^ℓ(w) by induction on the length. Together they give 1 + hc = c², so (c - q)(c + 1/q) = 0. ∎ Checked for n = 2, 3 and 4 in the regular representation: both solve it, and each is the only solution (`strand_orders.py`).

**What this replaces.** For c = -1/q and two strands, S = 1 - σ/q = e/q, the ruled bond over q. Three inputs that §5.38 put in by hand now follow from one assumption:

| Input | Now |
|---|---|
| Factor 1/q per crossing | follows, up to the choice of c |
| Minus sign | the same choice of c |
| No inverse crossing | follows: each order has one word, its shortest positive one. Choosing positive words fixes the mirror image |
| A limit on the crossings | follows: the sum has n! terms and at most n(n - 1)/2 crossings each |

**The factor 1/q from the Planck tick.** Wick time alone does not derive it. It needs the reading "weight = part of the tick left" (§5.39). Order ambiguity gives the size q or 1/q without that reading. The two agree on 1/q as soon as a crossing has to make a weight smaller, for q > 1.

**Which sign.** The nucleon fixes it, here at q = 1 and in §5.45 for other q. Its three quarks form a colour singlet and are symmetric in spin and isospin together, so a swap of two whole quarks gives -1 (computed). With c = +1 the sum over its orders cancels, and there would be no nucleon.

**It has to run over whole quarks, with spin, isospin and colour.** On isospin alone the sum over three strands is zero, since isospin has two states. A nucleon would vanish.

**Two nucleons, q = 1, both at the same place.** Sum over the 20 ways to choose which three quarks belong to which nucleon, sign -1 per swap. It is divided by 2, the value for two nucleons that swap only as wholes.

| Spin, isospin | One-quark swap | Sum over 20 orders, divided by 2 |
|---|---|---|
| 1, 0 (deuteron) | -1/81 | **10/9** |
| 0, 1 (two neutrons) | -1/81 | **10/9** |
| 0, 0 | 7/27 | 0 |
| 1, 1 | 31/243 | 0 |

- **The deuteron and two neutrons get the same 10/9.** So the sum does not pull one and leave the other unbound at q = 1.
- The two zeros are exclusion: such a pair cannot sit at one place. A weight 0 means "forbidden" and not "no pull". The same care is needed for e/q on whole nucleons, where two neutrons get weight 0.
- 10/9 is a weight of a state and not yet an energy. Turning it into a pull needs a rule, for example the logarithm.
- **Away from q = 1** spin and isospin cross in opposite ways, so the crossing of a whole quark no longer has just two eigenvalues, and the claim does not apply to it as it stands. §5.45 takes the same weights there and computes the result.

**Photons are already in it** (from the alpha and beta thread). From σ_i S = cS, every braid b gives bS = c^(writhe of b) S. A neutral photon word has writhe 0 and leaves S unchanged, so it adds no pull. For whole quarks this holds at q = 1 only. Neutral words act as 1 for both values of c, so they cannot choose the sign.

**Is it allowed?** The ruling of 2026-12-04 concerns a sum over competing braids, weighted by cost. This sum runs over the orders of one state, so it is a different object. Among its terms the cheapest is still the one with no crossing. Using it as an energy needs the owner's yes, and until then it is a labelled test.

### 5.45 Strand orders away from q = 1

The quark crossing is X = colour × spin × isospin, with spin and isospin crossing in opposite ways (§5.17). `strand_orders_q.py` builds the nucleons and the two-nucleon states and adds up the 20 orders exactly as in §5.44, with weight (-1/q)^(crossings).

**The nucleon picks -1/q for every q tried.** X acts on it as -1/q for both neighbouring pairs (q = 1.0001, 1.1 and 1.3, error below 10⁻¹²). So inside a nucleon the reordering assumption of §5.44 holds, and all its orders add with the same sign.

**Two nucleons at one place, sum of the 20 orders over the value for swaps of whole nucleons only:**

| Case | q | Deuteron | Two neutrons |
|---|---|---|---|
| Either | 1 | 1.111 | 1.111 |
| Spin crosses with colour | 1.1 | **1.123** | 1.107 |
| Spin crosses with colour | 1.3 | **1.198** | 1.086 |
| Isospin crosses with colour | 1.1 | 1.107 | **1.123** |
| Isospin crosses with colour | 1.3 | 1.086 | **1.198** |

- **Both pairs gain, and q ≠ 1 separates them.** The gain above 1 of two neutrons is 0.87 of the deuteron's at q = 1.1 and 0.43 at q = 1.3, if spin crosses with colour.
- **Which pair is favoured is the open choice of §5.17 again:** the deuteron exactly when spin crosses with colour. The owner left it open, so both cases are carried.
- *Assumed between two nucleons:* the weights (-1/q)^(crossings). The claim of §5.44 gives them for a crossing with two eigenvalues, and X has more than two when q ≠ 1.
- *Not included:* the places of the quarks. Two touching nucleons sit on different corners, and then a swap also moves quarks. How much of the gain survives there is not known.
- *Not derived:* the step from a weight to an energy, and therefore the size of the pull.

### 5.46 Strand orders for nucleons on neighbouring corners

By hand, with the numbers of `strand_orders_q.py`. One nucleon per corner, so touching nucleons sit on different corners x and y. *Assumed:* places are swapped plainly, without a power of q.

- **If every quark stays on its own nucleon's corner, the strand-order sum gives no pull.** Swapping one or two quarks puts a quark of one nucleon on the other's corner. That state is orthogonal to the first one, so its term is 0. Only the term with no swap is left, and the value is 1 for every pair.
- **If a quark is spread over neighbouring corners** with overlap s between a quark at x and one at y, a term with k swapped quarks carries s^(2k). For k = 1 and small s the gain is s² times:

| q | Favoured pair | Other pair | Ratio |
|---|---|---|---|
| 1 | 0.111 | 0.111 | 1 |
| 1.1 | 0.157 | 0.049 | 0.31 |
| 1.3 | 0.262 | 0.005 | 0.02 |

- The favoured pair is the deuteron when spin crosses with colour, and two neutrons when isospin does. The ratio at q = 1.1 and 1.3 agrees with the one-quark contact of the alpha and beta thread (0.3117 and 0.0178).
- **So the separation is much stronger on neighbouring corners than at one place** (0.31 against 0.87 at q = 1.1). There is no pull without a spread of the quarks.
- **This order of the pairs is not the same for the mirror image** (added after `strand_orders_q.py` was run at 1/q). With q replaced by 1/q and spin crossing with colour, the one-quark swap gives 0.072 for the deuteron and 0.230 for two neutrons, so the favoured pair flips. The one-place ratios of §5.45 are the same at q and 1/q. Antiparticles are read at 1/q (N32), so taken alone the one-quark swap would bind antinuclei differently from nuclei. It is therefore not a sound rule until the two directions are combined.
- **Missing:** the overlap s. It is the same unknown as the strand step t and the cost D_c of §5.15. The step from weight to energy is missing too.
- **The one motion rule available makes this source too weak.** To first order s is a small multiple of t/D_c. The N64 motion relation with M = 3m gives K = t/3 (§5.22), and K = 6t³/D_c² (§5.15) then gives t/D_c = 1/√18 = 0.24. This is not a rare step, so the formulas are at their limit. The energy pull is then D_c/(27t) = 0.16 K at q = 1, about 50 times below the 7.80 K a deuteron needs. So either strands do not move by that rule or the binding pull is not the swapping of quarks.
- *Comparison with §5.17:* there the pull came from the energy of strand steps and had the ratio 0.325/0.436 = 0.75 at q = 1.1. The two mechanisms are different and should not be added without a derivation.

### 5.47 Does spin or isospin cross with colour? Routes tried

*Asked by the owner to be derived (16:29 UTC). The deuteron, or any other measured fact, is not used.*

**What cannot decide.** Spin and isospin are both two-state labels with the same crossing. Exchanging the two names turns one case into the other. So **no condition that treats spin and isospin alike can decide.** This covers:

| Test | Result |
|---|---|
| Does the nucleon exist, with -1/q per neighbouring crossing? | Both cases, at every q tried (§5.45) |
| Braid relation | Both cases |
| Eigenvalues of the quark crossing | The same list in both cases: {q, -1/q} times {1, -q², -1/q²}. Two eigenvalues only is impossible in either case for q² ≠ 1 |
| Twist of a quark | The spin and isospin twists cancel in both cases, and the colour twist is left |

A decision needs a rule that ties one of the two labels to colour.

**The five strands do tie isospin to colour.** In `neutral-lepton-fixes-charges`, `hecke-sign-channel-is-fermi` and `even-strand-generation` a strand carries one of five labels, three for colour and two for isospin, and one crossing acts on all five. A left-handed quark is a wedge of one colour strand and one isospin strand, in the -1/q channel.

> **Computed (`five_strand_quark.py`, q = 1.05, 1.1, 1.3).** The crossing of two such quarks, a cable of two strands over two, restricted to quark × quark, equals (colour crossing) × (isospin crossing) in the **same** direction, with factor 1 and no remainder. With isospin reversed it does not fit (misfit 0.16 at q = 1.1). The order of the labels does not matter.

The reason is that one crossing on five labels restricts to the standard crossing on the colour labels and on the isospin labels.

**With Fermi's rule of §5.17, spin must then cross against colour.** So this route gives: **isospin crosses with colour, spin against it.** By §5.45 the strand-order sum then favours **two neutrons**, 1.123 against 1.107 at q = 1.1.

**What this rests on:**

- The five labels are an input of the paper, partly derived there (three colour and two isospin labels on five strands).
- The isospin of the five strands is the weak one and acts on left-handed quarks. The right-handed quarks are wedges of colour labels only. That nuclear isospin is the same label is an assumption here.
- **One crossing on all five labels contains a term in which a colour strand and an isospin strand trade labels.** This term is what ties the two directions together: without it nothing compares colour pairs with isospin pairs, and the same direction is an assumption. `hecke-sign-channel-is-fermi` states its crossing for any number of labels and applies it to the five, so the term is present there. The mixing-angle thread finds that no gauge field of the paper supplies it, and the owner has not decided whether to add it. In the result above, the part of the cable crossing that leaves quark × quark is dropped.
- Fermi's rule is used in its weaker form (one common number, not exactly -1).

**The mixing angle points the same way.** The thread on the W and Z mixing angle gets sin²θ = 3/8 for every q from one premise: swapping two colour strands and swapping two isospin strands give the same factor (`weak-angle-2026-12-27/area-premise.md`). Its exponents of q for a double crossing, with r the ratio of the squared couplings, are 1 + r and r - 3 for a symmetric and an antisymmetric isospin pair, and 4/3 + 4r/9 and 4r/9 - 8/3 for a colour pair. Checked by hand:

- *Same direction:* both kinds of pair give 5r = 3, so r = 3/5 and sin²θ = 3/8.
- *Isospin reversed:* its two exponents become ρ - 1 and ρ + 3, and colour has 4/3 + 4ρ/9 and 4ρ/9 - 8/3, where ρ is r or -r. The symmetric pairs ask for ρ = 21/5 and the antisymmetric ones for ρ = -51/5. No r satisfies both. With the antisymmetric pairs alone r = 51/5 is a solution, and sin²θ = 51/56 (pointed out by the mixing-angle thread).

So the premise for 3/8 needs isospin to cross with colour **if both kinds of pair must match.** Its set-up already assumes the same direction, by using the same q for both. It concerns single strands, but the cable result above carries the direction over to whole quarks. The 3/8 premise and "spin crosses with colour" therefore clash if (a) nuclear isospin is the isospin of the five strands and (b) Fermi's rule of §5.17 holds. Giving up (a) or (b) removes the clash.

**The frame and spin.** `spin-not-from-so3-frame` shows that spin one half does not come from the colour sheets, and `eightfold-open-problems` lists the spin factor as not derived. `nucleon-q-tensor-element` gives spin and isospin the same coproduct as separate factors and says nothing about their crossings with colour. No block was found that ties the direction of the spin crossing to colour. *The search covered the blocks on spin, frame, twist and the five strands; it was not a full reading of the paper.*

**Is nuclear isospin the isospin of the five strands? In the paper as written, yes.**

- `neutron-proton-mass-splitting` defines the flavour of a quark as its weight on the fibre V of the *weak* doublet, and the proton and the neutron as weight spaces of V⊗V⊗V.
- `neutral-lepton-fixes-charges` takes the same fibre V as the two isospin labels among the five.
- `two-hypercharges-note` limits this: the two isospins agree for left-handed up and down quarks, while a right-handed quark has weak isospin 0. So the identification is a definition that the paper uses for the nucleon, and not a theorem about both hands.

**A second route agrees on spin.** `computations/probes/independent_spin/RESULT.md` finds a two-state label on each strand beside isospin, the other leg of the frame coaction. It shows that the label must cross with the inverse of isospin's crossing. This supports Fermi's rule of §5.17 from another side. That the label is ordinary spin is not adopted (owner, 2026-12-27).

**Does a block of the paper define one crossing on all five labels, trade term included? No.**

- `hecke-sign-channel-is-fermi` states the standard crossing for any number of labels and applies its sign channel to the pairs of the five. It is a statement about states of two strands, and it says itself that the choice of channel is an input. It does not set up the five-label crossing as the crossing of matter.
- The named choice N34 goes the other way. Its joint volume form removes all twelve modes that turn a colour strand into an isospin strand.
- N34 also names the open question directly: with one common scale for V and W, one bit s = ±1 is left, the direction of the weak crossing relative to colour. `LagrangianBraidingUniqueness` (Lean, `chirality_bit_dichotomy`) shows that the equations are consistent for both signs. N34 ties s = +1, the same direction, to sin²θ = 3/8 (its a = 3/4), and it is a reading and not a derivation.

**Status.** That isospin crosses with colour is **not derived**. It is an assumption, the same one that the mixing angle already makes (s = +1 in N34). The five-label computation above shows what would derive it, a crossing that lets colour and isospin strands trade labels, and the paper excludes that trade. No route found picks spin. The ruling to leave the choice open stands until the owner changes it, and both cases are carried.

**Consequence.** If isospin crosses with colour, neither the strand-order sum nor the exchange of quarks in §5.17 can be what binds the deuteron and not two neutrons, since both favour two neutrons. The ruled bond e = q - σ is not affected: it acts on isospin alone, and its preference for isospin 0 does not use this choice.

### 5.48 Nuclear isospin as its own label

*Owner, 16:36 UTC: nuclear isospin and the weak isospin on the five strands "should be different in model".* This replaces the identification used in §5.47.

**Definition (approved on a card at 16:46 UTC, "Yes, open a draft PR"; named choice N71 in draft pull request #20898).** F is a second copy of the two-state module, distinct from the weak doublet V. A quark strand carries colour and F. Up and down are the weights I₃ = ±1/2 of F for quarks of both handednesses, with charge Q = I₃ + B/2. On a left-handed quark a map from V to F keeps the weight; a right-handed quark has no weak isospin and keeps I₃. The map is not assumed to respect crossings.

- **The direction of F against colour is open again,** and sin²θ = 3/8 says nothing about it. The definition does not fix it: a right-handed quark puts no condition on it, and parity reverses colour and F together. By hand: the map from V to F respects the crossing exactly when both cross in the same direction, since the crossing and its inverse have different eigenvalues for q² ≠ 1.
- **Both directions are carried.** The strand-order sum of §5.45 stays possible as a source of the pull if spin crosses with colour.
- **One caution.** `labelled-mass-trace` reads the same braid word in colour and in the isospin label, in the same direction. Today's hadron masses therefore use "isospin with colour". The proton word is conjugate to its mirror image and does not notice. Other words may, and that has not been computed.

### 5.49 A second pull on two neutrons has little room

*Found by the thread that puts the lattice on Bring's surface; the bound was rechecked here by hand.* §5.40 asked for a pull that neutrons also feel, too weak to bind two of them. Let two neutrons with opposite spin be pulled with strength r·v, and the deuteron with v. Each nucleon keeps the hopping energy 12 K when its neighbours are occupied, as in all runs here.

- **Upper bound.** Fill the lattice with neutrons, spins up and down in alternate layers. Each has 8 neighbours of opposite spin, so 4 such pairs per neutron, and each pair has spin 0 with weight 1/2. The energy per neutron is at most 12 K - 2 r v.
- **So neutron matter binds once v/K > 6/r.** A deuteron needs v/K > 7.80. A bound deuteron with unbound neutron matter therefore needs r < 0.77.
- **At r = 0.736** (the strength in today's code, not derived) the window is at most 7.80 < v/K < 8.15. Four nucleons are bound inside it in that thread's boxes: at v/K = 8, -3.55 K against -1.29 K for two pairs, on 216 sites, not extrapolated. A fifth nucleon shows no sign of binding at v/K = 9.
- **For the ruled bond alone** (r = 0) neutrons never bind, and four nucleons bind from about 11 (§5.40).

That neutron matter is unbound is a measured fact, used here as a comparison only. It does not choose r.

**Triangles and tetrahedra beside the ruled bond.** With isospin alone, a symmetric triangle term unchanged by time reversal is the pair bond counted again. At the ratios in today's code such terms bind four nucleons about 45 times as strongly as a deuteron at v/K = 12, and bind a fifth. So those ratios do not work either.

## 6. The spread of the logarithm (superseded at 12:20 UTC)

Adopted by the owner on 2026-12-27, 12:13 UTC, for this derivation only, and superseded at 12:20 UTC by §5. Kept here because its results are used in §7.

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

## 7. Light nuclei, with the rules used before the q-ILP

Adopted: each connected cluster of touching nucleons is one word with one spinor strand; its isospin energy is E(2T); plus u for each touching pair. A nucleons of isospin T, at rest, release A·E(1) - E(2T) + u·(touching pairs).

1. **Two, three and four nucleons release 2, 2 and 4 times E(1) at u = 0,** for any rule E with E(0) = 0. The third nucleon adds nothing.
2. **E₄ = 2E₃ for every u at rest** (Lean, `OneWordRatios.lean`, for the operator's form of E). Only motion can change this.
3. **The word energy does not supply an attraction near q = 1 (by hand).** Suppose that deleting the other nucleons' strands gives back each nucleon's word. Then its l and μ are among those of the joined word, and squares only add. So at leading order joining costs energy or changes nothing; it never releases any. If the nucleons may rearrange but the total Σμ is conserved, the same holds, because the μ are whole numbers and Σμ² ≥ Σμ. Whether rearrangement conserves that total is open.
4. **Two neutrons.** At rest, isospin 1 costs E(2) - 2E(1), and joining can release at most the word energies of both. With the spread rule the cost is larger at q = 1.05, 1.1, 1.15 and 1.2, so the pair is not bound there whatever the joined word is. At q = 1.25 and 1.3 the bound does not decide. (Computed; u = 0.)
5. **A strand linked round whole nucleons cannot supply u either.** Its weight is 1 on isospin 0, for any colour, but the deuteron and the alpha have 1 and 6 touching pairs.
6. **With motion** (computed at given K and u, which are not derived, with the operator's isospin energy near q = 1): the third nucleon is held weakly or not at all at u = 0, and firmly at K = 0.3, u = 2. The lowest three-nucleon level has spin 1/2, given ordinary spin at q = 1.
7. **The isospin energy and the cell weights of the binding model exclude each other for nucleons at rest:** matching them needs ρ = -2, and ρ² = [2][3]/[4] is positive with ρ > 0 in the model.

## 8. The pressure as the source of the pull

The paper forces a shunt q + 1/q - 2 on the graph of colour levels (`prop:aether-shunt-forced`). If the same shunt holds in space, which is an assumption:

- at real q > 1 the pressure of a source falls by 1/q per edge, so a pull with a range follows, and the energy per nucleon stays finite in a large nucleus;
- on the unit circle the shunt is negative, the field is a wave that starts as 1/r, and the energy per nucleon keeps growing with size until the nucleus reaches about k/2 edges, for q = exp(iπ/k).

So real q is the better setting for the pull too. Equal sources attract in the Gaussian form, which the paper states as a hypothesis. **The unit of length comes first.** κ is an energy, and the crossing clock gives a tick τ, with one edge crossed by light in one tick. Among the adopted statements, those with κ do not contain τ and those with τ do not contain κ. So the number κτ is free: any value satisfies all of them (by hand). It fixes how many edges apart two nucleons must be to be held.

- A pair of isospin 0, held only when touching at m edges, needs 2E(1) > 7.80 K, with K = 1/(4Mℓ²). Near q = 1, E(1) and M are both of order κz², so m stays finite as q → 1 only if κτ grows like 1/z².
- *One statement that does this, not adopted:* the turn of the nucleon word per tick is its word energy. Its turn W, over 6 ticks, satisfies 2 sin(W/2) = h²√[3] with h = q - 1/q (Lean, `NucleonClock.lean`), and its word energy is κW²/[2]². Then κτ = [2]²/(6W), and the needed distance is m = 6.8 edges as q → 1, 6.6 at q = 1.1 and 5.2 at q = 1.4, with u = 0 (computed). The pressure reaches 1/log q edges, 10.5 at q = 1.1, so it reaches a neighbour. With touching nucleons two edges apart the pair is not held at these q. On 2026-12-27, 11:24 UTC, the owner chose to keep looking rather than take the turn as the rest energy.

**The strength does not follow from the rest energy:** in that form a source's own energy and the energy of a pair have the same sign, so sources that attract have negative own energy.

## 9. Open statements, in order of effect

1. **What makes nucleons attract in the q-ILP.** §5.3 excludes crossings and action. The direction is a pull weighted by quantum pressure on the nucleon graph (§5.6), with motion on the same graph (§5.7). The strength of each is open. The graph lies on Bring's surface; how is to be settled (§5.8).
2. **The constant ε/κ,** the energy of one crossing against the action.
3. **Isospin in the q-ILP,** in a form that does not bind neutrons.
4. **Places and distance in the q-ILP,** for range, motion and Coulomb.
5. **The length of an edge,** κτ (§8).
6. **Why the full twist of a whole nucleus should be 1,** and exclusion over several places.
7. **Which state of an isospin level carries the charge,** from five nucleons on, for q² ≠ 1.

## 10. Literature and corpus

- V. Jones, *Index for subfactors* (1983): the trace is positive for every number of strands at q = exp(iπ/k). Cited from memory.
- S. Majid, arXiv:math/9810038, Prop. 2.4: the braided adjoint coaction. In the bibliography.
- I. Heckenberger and K. Schmüdgen (1998): classification of the calculi. Cited from memory.
- M. Kotani and T. Sunada; J. Baez, *Topological Crystals*, arXiv:1607.07748: a crystal from a finite graph. From a search, not read in full.
- J. Milnor: triple linking numbers. From memory.
- One web search (2026-12-27) for the spread of the logarithm of a braid in the Markov trace found no direct source. That is not a proof of novelty.
- Corpus: `2026-11-28-charge-sector-log-energy.md` has the logarithm; `2026-12-10-second-cumulant-double-row.md` treats a different second cumulant, of a transfer matrix the corpus does not define. No earlier use of the spread as a rest energy was found by a text search; a full corpus check was not made.
