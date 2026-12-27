# Joint alpha–beta moves in the q-ILP, and the chance of each outcome

2026-12-27. Asked by litlfred ("Yes, start it now", 13:54Z; "more than one potential word as the outcome of an interaction", 13:55Z).
Nothing in the paper is changed. Conditional on the q-ILP with a fixed number of strands and inactive pairs
(`vertex-operator-review-2026-12-27/conserved-strands.md`). h = q − q⁻¹, [n] is the quantum integer, ε is the cost of one crossing.

**Files.** In Lean here: `QOU/BraidsAndKnots/StrandDeletion.lean` (section 1) and `QOU/Nuclear/JointAlphaBetaSynergy.lean` (section 2 and the signs of section 6). The scripts named `checks/…` and the
small files `PullOverHop.lean`, `ActivePair.lean` and `Clock.lean` were run in the working folder of the thread and are not in this repository. "The energy note" is
`2026-12-27-first-principles-energy-derivation.md` of draft PR #20052. Sections 9 to 11 rest on its assumptions. Measured values appear only where marked "comparison only".

## Answer

1. **In the q-ILP as it stands, no joint move is needed or helps.** Alpha emission never costs anything, and beta decay always adds at
   least the 3 crossings of the electron. So "each step alone goes up, both together go down" cannot happen.
2. **What would allow it is exact:** an energy in which the gain from beta decay changes when four nucleons leave. Two
   candidates do this: repulsion between proton pairs, and energy levels. Neither is in the q-ILP, and their strengths are free.
3. **Yes, an interaction has several outcome words.** Four strands already give 5 kinds at 8 crossings and 20 at 10.
4. **The braid algebra gives weights, and a positive rule exists.** The paper doesn't state one. litlfred chose rule 1, "By particle
   state" (card, 14:05Z), for this work.
5. **Added later the same day (sections 6 to 8):** the sign of both missing terms follows from what the energies work already has, given its
   assumptions; their size does not. Crossings alone never make a local minimum. An alpha gets a weight once it has places to walk through.

## 1. Why the q-ILP says no

*By hand. It uses three inputs: a nucleon costs 6 crossings, A neutral nucleons cost at least 6A however they rearrange
(`2026-12-27-first-principles-energy-derivation.md` §5.3), and each particle must pass the test alone.*

- **Alpha alone never costs.** Any allowed word on A nucleons has at least 6A crossings. The daughter and the alpha side by side reach
  6(A − 4) + 24 = 6A. So the best alpha outcome costs no more than the start, whatever the start.
- **Beta alone always costs, from the lowest word.** Proton and neutron use the same word, so the nucleons do not change. The
  electron σ₀σ₁σ₀ adds 3 crossings. The antineutrino adds 0 as one strand, or 1 as σ₀⁻¹ on two strands.
- **Beta never helps alpha.** Take any joint path of words. Delete the strands of the pairs. Crossings are removed and none are added,
  so what is left is a path for the nucleons that costs no more at any step, and at least 3 less at the end. So the joint move has
  neither a lower end nor a lower barrier than alpha alone.
- **The second level does not change this.** The action only breaks ties between equal crossing counts.

| Outcome, from the lowest word of A nucleons with two inactive pairs | Extra crossings |
|---|---|
| nothing happens | 0 |
| alpha leaves | 0 |
| a pair becomes active (gluon or W) | 2 |
| beta decay | 3 |
| alpha and beta together | 3 |

**Consequence for the idea that beta decay leaves a local minimum.** From the lowest word, beta decay goes up by 3, even for a free
neutron. It can go down only if the start has at least 3 crossings to spare, or if the energy has a term that the q-ILP lacks. Finding
other local minima does not rescue the *joint* move, by the third point.

**One loophole.** The third point needs the positivity test to treat p and n alike, as the paper's test on all blocks does. If only the
block of the actual isospin were tested, beta decay could open a word that was forbidden before. Not explored.

## 2. What would make a joint move pay

Let E(Z, N) be the lowest energy, Q the energy released, and

> S = Q(alpha and beta) − Q(alpha) − Q(beta) = Q(beta, daughter) − Q(beta, parent).

A joint move that pays while both single moves cost needs **S > 0**, and more exactly S > |Q(alpha)| + |Q(beta)|.

