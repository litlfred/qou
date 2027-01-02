# Implicit rules: one list of what is assumed

2026-12-27. litlfred, 04:04Z: *"Make sure we keep track of all implicit rules in the appropriate tracking tables"*, *"And add to the work items too"*, *"Derive"*.

This note is an index. The tables of record stay where they are:

- [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md): counted choices (N rows) and premises that paper blocks carry (F rows). Rows F31 to F37 are new.
- [`2026-12-04-mass-tower-unknowns-ledger.md`](2026-12-04-mass-tower-unknowns-ledger.md): the unknowns of the mass tower (U rows). They are not repeated here.
- [`owner-rulings.md`](../coordination/owner-rulings.md): litlfred's choices.
- Beans: one per rule below, under the epic qou-imr0 unless another epic already owned it.

A rule used only in a derivation thread, and not by a paper block, has no F row. It appears here and on its bean.

| Status | Meaning | Rules |
|---|---|---|
| Derived | follows from other rows or rulings; the row says which | 2 |
| Ruled | litlfred chose it; it is an assumption, not a result | 18 |
| Named choice | counted in the N table | 2 |
| Fit | solved from or matched to measured data; never a hypothesis of a formal proof without that name | 2 |
| Reading | an interpretation; nothing is proved from it | 4 |
| Open | used without a derivation and without a ruling | 33 |
| Total | | 61 |

## Mass laws

