# The q-ILP with a fixed number of strands

2026-12-27. Working note for `def:fixed-strand-q-ilp`. Basis: litlfred, 12:04Z ("M' + N' = M+N … maybe some inactivead.... but no
new ones"), 12:18Z ("Count the antineutrino as one strand would fix the parity. go with updated q-ilp") and the card taps in
`docs/coordination/owner-rulings.md`. No measured value is used.

Status words: **Lean** = proved there; **exact** = exact rational arithmetic at q = 1.05, 1.11 and 1.20, so not a proof for every q;
**by hand** = a short argument here; **chosen** = put in.

## Summary

| Statement | Status |
|---|---|
| The number of strands is conserved; the neutrino is one strand | chosen (litlfred) |
| Pairs balance a process exactly when both sides have the same parity | Lean, `FixedStrandQILP.exists_pairs_iff` |
| An inactive pair multiplies the action by 1 | Lean, `NoGluonLeastAction.trace_singlet` |
| σ² of a quark strand with one strand of an inactive pair activates it, with amplitude proportional to h | Lean, `loop_activates` |
| More gluons mean more action for the nucleon core, 1 ≤ q ≤ 7/5 | Lean, `core_strictMono`, `activate_raises`; the numbers of ways are the standard SU(3) rule, put in as a definition |
| At 8 crossings the pion-like triplet comes before the gluon for q below about 1.33 | by hand |
| Two nucleons do not bind: 12 crossings apart, at least 16 joined and neutral | by hand |
| Emission and exchange pass positivity | exact |


## 1. A gluon and a W with a conserved number of strands
2026-12-27. Follows litlfred's message of 12:04Z: two particles with M and N strands become A′ and B′ with M′ + N′ = M + N, perhaps
with some strands inactive, and no new ones. Conditional; nothing in the paper is changed. h = q − q⁻¹, [n] is the quantum integer,
W is the rank-three colour object, V the rank-two isospin object.

### Answer

**The rule works, and it makes the proposal simpler.** Keep strand–antistrand pairs present from the start. A pair in the singlet is
inactive. A pair in the octet is a gluon, and a pair in the isospin triplet is a W.

1. **No new strand is needed.** A quark strand that goes once round one strand of an inactive pair activates it. That is an
   ordinary braid, σ², with two crossings. The amplitude is proportional to h, so it is zero at q = 1.
2. **So the q-ILP needs no new kind of operator.** I said before that a braid can never change the colour block. That is true for
   the three quark strands alone. It is false once the inactive strands are counted. What the q-ILP leaves out is the inactive
   strands.
3. **"Fewest gluons first" survives**, and an inactive pair costs nothing.
4. **σ² gets a meaning:** it is the step that emits or absorbs a gluon. It is not the gluon.

### How the strand number is fixed today

- `def:confinement-ilp` is general and does not mention strands.
- `def:confined-particle` gives each particle a strand count n₀ as part of its data. The test is on the blocks of that count. For a
  nucleon n₀ = 3. So the q-ILP compares words on the same three strands.
- `def:fusion-process` already conserves strands: it conserves Σ 3(Z + N).
- `def:beta-decay-skein` does not. It says that the emitted lepton "needs strand creation, a coevaluation" (added after litlfred's
  card of 2026-12-22). litlfred's new rule would replace that sentence.

### The factor of an inactive pair

The factor is **1**. It is derived, once "inactive" means "projected on the singlet": the singlet projector has trace 1 for every
loop value (Lean, `trace_singlet`).

| How the pair is closed | Factor in rank three |
|---|---|
| Inactive: projected on the singlet | 1 |
| Active: projected on the octet | [3]² − 1 |
| Not projected: two separate loops | [3]² = 1 + ([3]² − 1) |

So the choice is the meaning of "inactive", not the number.

**The order survives** (Lean, `activate_raises`). With any fixed number p of pairs and 1 ≤ q ≤ 7/5, more active pairs mean more action
for the core. The action does not depend on p. There are at most p gluons, so the tower of excited states is finite.

### Emission and absorption are braids

Let x be the crossing of the quark with the pair's strand, and E the projector on the pair's singlet. Then

> (1 − E) x² E = h (1 − E) x E  and  E x E = c E, with c = q^N/[N].

The strength of one loop that emits, followed by one that absorbs, is

> h² [N − 1][N + 1]/[N]².

| Boson | N | Strength | Near q = 1 |
|---|---|---|---|
| Gluon | 3 | h² [2][4]/[3]² | (8/9) h² |
| W triplet | 2 | h² [3]/[2]² | (3/4) h² |

The two identities are in Lean for any algebra (`loop_activates`, `activation_strength`). The value of c is checked by exact symbolic
matrices for N = 2 and 3 (`checks/pair.py`).

- At q = 1, σ² = 1 and nothing is emitted. So h plays the part of the coupling.
- A quark that goes round **both** members of the pair does nothing to an inactive pair, because the singlet is invisible.
- A single crossing also activates the pair, but it exchanges the quark with the pair's strand, even at q = 1.

**Cost.** Emission adds 2 crossings, so the nucleon with one emitted gluon has 8. The next braid class for a neutral nucleon with no
gluon needs 10. So one gluon is still the first excited state when crossings are counted first. But σ² links the quark with the
pair's strand once. litlfred has ruled that the 25 November neutrality rule covers particles only, so this is allowed (section 8).

### A gluon passing from A to B

Let A have 3 + 2 strands, a nucleon with one inactive pair, and let B have 3.

| Step | A | B | Total |
|---|---|---|---|
| Start | 3 quarks and an inactive pair: 5 | 3 | 8 |
| A quark of A goes round the pair | octet quarks, active pair: 5 | 3 | 8 |
| The pair moves to B | 3 | 3 quarks and an active pair: 5 | 8 |
| A quark of B goes round the pair | 3, octet | octet, inactive pair: 5 | 8 |

M′ + N′ = M + N at every step. After one gluon A and B are each octets and only the whole is colourless. So two colourless particles
need at least two exchanges to be colourless again, as in ordinary colour theory.

Two quark strands that cross directly already exchange one octet: σ = q³/[3] − X. That needs no pair.

### Beta decay

Take an inactive isospin pair with lepton labels.

| Step | Strands |
|---|---|
| Neutron and an inactive lepton pair | 3 + 2 = 5 |
| The d strand goes round a strand of the pair: u, and the pair in the triplet (the W⁻) | 3 + 2 = 5 |
| Proton, electron, antineutrino | 3 + 1 + 1 = 5 |

- **The W definition does not need to change.** The W is still the charge-changing triplet on a strand and an antistrand. The pair is
  now there from the start, instead of being created.
- The product has the right charge: in the exact matrices, d with an inactive pair goes to u with the pair of charge −1, with a
  coefficient exactly h in the basis used.
- **The paper's own words do not fit this count.** It writes the electron on 3 strands and the antineutrino on 2, so the end would
  have 8 strands and the start 3. The difference, 5, is odd, and pairs come in twos. Isospin gives the same conflict: an odd number
  of V strands has half-integer isospin and an even number has integer isospin.
- **A fix that keeps the electron word:** count the antineutrino as one strand. Its word σ₀⁻¹ closes to one ring. Then the end has
  3 + 3 + 1 = 7 strands, and the start needs two inactive pairs, 3 + 4 = 7.

### How antistrands count

| Count | What it says | Fits "no new ones"? |
|---|---|---|
| Antistrand = +1 | the total number of strands is conserved; pairs must already be there | **yes** |
| Antistrand = −1 | strands minus antistrands is conserved; a pair counts 0 and may appear from nothing | no |

The −1 count is conserved in both cases. So litlfred's rule is the +1 count, and it is the stronger one. It needs one more input,
the number p of inactive pairs. Nothing computed here depends on p, as long as it is large enough.

### The revised q-ILP

- **Fixed data:** the particles' strands and p inactive pairs. The total number of strands never changes.
- **Variable:** a braid on all of these strands, and which pairs are active at the end.
- **Constraint 1:** positivity on every block, as today.
- **Constraint 0:** when the pairs are removed, each particle still closes to its confined link. Without this the empty braid is the
  minimum, with no crossings.
- **Constraint 2:** the active strands together contain a colourless state. Isospin has no such constraint, only the rule for adding.
- **Objective:** crossings, then full-trace action. The number of gluons is not a separate term.

With p = 0 this is today's q-ILP, given the colour factor 1.

### The positivity test with a pair present

Take the simplest case: only one strand of the pair is braided, and its partner stands aside. This covers emission and absorption by
one pair. The word is then an ordinary braid on four strands, the three quarks and that strand, so the blocks are the Hecke blocks
the paper already uses. No new kind of block is needed.

| Condition | Block of H₄ |
|---|---|
| The whole is colourless | (2,1,1), the only block of four strands that makes a colour singlet with the partner |
| Isospin, rank two | (4), (3,1), (2,2) |
| Pair inactive or active | the three quarks on (1,1,1) or on (2,1), inside (2,1,1) |

Exact rational arithmetic at q = 1.05, 1.11 and 1.20 gave the following. These are three sample values, not a proof for every q.

| Word on the four strands | Crossings | All blocks nonnegative? | Emits? |
|---|---|---|---|
| core, idle pair | 6 | yes | no |
| core, then quark 3 loops round the pair's strand | 8 | yes | yes, strength 0.040 at q = 1.11 |
| core, then one crossing with the pair's strand | 7 | **no** | (ruled out) |
| shortest emission with zero linking (12 words) | 10 | yes, all 12 | yes, strength 0.004 to 0.007 at q = 1.11 |

**The shortest emission with zero linking has 10 crossings.** Example: 2 1⁻¹ 3 2⁻¹ 3 2⁻¹ 1⁻¹ 3 2 1⁻¹, where k is the generator σ₍k−1₎.
Every such word is the core on the three quarks (6 crossings), with the pair's strand joined to two of the quarks by a second
triple of the same kind as the core, sharing crossings with it. The minimum comes from a computer list of all four-strand braids up
to 10 crossings: words with zero linking for every two strands, triple number ±1 on the quarks, and a nonzero triple number that
includes the pair's strand.

**What this does to the ordering.** If emission may have linking, one gluon costs 8 crossings and is the first excited state. If
emission must have zero linking, it costs 10, which **ties** with the next neutral word with no gluon. Then crossings alone do not
put the gluon first. The rule "fewest gluons first" breaks the tie in favour of the word with no gluon. So litlfred's hope that the
least excited state is one gluon depends on whether emission must obey the neutrality rule.

**litlfred's choice (card, 2026-12-27 12:12Z):** "No, only particles need it". The zero-linking rule covers particles, not the braid
that emits a gluon. So emission is σ², the total is 8 crossings, and one gluon is the first excited state.

**Corrected later the same day (`pair-labels.md`):** a quark pair also carries isospin, so a pion-like isospin triplet can be active at 8
crossings too, and for q below about 1.33 it has the smaller action. One gluon is the first excited state only when the pair's
isospin stays in the singlet.

Script: `checks/mixed.py` (it reads `checks/z4.txt`).

### Still open

- Positivity when both members of a pair are braided, or several pairs. For rank three an antistrand can be written as two strands,
  which would bring it back to Hecke blocks.
- Positivity for every q. **Settled for the emitting braid** by the thread "Write up gluon, W and Higgs results": all four characters
  are positive for 1 ≤ q ≤ 7/5 (Lean, `vertex-writeup-2026-12-27/EmissionPositive.lean`). Open for the other words.
- Which pairs are present near a particle, and how many. Their labels follow from the paper's own strands (`pair-labels.md`).
- The antineutrino's strand count.
- That h is the coupling is a reading, not a derived physical statement.

## 2. Which labels a pair carries

A quark pair in the colour singlet and the isospin triplet has the labels of a pion, not of a W: a W strand has no quark strands. It is
called *pion-like* below. That it is a pion is not claimed here.
2026-12-27. h = q − q⁻¹, W is colour (rank three), V is isospin (rank two), χ = 2 − 3h⁴ − h⁶ is the core's character on (2,1).

### Answer

**The paper already lists the labels a strand can have** (`def:labelled-mass-trace`): a lepton strand is 1 ⊠ V, a quark strand is
W ⊠ V, an antiquark strand is W̄ ⊠ V, and a W or Z strand is 1 ⊠ (V ⊗ V*). No strand carries colour alone. So if a pair is made of the
paper's own strands, there are two kinds:

| Pair | Colour | Isospin | What one loop σ² can activate |
|---|---|---|---|
| Quark pair | yes | yes | a gluon or a pion-like triplet at first order in h, both at second order |
| Lepton pair | no | yes | a W only |

The active lepton pair has exactly the paper's label for a W strand, 1 ⊠ (V ⊗ V*).

Taking pairs from the paper's own strands is the one assumption. A colour-only pair would be a new kind of strand, which no particle
in the paper has. It could not turn into a quark and an antiquark, because a braid never changes a strand's label.

### Shares for one loop

The crossing is the product of the colour and isospin crossings. Exact arithmetic, shown rounded. The shares are the parts of the
squared length of σ² applied to an inactive pair.

| q | Stays inactive | Gluon | pion-like | Both | Lepton pair: W | Colour-only pair: gluon |
|---|---|---|---|---|---|---|
| 1.05 | 0.9858 | 0.0078 | 0.0064 | 0.0001 | 0.0064 | 0.0078 |
| 1.11 | 0.9440 | 0.0308 | 0.0244 | 0.0008 | 0.0252 | 0.0316 |
| 1.20 | 0.8672 | 0.0725 | 0.0557 | 0.0047 | 0.0604 | 0.0771 |

### What each choice does

| | Paper's strands: quark and lepton pairs | A separate colour-only pair as well |
|---|---|---|
| New kind of strand | none | W ⊠ 1 |
| Factor of an inactive pair | 1 | 1 |
| Least state | nucleon with no active pair | the same |
| First excited state | tie at 8 crossings, see below | the gluon, if only colour pairs are near the nucleon |
| Beta decay | needs lepton pairs; a quark pair cannot become leptons | the same |
| Strand count | each pair is 2; nothing changes | the same |

### The order at 8 crossings changes

With an isospin label present, a nucleon with one gluon and a nucleon with one pion-like triplet both have 8 crossings and one active
pair. Then the action decides. Keep the total isospin at ½ and the whole colourless:

| State | Action | q = 1.11 |
|---|---|---|
| No active pair | χ | 1.99 |
| pion-like triplet active | χ + 1 | 2.99 |
| Gluon active | χ² | 3.98 |
| Both active in one pair | χ(χ + 1) | 5.97 |

- **The pion-like triplet comes before the gluon** when χ² > χ + 1, that is χ > 1.618. This holds for q below about 1.33.
- So "one gluon is the first excited state" is true only when the isospin of the pair stays in the singlet. In general the first
  excited state is the isospin triplet, and the gluon is next.
- "No active pair is least" is not affected, and neither is the order by number of gluons.

By hand: the ways to join. For the triplet with total isospin ½, the quarks are in isospin ½ or 3/2, one way each, which gives χ + 1.
For the gluon the colour block is (2,1), which gives χ, times the isospin factor χ.

## 3. Two nucleons
2026-12-27. For the energy work. Exact rationals at q = 1.05, 1.11 and 1.20, so sample values and not proofs for every q, except
where a hand proof is given. Scripts: `checks/two.py`, `checks/joined.py`.

### Result

**The q-ILP does not bind two nucleons.** Side by side, with 12 crossings, is the minimum for pn, nn and pp. Every joined neutral
state costs at least 16. So crossings give no attraction, and no difference between pn, nn and pp.

### The crossing count (hand proof)

1. A crossing belongs to one pair of strands. The pairs inside A and the pairs inside B are different. So a joint word has at least
   c(A) + c(B) crossings. For two cores that is 6 + 6 = 12, with any number of inactive pairs.
2. At 12 no strand of A crosses a strand of B, so the word is the side-by-side word.
3. **A joined neutral word needs at least 16.** Zero linking makes every pair of strands cross an even number of times, half of them
   positive. With only one pair of strands of A and B crossing, twice, the two strands are held apart from their own nucleons between
   the two crossings, so those crossings cancel. So at least 4 crossings between A and B are needed.
4. **16 is reached.** Example: a triple across the two nucleons that shares crossings with the core of A. All 48 words of that kind
   found pass positivity on colour (2,2,2) and isospin (3,3), (4,2), (5,1). Their characters differ from those of the side-by-side
   word, so they are not conjugate to it.

The same count holds for any number of nucleons, so many neutrons do not bind either.

### The action

| State | Crossings | Both nucleons colourless, q = 1.11 |
|---|---|---|
| Side by side | 12 | 1 |
| Joined and neutral | 16 | 0.985 to 1.010 |
| One loop between facing strands (linked) | 14 | 1.35 or 0.77, by direction |
| One single crossing | 13 | −0.50, ruled out |

- Side by side, the action is the product of the two, so it releases nothing. If all colourless states of six quarks are summed, it
  rises from 1 to 1 + χ² = 4.98, because the pair of octets is added.
- If the action came before the crossings, a linked loop in one direction would lower it, for isospin 0 and for isospin 1. That
  would bind nn and pp as well as pn.
- **Isospin does not separate pn from nn and pp here** at the minimum: the side-by-side word has value χ² on the two nucleons'
  isospins, whatever their total isospin.

### Exchange of an active pair

The pair's strand lies between the nucleons: seven strands, whole colourless block (3,2,2), isospin blocks (4,3), (5,2), (6,1).

| Word | Crossings | Passes positivity | Amplitude back to both colourless, q = 1.11 |
|---|---|---|---|
| Idle pair | 12 | yes | 1 |
| One exchange (a loop with A's strand, then with B's) | 16 | yes | 1.197 |
| Two exchanges | 20 | yes | 1.525 |
| Two exchanges, the second undoing the first round B | 20 | yes | 0.998 |

- One exchange reaches the state with both nucleons in octets. The amplitude back is not zero either, because the loops also have a
  part that emits nothing.
- So exchange is allowed, and it always costs crossings.

### What is missing for attraction

Something has to pay for the extra crossings. Within this setup that can only be a term that lowers the cost of a joined word, or
the action placed before the crossings. The second also binds nn and pp. Neither is derived here.

## Literature

- Links with zero linking and non-zero triple numbers: Milnor, *Link groups* (1954), `milnor1954` in the bibliography.
- The Hecke blocks are computed in the seminormal form of Hoefsmit (1974), `hoefsmit1974`.
- States of six quarks with both clusters in colour octets are known in the literature as hidden colour: Harvey, Nucl. Phys. A 352
  (1981) 301; Brodsky, Ji and Lepage, Phys. Rev. Lett. 51 (1983) 83. These two are named from general knowledge and were not reread
  for this note.
- No source was found for the pairing of inactive strands with an integer program. The search was short, so this is not a claim of
  novelty.

The scripts are kept outside the repository, in the project folder under `vertex-operator-review-2026-12-27/checks/`.