| Energy term | S for β⁻ | S for β⁺ |
|---|---|---|
| crossings, c·A | 0 | 0 |
| any function of A alone, such as a pull that counts bonds | 0 | 0 |
| any function of N − Z alone | 0 | 0 |
| cost c for each pair of protons | +2c | −2c |
| levels e₁ ≤ e₂ ≤ … (two protons and two neutrons in each), hop K | K[(e_{Z+1} − e_{Z−1}) − (e_N − e_{N−2})] | K[(e_{N+1} − e_{N−1}) − (e_Z − e_{Z−2})] |

*By hand; the formulas were checked on 2000 random cases in exact arithmetic (`checks/synergy.py`).* The third row fits the paper's
`alpha-q-value-isospin-blind`: alpha emission does not see such a term.

- **Charge:** the alpha takes two protons away, so the next proton costs 2c less. This favours β⁻ and hinders β⁺.
- **Levels:** if the protons fill a level exactly, a new proton must go one level up. The alpha opens two places below, and the
  new proton falls into one. So the joint move needs a larger gap for protons than for neutrons.

**Worked example, levels only** (24-site Bring graph of the energy note §5.8, K = 1, no measured value). Z = 14 fills the second level;
N = 20 lies inside the third. I chose the two free numbers so that each single move costs 0.4.

| Move | Energy released |
|---|---|
| alpha | −0.400 |
| β⁻ | −0.400 |
| **both** | **+0.436** |

So such a move exists once levels are added. It shows that the sign is possible. It predicts nothing, because the pull lost with the
alpha and the lepton cost were chosen by hand. If the lepton cost is the electron's 3 crossings, this example needs 3ε < 1.236 K.

## 3. The outcome words

**The set.** With the strands fixed, every allowed word is a possible outcome. There are infinitely many, but finitely many up to
any number of crossings, so they can be listed and ranked. The q-ILP's answer is the first entry.

*Computed: every braid on four strands up to 10 crossings, three quarks and one strand of a pair. Kept: words in which the quarks are
still a nucleon and each strand returns to its place. All of them passed the positivity test at q = 1.11, a sample value. "Kinds" are
words with the same block values and the same links with the pair.*

| Crossings | Words | Kinds | What they are |
|---|---|---|---|
| 6 | 4 | 1 | the nucleon, pair untouched |
| 8 | 36 | 5 | one quark goes once round the pair's strand (32 words, 4 kinds); the nucleon in a longer form (4 words) |
| 10 | 328 | 20 | two loops; one loop in a longer form; the nucleon joined to the pair with zero linking |

The full list with chances is in `2026-12-27-outcome-words.md`. At q = 1.01 and 1.3 all words pass too; at q = 1.5 only 4, 20 and 144 do. This start has no alpha in it. For an alpha the least
case is five nucleons, 15 strands, and I did not list its words.

## 4. From weights to chances

**The split σ² = 1 + hσ does not give chances by itself.** The two terms can overlap, so their squares need not add up. One needs a rule
that says which outcomes exclude each other, and how to square.

**Does the paper have a rule? No.**

- `measurement-observation-intro` says that the chapter does not derive the Born rule.
- `stationary-measure-is-pivotal-trace` reads positive words as a random process. That fails for σ⁻¹, so it fails for the nucleon word.
- The paper does have the main ingredient. `algebraic-gns-embedding` proves tr(x*x) ≥ 0 for every real q > 0, with σ* = σ.
- **A contradiction in the paper:** `pilot-wave-scope` still calls that positivity at q₀ an open question.

| | Rule 1: outcomes are particle states | Rule 2: outcomes are reduced words |
|---|---|---|
| Chance | squared length of the part in each state, divided by the total | squared coefficient of each reduced word, divided by the total |
| Trace used | the paper's Markov trace | the canonical trace τ(σ_w) = 1 for w = 1, else 0 |
| Nonnegative for | every real q > 0, so all of 1 < q ≤ 1.515 where the nucleon is confined | every real q > 0 |
| Works for σ⁻¹ | yes | yes |
| Problem | words themselves get no chance, only what they do to the particles | the nucleon word is a mixture of reduced words, so a nucleon is not one outcome |

Rule 1 also needs positivity for rank three (colour). The paper's proof is for rank two; the same argument works for rank N, because the
crossing is again a symmetric matrix and the closing weights are positive.

**Rule 1 for one loop of a quark round an inactive pair of rank N** (by hand, checked numerically in `checks/weights.py`):

> stays inactive : becomes active = (1 ± h q^{±N}/[N])² : h²(1 − 1/[N]²), with ± the direction of the loop.