| # | Rule | Where it sits | Status | What is known | Bean | Thread |
|---|---|---|---|---|---|---|
| 1 | Offset 12 and factor 2 in the proton relation | F31; `conj:proton-borromean-assembly`, and through q₀ every row that uses q₀ | Fit | 14 routes, all negative or a second fit (list below). 12 = 2·F_Bor(1) is a reading. | qou-694w | proton |
| 2 | Power q⁻³ in F_Bor: the sign Schur element | F32; `rem:f-bor-borromean-observable-normaliser` | Open | Symmetrising trace (2026-12-19), Kazhdan–Lusztig coordinate: neither selects it. Symmetry under q ↔ 1/q would select q⁰. | qou-694w, qou-zau7 | proton |
| 3 | Which word is which particle | N26, N5 | Named choice | Counted in the register already. | qou-nt00 | N table |
| 4 | Which closure or manifold gives a word its volume | F33; `conj:muon-lepton-relation` | Open | Bloch-class rules on a particle's own word, pair rule, sector norms, quadratic-extension readouts: none fits the muon and the proton together. | qou-6gf9 | proton |
| 5 | Mass is read off as the mass identity's trace, and this is inertia | F34; `conj:braid-boost-inertial-equivalence` | Open | Reeb-clock coefficient fails; the boost group follows from the cone but leaves m free. | qou-2k68 | proton |
| 6 | Which partition function a braid has | not in a paper block | Open | The knot partition function of L12n2208 has constant (143/648)√−3 plus a rational, so it is not 12. The Ocneanu trace carries no operator and no pole. | qou-694w | proton |
| 7 | Weight and rest-momentum terms of the action mass | not in a paper block | Open | Existing momentum work, Gukov's potential and Bohr–Sommerfeld fix neither; the last gives π², not a volume. | qou-imr2 | proton |
| 8 | The value of q₀ | F35; Cal_q | Fit | Solved from m_p/m_e. Positivity of the trace does not fix it (PR #20538). No equation internal to the model is known. | qou-imr3 | exposition lane |
| 9 | q₀ is real and larger than 1 | F35 | Open | Complex q₀ with a modulus readout is a fit and does worse on α; |q| = 1 misses the proton by 33 %. PR #20538 proves that q is real exactly when a strictly positive Markov trace exists (`prop:positive-trace-real-parameter`). This positivity is a further condition: the postulates hold for every nonzero complex q. It leaves open the sign of q and the choice between q and 1/q, so q₀ > 1 stays an assumption. | qou-imr3 | exposition lane |

## Nucleons and forces

| # | Rule | Where it sits | Status | What is known | Bean | Thread |
|---|---|---|---|---|---|---|
| 10 | Links are strands | first-principles derivation only | Ruled | Adopted 2026-12-27 02:25Z for that derivation; the paper is unchanged. | qou-imr6 | first principles |
| 11 | Two nucleons share one space | first-principles derivation only | Derived | Follows, by hand, from "links are strands" and "a strand keeps its current at a crossing". Not in Lean. | qou-imr6 | first principles |
| 12 | Each nucleon has its own aether factor | two-nucleon counts | Open | One factor would force label = isospin. Excluded only if distant nucleons can be prepared independently. | qou-imr6 | Pauli ladder |
| 13 | Two nucleons in one level change sign when exchanged | two-nucleon counts | Open | Follows from the strands at q = 1. For other q the strand exchange gives −q² and −q⁻². | qou-imr6 | Pauli ladder |
| 14 | Length over which a bond acts | N47 | Named choice | Counted in the register already. | qou-djv9 | N table |
| 15 | Exponential fall-off of a bond with distance | F37; `CrossingStrandBondRangeHypothesis`; `conj:folded-yukawa-shell-term` | Open | Kept as a named Lean hypothesis (ruling of 2026-12-04); results using it are Conditional. In the first-principles derivation the range now comes from the pressure field instead (that thread's reading of litlfred's words of 2026-12-27 04:41Z); F37 is unchanged. Unequal weights conflict with word independence for every q ≠ 1, because the squares of the crossings already force the energy to be central (first-principles thread, Lean compiled there, not on main). | qou-imr5 | none |
| 16 | The bond is its own energy, with strength c > 0 | first-principles derivation only | Ruled | Adopted 2026-12-27 02:53Z. The value of c is free. The ratios between nuclei hold at q = 1, and for every q if the energy is averaged over words (by hand, first-principles thread; the averaging is not adopted). One spinor strand per nucleon gives zero force; the crossing clock gives neither the sign nor the size. Its isospin part was replaced on 2026-12-27 05:28Z by row 47, in that derivation. | qou-imr5 | first principles |
| 17 | Isospin 0 lies lowest | first-principles derivation only | Derived | Given c > 0. The main term rises with the isospin label for every real q > 0, q ≠ 1 (`value_step`), but that helps only if one spinor strand circles both nucleons; with one each it has no pair term. That isospin 0 comes with label 1 needs the exchange sign above. | qou-imr5 | this note |
| 18 | The pair term of strands 1 and 3 is the positive lift σ₁σ₂σ₁ (this replaces the choice of a side past strand 2) | splitting the interaction into two- and three-strand terms, issue #20421 | Open | The total needs no side, and is proved unique up to scale. A bond carried past strand 2 by conjugation needs both sides equally and a different weight, or an average over words, which gives every pair the same central term (by hand, first-principles thread; the averaging is not adopted). See "The side of a loop" below. Not needed for nuclei in the first-principles derivation, where the isospin energy belongs to the whole word (row 47). | qou-imr1 | this note, n-body |
| 19 | Time is counted by crossings (crossing clock) | first-principles derivation only | Ruled | Adopted 2026-12-26 23:22Z for that derivation. | qou-imr7 | first principles |
| 20 | The energy of n bodies is the logarithm of the trace | mass tower, N18 | Ruled | Adopted 2026-12-26 21:40Z. No postulate forces the logarithm. | qou-nyo9 | n-body |
| 21 | The fifth N64 coordinate is time, and a whole nucleon moves in it | first-principles derivation only | Ruled | Adopted 2026-12-27 03:02Z. N64 as written calls no coordinate time. | qou-imr7 | first principles |
| 22 | The photon field exists as a field on the lattice | first-principles derivation only | Ruled | Adopted 2026-12-26 21:38Z. In that derivation the crossing clock has since taken its place; other threads still use the field. | qou-imr8 | first principles |
| 23 | The photon field couples linearly | first-principles derivation only | Open | No postulate gives the coupling. | qou-imr8 | Coulomb and α |
| 24 | Nucleon sites sit on the field's lattice with d = 2a | first-principles derivation only | Reading | Doubted in the derivation itself. The strength number there assumes it. | qou-imr8 | first principles |
| 25 | A strand keeps its current when it crosses another | first-principles derivation only | Open | "Two nucleons share one space" rests on it. | qou-imr6 | first principles |
| 26 | Each nucleon has its own spinor strand | first-principles derivation only | Open | Argued by hand from separate places; not ruled. Inside a bound nucleus row 47 replaces it. | qou-imr6 | first principles |
| 27 | All nine strand pairs of two nucleons are at the distance of the nucleons, and the bond is counted strand by strand | first-principles derivation only | Reading | A reading of the ruling of 2026-12-04 on the bond range. | qou-imr5 | first principles |
| 28 | The bond has the same strength inside a nucleon | first-principles derivation only | Open | Needed only if the energy is averaged over words. | qou-imr5 | first principles |
| 29 | The shunt forced on the fusion graph (1/q per step) also holds in space | first-principles derivation only | Open | `prop:aether-shunt-forced` proves it on the fusion graph only. The strength number assumes it in space. | qou-imr5 | first principles |
| 30 | Each nucleon is one plain source of the pressure field | first-principles derivation only | Open | With isospin, the number is the same if a strand does not act on itself and doubles if it does. | qou-imr5 | first principles |
| 31 | A nucleon's own energy is its pressure energy | first-principles derivation only | Open | Not derived. | qou-imr5 | first principles |
| 32 | The pressure energy has the Gaussian form | first-principles derivation only | Open | The paper states it as a hypothesis. It gives attraction for the plain part only; the isospin part takes its sign from the ruled bond. | qou-imr5 | first principles |
| 33 | Which generator, and so which range, the isospin field has | first-principles derivation only | Open | Not derived. | qou-imr5 | first principles |
| 47 | A bound nucleus is one braid word, and each non-split piece has one spinor strand of its own | first-principles derivation only | Ruled | Adopted 2026-12-27 05:28Z. That particles are non-split classes is the ruling of 2026-12-13 on N26. For every q > 0, q ≠ 1, a pair of isospin 0 lies below two free nucleons and one of isospin 1 above them (Lean, that thread, not merged). | qou-imr0 | first principles |
| 48 | The grouping of the strands of a nucleus into nucleons is given | first-principles derivation only | Open | Needed to give each nucleon a place inside one word. | qou-imr0 | first principles |
| 49 | The plain part of the pressure attracts touching nucleons with a strength u, also between separate words | first-principles derivation only | Open | u is not derived. For nucleons at rest any u > 0 binds two neutrons as two words, so an energy of motion is needed. | qou-imr0 | first principles |
| 50 | Nucleons that touch are one braid word: each connected cluster of touching nucleons has one spinor strand | first-principles derivation only | Ruled | Adopted 2026-12-27 10:41Z. It gives the isospin energy a range with no new number; the energy jumps when nucleons separate. | qou-imr0 | first principles |
| 51 | For nucleons in one place, the full twist of the whole nucleus is 1: turning the nucleus once does the same as turning each nucleon once | first-principles derivation only | Open | Always true at q = 1. If the second label twists like isospin and q has infinite order, it gives the allowed isospin and label pairs for up to four nucleons and none beyond (Lean, that thread, not merged). Weaker than the exchange sign of row 13. Not known: why it holds, why the second label braids, and that it is spin. | qou-imr6 | first principles |
| 52 | A nucleon that hops leaves the isospin state of its word unchanged: the word does not rearrange | first-principles derivation only | Open | Assumed in the three-nucleon runs of that thread. If the word rearranges, the hop carries an overlap factor, which for q other than 1 acts on the isospin states. Not known: how a hop acts on the word. | qou-imr0 | first principles |
| 53 | The isospin energy is the rest-energy rule applied to the spinor strand linked once round the nucleus | first-principles derivation only | Ruled | Adopted 2026-12-27 11:46Z. Kept with the energy of row 56, which gives its size with no free number. | qou-imr0 | first principles |
| 54 | Rest energy = −κ · log(trace); the trace is a weight that multiplies | first-principles derivation; planned for `def:q-energy`, wording held | Ruled | **Replaced in the derivation by row 56, 2026-12-27 12:13Z.** Adopted 2026-12-27 11:29Z. The logarithm is forced by additivity and continuity; that the rest energy is read from this trace is the premise. | qou-imr0 | first principles |
| 55 | q lies on the unit circle | first-principles derivation only | Ruled | **Withdrawn 2026-12-27 11:59Z: "we cant limit q to unit circle".** Had been adopted at 11:40Z, to be tried. The paper has q real and above 1. A positive trace for every number of strands then asks for q = exp(iπ/k) (Jones 1983, cited). | qou-imr0 | first principles |
| 56 | The energy of a word is the spread of its logarithm: (κ/2) times the trace-weighted mean squared distance of log(eigenvalue) from its mean | first-principles derivation only | Ruled | **Superseded by row 57, 2026-12-27 12:20Z.** Adopted 2026-12-27 12:13Z. Positive, additive, equal for mirror images at every real q above 1. Not shown to be the only such rule. | qou-imr0 | first principles |
| 57 | The energy of a state is what the q-ILP minimises: crossings first, then the full-trace action, on a fixed number of strands with inactive pairs | first-principles derivation only | Ruled | Adopted 2026-12-27 12:20Z. As it stands it gives no attraction between nucleons, and one number from its two levels needs a new constant. | qou-imr0 | first principles |
| 58 | The attraction between nucleons is weighted by the topology of the nucleon graph, through quantum pressure, and is not limited to touching nucleons | first-principles derivation only | Ruled | Owner message 2026-12-27 12:30Z. The weight used, (L + m²)⁻¹ with the forced shunt m² = q + 1/q - 2, is our reading of it. Its strength is open. | qou-imr0 | first principles |
| 59 | Every nucleon graph lies on Bring's surface, or on an appropriate quadratic extension | first-principles derivation only | Ruled | Owner messages 2026-12-27 12:34Z and 12:36Z. The paper's own nucleon lattice is face-centred in three dimensions (N47); a large ball of it can't be drawn on the surface with all its contacts. | qou-imr0 | first principles |

## Fine-structure constant

| # | Rule | Where it sits | Status | What is known | Bean | Thread |
|---|---|---|---|---|---|---|
| 34 | The carriers are the torus knots of genus 4 | F36; `prop:force-carrier-bring-uniqueness` | Open | The classification is proved; that carriers must saturate the genus is not. | qou-imr4 | Coulomb and α |
| 35 | The dimension a carrier contributes is its crossing number (9 and 10), and the factors multiply | F36; `prop:em-coupling-projection` | Open | One strand per cycle gives 8 strands to both knots and 1/[9]² (PR #20436). The Haar integral on the knots' own strands gives [3][4]. | qou-imr4 | Coulomb and α |
| 36 | Zero mode 2/(3π), Habiro factor and prefactor q in 1/α | `conj:em-coupling-bring-zero-mode`, `conj:alpha-em-two-loop-bloch-schwinger`, F7 | Open | The blocks say themselves that these are chosen. | qou-rfj2 | 1/α two-loop |
| 37 | Size of the Coulomb coefficient | ruling of 2026-11-22 | Ruled | Taken as given; no route derives it. | qou-okca | Coulomb and α |

## Geometry

| # | Rule | Where it sits | Status | What is known | Bean | Thread |
|---|---|---|---|---|---|---|
| 38 | Which Bring coordinate is singled out | N64's split, basepoint (1,1,1,1,−4), generation rays, proton match | Ruled | One coordinate for all four, 2026-12-27 04:22Z (PR #20440). S₅-invariant data cannot pick one. | qou-geoj | Bring epic |
| 39 | Which ruling of the quadric is the degree-3 map | Bring pages | Open | Odd permutations swap the two. | qou-geon | Bring epic |
| 40 | Which icosahedral axis and orientation carries the arctan chart and the surviving ℤ₅ | Bring pages | Open | Not derived. | qou-geon | Bring epic |
| 41 | Chirality unit on the cone, and simplex or dual-simplex basepoint | audit 2026-12-04-bring-su2-weyl-deformation-duality | Open | S₅ does not fix this bit (Addenda 3 and 4). | qou-geon | Bring epic |
| 42 | Full S₅ instead of A₅, and least genus, in the χ = −6 chain | Bring pages | Open | Not derived. | qou-geon | Bring epic |
| 43 | Which real place of ℚ(√5) is the sphere and which the surface | Bring pages | Open | √5 ↦ −√5 swaps them. | qou-geon | Bring epic |
| 44 | SU(2)/U(1) is the sphere of directions in space | reading, not in the paper | Reading | No derivation. | qou-geok | Bring epic |
| 45 | Which Podleś sphere belongs to Bring's surface | `PodlesStrongGrading`; probe `bring_podles_parameter` | Open | The Lean uses the standard sphere; the probe finds the equatorial one. | qou-geoe | Bring epic |
| 46 | The full twist is the Reeb holonomy | Reeb pages | Reading | A modelling statement. | qou-geom | Bring epic |
| 60 | On Bring's surface, q acts only in the time step, and the aether shares one space with the classical surface | not in a paper block | Ruled | Adopted 2026-12-27 05:32Z. A choice of setting: the construction works for any two graded algebras and does not tie ħ to q. That one strand has weight 1/2 on Bring's cone (the canonical bundle has weight 1) needs a further condition, not ruled. | qou-geot | ħ and q |
| 61 | The size of the pentagon tiling | not in a paper block | Open | litlfred, 05:24Z: *"Tiling is not happening at plank scale but subplank.... Time steps of wick rotations"*; 05:31Z: *"Use h_q^2 for tiling length of wick?"* Nothing found in the paper fixes it. With edge = ħ_q² an edge is ħ_q of a step; with tile area = ħ_q² it is about 0.85 of a step of size ħ_q. 05:34Z: *"See what we can lean prove/derrive....maybe formalize as conjecure?"* As stated it is a choice of unit, because the scale is free. The round metric gives (π/8)(ħ_q/ln q)² instead, which agrees at one q only. Not fitted. | qou-geot | ħ and q |

## Routes to the 12 that failed (2026-12-27)

From the proton thread; probes are in PR #20399.

1. Action mass: its constant depends on the rest momentum and the state, which no postulate fixes.
2. Rest momentum from existing momentum work, Gukov's potential or Bohr–Sommerfeld: none fixes it.
3. Reeb and sector charges: rational coefficients cannot carry a volume.
4. Coloured sums at real q: the limit is the inverse Alexander polynomial.
5. Bloch-class rules on a particle's own word: none fits the muon.
6. Complex q₀ with a modulus readout: a fit, and its α test came out against it.
7. |q| = 1: the proton misses by 33 %.
8. Sector norms and Fisher information: the tau to muon ratio stays between 0.81 and 1.40.
9. Pair rule, proton plus antiproton: fails the muon.
10. Norm and trace of a quadratic extension: the proton misses by 37 to 39 %.
11. The sign Schur element for q⁻³: a second selected ingredient.
12. Closed-braid state: the Ocneanu trace is the only one that qualifies, and it has no operator and no pole.
13. Knot partition function: the constant is not real and not an integer.
14. Bring, its cover and the pre-archimedean structure: no volume, since ℚ(√5) has no complex place.

## The side of a loop: the total needs none, the split needs a definition

Take three strands, the Temperley–Lieb generators a and b on the pairs 12 and 23, loop value d = q + q⁻¹, and h = q − q⁻¹. The term of the pair 13 has to pass strand 2 on one side or the other, and the two versions differ (issue #20421, PR #20422).

**Given.** Ruling of 2026-12-13, 19:14Z: no physical quantity may depend on which word represents a particle. Particles are conjugacy classes of braids. The closed value tr(βS) of an interaction S is the same on a whole conjugacy class for every β as soon as S commutes with all braids. When the trace pairing is non-degenerate this is also necessary.

**Proved in Lean**, over any commutative ring in which the statement makes sense ([`PairSumWordIndependent.lean`](../../folio/quantum-observable-universe/lean/QOU/QuantumGroup/PairSumWordIndependent.lean)):

- `commutes_iff`: a sum of pair terms x(a + b) − u·ab − v·ba commutes with both generators exactly when u = v and x = d·u. The hypothesis is that a, ab and ba are linearly independent, which holds in the Temperley–Lieb algebra on three strands.
- So a term on one side alone is excluded, and only one interaction is left up to scale: K = d(a + b) − (ab + ba).
- `pairSum_lift`, `pairSum_lift_inv`: K is, up to a constant and a unit, the sum over all three pairs of σ₁, σ₂ and σ₁σ₂σ₁. The inverse crossings give the same K. The word σ₁σ₂σ₁ = σ₂σ₁σ₂ is the same on either side, so no side enters.
- `side_weight`, `no_side_with_equal_weights`: if instead the bond itself is carried to strands 1 and 3 by conjugation, on either side or as a mixture, both sides need equal weight and the pair 13 a weight t with t(d² − 2) = 2 (over a domain with 2 ≠ 0, t ≠ 0 and h ≠ 0). With t = 1 this forces h² = 0, so equal weights for all three pairs then fail.
- `K_sq`: K² = (d² − 1)K, so K has the values 0 and d² − 1.
- `value_step`: the value of the main term rises with the isospin label, by q^−(m+1)·(q − 1)·(q^(2m+1) − 1).

**All n, by hand.** The sum over all pairs i < j of the positive lift of the transposition (ij) is the sum of the Jucys–Murphy elements, which is central. The main term of the frame coaction on n strands is

P_n = q^(1−n)·[(q² − 1)(n + h·Σ T_(ij)) + 1 + q⁻²] − d.

So in this form the main term is a constant plus one equal pair term for every pair, and has no three-body term. The weight of a pair, h²·q^(2−n), depends on the number of strands. An exact check in rational arithmetic on 2, 3, 4 and 5 strands at q = 3/2, 2 and −3 passed: P_n commutes with every braid generator and has the predicted eigenvalues and trace.

**The choice that is left.** σ₁σ₂σ₁ is not a conjugate of a crossing: on aligned spins it is q³, and a crossing is q. Calling it the pair term of strands 1 and 3 is a definition. It moves into the pair term what the expansion of PR #20422 counts as a three-strand term. The total is the same either way.

**What this does not cover.**

- The pair weights must all be equal. If a bond weakens with distance (row 15), the sum is no longer central and the question stays open.
- An expansion in the number of strands, as in PR #20422, splits the same operator differently. There the separate terms do depend on the side; only their sum does not.
- The strength in front of the sum is not fixed.

**Literature.** That the sum of the Jucys–Murphy elements is central in the Hecke algebra is known (Dipper and James; Morton, *Skein theory and the Murphy operators*, [arXiv:math/0102098](https://arxiv.org/abs/math/0102098)). The two intermediate Casimirs of strands 1 and 3 are in Crampé, Gaboriaud, Vinet and Zaimi, [arXiv:1908.04806](https://arxiv.org/abs/1908.04806). I found no source for the converse in `commutes_iff`; it is elementary.

## Further lists

`/mnt/project-files/assumptions-2026-12-24/assumptions.md` (14 rows) and `alpha-decay-assumptions.md` (12 rows) list what the nuclear computations assume beyond these rules, and section 6 of `/mnt/project-files/first-principles-2026-12-24/chain.md` lists what the first-principles derivation still uses without deriving.