| q = 1.11 | Positive loop | Negative loop |
|---|---|---|
| colour pair becomes active (gluon) | 3.2 % | 4.1 % |
| isospin pair becomes active (W, neutral part included) | 2.5 % | 3.8 % |
| isospin pair becomes active and the quark changes charge | 1.5 % | 2.2 % |

Rule 2 gives h²/(1 + h²) = 4.2 % for "the two strands are swapped" after σ².

**What a rule does not settle:**

- **The total is not 1 before dividing.** For real q the crossing does not preserve length: the totals are 0.87 to 1.31 in the table's
  cases. So the division is part of the rule.
- **Direction matters.** A loop and its mirror image give different chances. Something must choose the direction, or average.
- **The order of the letters matters.** Words with the same closed braid can have different chances. At 8 crossings they range from
  3.1 to 5.7 % within one kind.
- **These are chances per loop, not per second.** A decay rate also needs a clock.
- **Alpha emission has no weight yet.** Words have no places, so nothing says how likely it is that the alpha gets away. The joint
  chance is therefore not computable.

## 5. The published proposal, for comparison only

Zhang and Qi, "Simultaneous αβ decay" ([arXiv:2606.10567](https://arxiv.org/abs/2606.10567), PRL 10.1103/76pc-tspc).

- They sum over both orders, alpha then beta and beta then alpha, each through an intermediate nucleus that is only virtual. The first-order
  amplitude is zero, so the process is second order.
- Five nuclei have both single moves closed and the joint one open: ¹⁵⁰Nd, ¹⁵⁷Gd, ¹⁵⁹Tb, ¹⁶³Dy, ²⁰⁴Hg. **All five are of β⁻ type.** That is
  the sign the charge term of section 2 gives. A term that grows with neutron excess divided by A gives the same sign in neutron-rich
  nuclei, so this does not single out charge.
- Their rate squares an amplitude and multiplies by barrier and lepton factors. That is a square rule, like rules 1 and 2.

## 6. Do the two terms follow, instead of being chosen?

**Repulsion between protons: the sign follows, the size does not.**

- `2026-12-26-form-of-the-coulomb-term.md` derives from the photon term of the action that like charges repel, with energy proportional to the
  product of the charges and 1/r at long distance. It lists its premises: a potential with quadratic action, N63 and N64, a linear coupling, and
  real time with i² = −1. The strength stays free there.
- `2026-12-27-charge-of-an-isospin-level.md` gives the count: the energy is Z(Z − 1)·v(A), where v(A) is the mean pair energy over the sites
  (for q² ≠ 1 this needs its extra requirements; litlfred has adopted neither way out yet).
- Then S = 2[Z v(A) − (Z − 2) v(A − 4)]. **Lean (`charge_syn_nonneg`): S ≥ 0 for β⁻ whenever N ≥ Z, v ≥ 0, and A·v(A) does not fall when four
  nucleons are added.**
- The last condition holds for 1/r on compact face-centred clusters up to 200 sites, for three choices of centre (computed, `charge_fcc.py`).

**Levels: the sign follows for neutron-rich nuclei, the size does not.**

- After an alpha leaves a nucleus with N ≥ Z + 2, neutrons fill a larger share of the places and the next proton a smaller share.
- **Lean (`level_syn_nonneg`): so S ≥ 0 for β⁻ for every level scheme that depends only on the filled share.** Gaps of real levels can go
  either way from nucleus to nucleus, as in the formula of section 2.
- Assumed: nucleons move as waves, with exclusion, on places whose number grows with A. The size is the hop K, which is open in the energy note.

**Still needed for a joint move:** S must exceed what both single moves cost, so the pull and the lepton cost in units of ε, K and the charge
strength are needed. None is derived.

## 7. Which starting words have 3 crossings to spare?

| Strands | Cheapest words above the lowest | To spare |
|---|---|---|
| one nucleon | one kind up to 10 crossings: 10 crossings, triple linking number 2, e.g. 1 1 1 −2 1 −2 −2 −2 1 −2 | 4 |
| two nucleons, joined and neutral | 16 crossings (from `two-nucleons.md`) | 4 |

*Computed for the nucleon (`traps.py`); the test values used to tell kinds apart may merge some.*

**Crossings alone never make a local minimum** (by hand). Take a shortest word and change one crossing. The new word has the same number of
letters, so its class costs no more. Repeating this undoes any braid. The 10-crossing word reaches cheaper words that pass the positivity test
in one change. The nucleon's own word would fall to 2 crossings in the same way.

**What holds a word in place is a rule: neutrality.** Changing one crossing between two strands changes their linking number by 1, so a neutral
word is never one change away from another neutral word. If every step must be neutral, each neutral word is a trap, and leaving it takes
at least two changes at once.

**For the idea of 11:26Z:** the picture survives in this form. A word with crossings to spare is held by neutrality and can leave only in a
double step. But beta decay does not help it leave. The 10-crossing nucleon gives back 4 by itself, and only 1 if it also makes an electron.

## 8. What gives alpha emission a weight?

**Places do.** Let the alpha walk out over the contacts of the face-centred lattice. Let J be its hop and V_n − E > 0 the energy it lacks at step n.
Then, for a barrier that changes slowly,

> amplitude ≈ Π e^{−θ_n}, with 2 cosh θ_n = 2 + (V_n − E)/J, and the chance is its square.

- It is the lattice form of the paper's `alpha-decay-gamow-tunneling`. Along a chain, the exponent agrees with the exact solution to 4 % at 40 steps
  and 21 % at 5 (`alpha_walk.py`).
- J is a quarter of a nucleon's K, if the hop goes like 1/(4Mℓ²) as in the energy note and the alpha has four times the mass. V_n needs the
  pull and the charge strength. So three numbers are open: K, the pull, the strength.
- **In the joint move** the alpha walks at the energy shared with the leptons, so its weight is zero when the joint move is closed. Under rule 1
  the W step contributes 1.5 % or 2.2 % per loop at q = 1.11. The two combine only through a clock and a sum over both orders, which are missing.
- **A link to the FCC and Bring work** (PR 20773; a reading, not derived). In its double cover each contact
  joins the proton sheet to the neutron sheet. A single nucleon that moves one contact would change its charge. An alpha has two of each, so
  it stays an alpha after any step. There an alpha can walk freely and a single nucleon can't.

## 9. The ratio of the pull to the hop

The energy note (§5.15, §5.17) has: a nucleon hops by three strand steps, K = 6t³/D², and neighbours pull with v = g(q)·2t²/(3D). Here t is the
step of one strand, D the cost of a coloured corner, and g = 1/3 at q = 1. Both need rare steps, t much smaller than D. So v/K = g D/(9t), and D/t was free.

**One more input fixes it.** The note on nucleon motion derives, from N64 and the reading of time adopted there, that anything slow moves with
E = rest + p²/(2·rest). Used for a strand of mass m and a nucleon of mass M on contacts of length l: t = 1/(4ml²) and K = 1/(4Ml²) (ħ = c = 1). Then

> **(D/t)² = 6 M/m and (v/K)² = (2g²/27)·M/m** (Lean, `PullOverHop.lean`).

So the ratio is the mass of a nucleon over the mass of one strand, and nothing else is free in it.

**What that implies:**

- **If the three strand masses simply add, M = 3m,** then D/t = √18 = 4.2. Steps are not rare and the formulas do not apply. Taken at face value they
  give v/K = 0.16.
- **To bind two nucleons** on the face-centred lattice v must pass 7.80 K. That needs M/m of at least 4321 at q = 1.1, so a strand far
  lighter than a nucleon.
- **The strand's mass is not free in N64:** m·l = 2k ln q, where l is k times the lattice's own contact, k ≥ 1 (checked on the exact equation).
  So binding needs a contact that is very long in units of the nucleon's own length 1/M:

| q | M/m at least | M·l at least (k = 1) | v/M at the threshold |
|---|---|---|---|
| 1.05 | 6338 | 618 | 5·10⁻⁶ |
| 1.1 | 4321 | 824 | 3·10⁻⁶ |
| 1.2 | 1537 | 561 | 6·10⁻⁶ |

- **Comparison only:** N47 takes l as 3/2 pion lengths, so M·l is about 10. Then v/K is about 0.9 at q = 1.1, nine times too small, and smaller for k > 1.

**Verdict.** Under these assumptions the exchange of single strand steps is not the pull that holds nuclei. One of these must give way: rare steps, the N64
relation for a single strand, or this source of the pull. The numbers use the energy note's g for the case where the deuteron is the favoured pair.

**For the joint alpha–beta move** this ratio alone does not decide, contrary to what I said at 14:24Z. The charge strength and the lepton cost
against K are needed too. What it does say is that a pull this weak holds no pair together, so this model has no nuclear energies to compare yet.

**Limits, from the energies thread's check.** The formulas agree with its §5.15 and §5.17; D is the total cost of the in-between state. At M = 3m the lowest-order formulas are not reliable, so that case
shows that the rare-step picture fails, not that the true pull is 0.16 K. The N64 relation for a single strand is an extra assumption, because a lone strand is coloured.

## 10. The pull from active pairs

Two nucleons on one corner release (2/3)a²/D_p (energy note §5.5), with a the amplitude to activate a pair and D_p = 2ε its cost. With the rest energy as the crossing count, M = 6ε, v/K = 8(a·l)², and binding
needs 17.85. The missing number was a as an energy.

**The size.** A loop is σ² = 1 + hσ. Near q = 1 its active part has size √(2/3)·h in the normalisation of §5.5, for a loop of either sign. The energies thread (its §5.23) turns this into an energy with one crossing per tick τ:
a = √(2/3)·h/(2τ). The clock is a card tap of 2026-12-26 23:22Z, as a starting assumption for that derivation only
(row on its draft PR 20052, not on main yet).

**The contact length in ticks.** It left the contact length l open. If that tick is the tick of the N64 lattice (assumption), then l = 2√10·k·cτ, with k the multiple of the lattice's own contact (section 9; checked on the exact equation).
Then nothing but k and q is left:

> **v/K = (160/3)·k²h² to leading order in h, and two nucleons bind when k·h is above 0.58.**

| q | v/K at k = 1, 2, 3, 4 | smallest k that binds |
|---|---|---|
| 1.05 | 0.5, 2.0, 4.6, 8.1 | 6 |
| 1.1 | 1.9, 7.8, 17.5, 31.1 | 4 |
| 1.2 | 7.2, 28.7, 64.5, 114.7 | 2 |

So this pull can bind, but not on the lattice's own contacts (k = 1) at these q. N64's own note needs k above 1 for a separate reason. This is second order with a/D_p = 0.41, so the smallest k is rough. The energies thread's §5.24 solves
its emission model to all orders at that value: the pull is 0.101 D_p against 0.112 at second order if a corner may hold several pairs, but only 0.023 if it holds one. In that second case the pull is about five times weaker and k must be about 2.2 times larger.

**The catch: loops of the two signs cancel.** From σ² = hσ + 1 and σ⁻¹ = σ - h, for any weights p and r:

> **p·σ² + r·σ⁻² = (p - r)·h·σ + a number** (Lean, `ActivePair.lean`).

With equal weights the mixture is the number p(2 + h²). It does nothing: no pair is activated, for colour and for isospin alike, at every q. So a is multiplied by (p - r)/(p + r) if both signs lead to the same state and
their amplitudes add. The q-ILP charges 2 crossings for either sign, so it does not prefer one. **The size above holds only if one sign is used.**

**What neutrality does.** Let both signs have equal weight and keep only neutral histories, those with equally many + and - loops (zero linking in total). Mark a + loop by z and a - loop by 1/z. Neutral histories are the
part with z to the power 0, and over long times they grow like the least value, over real z = e^μ, of the largest growth factor (saddle point). At the least value μ is not zero, because a colourless pair is not symmetric:
the mean of a crossing in it is q³/[3], close to 1/3. This gives **μ close to -(2/3) log q**, so neutrality leaves a small net preference for one sign.

- Checked on one quark and one pair, with neutral histories summed directly up to 8000 ticks: the growth agrees with the saddle to about 1 part in 10⁸ (`checks/neutral_loops.py`). μ is within 2 % of -(2/3) log q at q = 1.02, and within
  4 % at q = 1.1 when an active pair costs at least 1 per tick; it is smaller in size for a cheap pair.
- The step to two nucleons (the same μ for every loop, a multiplied by tanh|μ|) is by hand.

So a shrinks by the factor (2/3) log q, and the pull by its square: 0.001 at q = 1.05, 0.004 at 1.1, 0.015 at 1.2. The smallest k that binds becomes about 183, 48 and 13.

**Verdict.** With both signs treated alike, as the q-ILP's cost does, this pull is far too weak on short contacts. It needs either very long contacts or a rule that picks one sign, and no such rule is in the q-ILP.

**The values of k in this section use one tick for both clocks. Section 11 corrects that, and they grow by about 2√10 = 6.3.**

**Also open:** the pull is the same for a deuteron and two neutrons, and the nucleons become octets at no crossing cost.

## 11. Crossings inside a nucleon, and the two clocks

**The crossings inside a nucleon do not choose a loop direction.** Three reasons, for the nucleon word (σ₀σ₁⁻¹)³:

1. On a colourless nucleon every crossing is the same number, -1/q, and its inverse is -q. The word has three of each, so it acts as 1. Colour does not see it.
2. For isospin the word does act. But the mean of a loop over a colourless or isospin-0 pair is one number, 1 + h·q^N/[N], whatever the quarks do. With no net preference (μ = 0) loops activate nothing. So the first push towards one
   direction comes from the pair alone and is the same with or without the word.
3. The word enters only through the active state, at the next order. Computed on five strands (`checks/core_tilt.py`), with and without the word: μ changes by less than 2 % when an active pair costs 1 per tick. For a cheap pair (0.2) at
   q = 1.2 it grows by a factor of 1.4 for colour and 1.7 for isospin. The direction is always the same.

**Is there a rule in the paper that picks one direction?** The nearest is the ruling of 2026-12-03: positive crossings mark matter, and reversing every crossing is the antiparticle map. Read as "a quark loops positively only", it would
pick one. But the nucleon word itself has three negative crossings, and + loops alone never have zero total linking, so that reading conflicts with neutrality. Up and down quarks have the same crossings and
differ only in weight, so no rule of this kind separates them. **So no rule is found, and the weak preference of section 10 stands.**

**The two clocks.** With M = 6ε and ε = log q per crossing time T, a strand at rest costs 2 log q per T. N64 gives m·l₁ = 2 log q for its own contact l₁. If the three strand masses add up, M = 3m, these agree exactly when

> **T = l₁/c: one crossing takes the time light needs for one contact** (Lean, `Clock.lean`).

That is 2√10 N64 ticks. The mistake was to set T equal to one N64 tick. The energy note already takes one edge per tick for light, so nothing new is assumed there. The assumptions used are N64, M = 3m, M = 6ε and
the weight 1/q per crossing time.

Then a = √(2/3)·h/(2l₁) and **v/K = (4/3)·k²h²** to leading order. Contacts needed to bind, in lattice steps:

| q | loops one way only | both ways, neutral |
|---|---|---|
| 1.05 | 38 | about 1150 |
| 1.1 | 20 | about 300 |
| 1.2 | 10 | about 80 |

One way only, this is M·l of about 11 at each q, as in the energy note. The last column uses the leading value of μ, so it is a rough size.

**Verdict.** With both directions allowed, the pair pull does not hold two nucleons at any short contact.

## Literature checked

The paper above; `algebraic-gns-embedding` (Jones 1985, Wenzl 1988) for positivity; the corpus by search on "Born rule", "transition
probability", "alpha decay" and "simultaneous". No block on a joint alpha–beta move was found.

## Status

| Claim | Status |
|---|---|
| Section 1 | by hand, on the three inputs named there |
| Section 2 formulas | by hand, with exact random checks |
| Section 3 | computed; positivity at four values of q |
| Section 4 formula | by hand, checked numerically at five values of q |
| Section 1, the counting, and section 2 formulas | Lean, `QOU/Nuclear/JointAlphaBetaSynergy.lean`: no `sorry`, standard axioms |
| Section 1, the braid inputs | Lean, `QOU/BraidsAndKnots/StrandDeletion.lean`, for signed braid words in which each nucleon passes alone. Still by hand: the bound 6A when nucleons swap quarks freely |
| Section 6 signs | Lean, same file; the growth condition checked numerically on lattice clusters |
| Section 7 | computed on three strands up to 10 crossings; the general remark by hand |
| Section 9 formulas | Lean, `PullOverHop.lean`, with the notes' relations as hypotheses; the table computed (`ratio.py`) |
| Section 8 | by hand, compared with an exact chain numerically |
| Section 10, the mixture of loops | Lean, `ActivePair.lean`: no `sorry`, standard axioms |
| Section 10, size and table | computed (`checks/active_pair.py`), under the assumptions named there |
| Section 10, neutral histories | computed for one quark and one pair (`checks/neutral_loops.py`); for two nucleons by hand |
| Section 11, points 1 and 2 | by hand, checked numerically |
| Section 11, point 3 | computed (`checks/core_tilt.py`) |
| Section 11, crossing time | Lean, `Clock.lean`, with the four assumptions as hypotheses |
