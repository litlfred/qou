# Gears: is there a last tick?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text.
Owner, 2027-01-02, relayed by the swarm manager: *"ticks related to \prod_i |char_i| or LCM/GCD or so"*, and after that: *"noteL. Resistance has diminishing returns. Two equal strands halve it, and the third helps less, so loops might be in play"*.
Follows `2027-01-02-conductance-of-the-vacuum.md`: the matter fixes the response per tick, and the number of ticks is missing.

## 1. Rules, fixed before the derivation

- **G1, period.** The period of a character is taken from the gear notes of the repository and is not defined anew. LCM or product is taken from there as well.
- **G2, charge.** The period of a strand with a charge on L is the order of its character on the common centre, stated for strands of degrees d and e.
- **G3, the obstacle first.** It is decided before any number whether the response of one cycle returns, grows or shrinks by a factor. The decision rests on the rules of the book for the clock T (powers of real q) and on the running of the note before. There are three cases:
  - (a) the same response in each cycle: the sum has no end, and a closed cycle is no last tick;
  - (b) a factor below 1 per cycle: a finite sum that contains q;
  - (c) the response itself closes after one cycle: a last tick.
  A case counts only if a page or a calculation from a page shows it. A factor put in by hand does not count.
- **G4, the formula.** If (b) or (c) holds, each surviving reading is written as a formula in d, e and q and committed. Only then there is one comparison, with all readings in the table. If only (a) holds, no number is given and nothing is compared.
- **G5.** A tick has to be a factor in length to count for option R. It is checked whether a page says that a tick of the gears is such a factor.

Added with the owner's second sentence, before its evaluation:

- **G6, parallel law.** alpha is a resistance, 1/alpha a conductance. The law for parallel strands and the sum of the chain of returns are derived on general grounds and compared with each other as formulas.
- **G7, weight of tick k.** A weight q^(−k) counts only if a page gives tick k this weight. It is stated to which clock the page belongs: turns of a closed line, or steps in length.
- **G8, graphs.** For the graph of a braid (discs are nodes, crossings are edges) conductance and number of spanning trees are written as formulas. The weight of a crossing is taken from a page. If no page gives different weights to the crossings of one bundle, the weights q^(n−1), …, q^(1−n) are called a reading. It is checked as a formula in q, without a value, whether q[9][10] is the conductance of such a graph. No graph is searched for that fits.
- **G9, the line alone.** It is checked whether a closed line L without matter changes the force between two charges.

## 2. Answer in short

1. **The owner's sentence on resistance is right, and it is the same law as the chain of returns.** alpha is a resistance, 1/alpha a conductance. Responses add in 1/alpha, and alpha falls with diminishing returns.
2. **Diminishing returns do not give a limit.** With endlessly many equal ticks alpha goes to 0. A positive alpha needs finitely many ticks or ticks that get weaker.
3. **The gears close after the LCM of the degrees, 6 in the Standard Model, but the clock does not, for a state with twist t > 1.** So the LCM is a period and not a last tick.
4. **In length there is a last tick: the electron's length.** Beyond it no charged matter responds. What is missing is the **first** tick.
5. **No number of ticks survives the rules,** so nothing is evaluated and nothing is compared.

## 3. The parallel law and the returns (G6)

n equal strands have the resistance 1/n. The n-th saves 1/(n − 1) − 1/n = 1/(n(n − 1)), so 1/2, 1/6, 1/12, … These savings add up to 1, the whole resistance of the first strand. n parallel strands have n − 1 independent loops.

Let a be the strength without matter and P the response. Out, back, out again:

a − a P a + a P a P a − … = a/(1 + a P) (Lean, `chain_of_returns`, cleared of fractions).

With 1/a = x this is 1/(x + P) (Lean, `returns_are_parallel`). So **the sum of all returns is the parallel law: 1/alpha = 1/alpha₀ + P.** This is also the formula of option R. The sum itself converges only for |aP| < 1; the closed form is the solution of the balance in every case.

If each tick adds the same conductance s > 0, then 1/alpha passes every bound (Lean, `equal_ticks_no_bound`).

## 4. The gears (G1, G2)

Periods from `2027-01-02-two-charged-bodies-and-gears-that-line-up.md`: without the line, all gears stand as before exactly after multiples of N = lcm(d_i) (`tick_order` there). For coprime degrees this is the product, here 2 · 3 = 6. For two gears the product is LCM · GCD.

**A charge has its own period.** The common centre is cyclic of order N = lcm(d, e). For coprime d, e a state with c lines has the character of order **N/gcd(N, c)** (Lean, `charge_period`). In the Standard Model, with one line for hypercharge 1/6:

| Particle | Lines c | Period |
|---|---|---|
| quark doublet | 1 | 6 |
| right up quark | 4 | 3 |
| right down quark | −2 | 3 |
| lepton doublet | −3 | 2 |
| right electron | −6 | **1** |

- The right electron does not move the gears at all. So there is no one period that belongs to "a charge".
- If the line makes up for the gears, every tick is trivial on every state (`tick_trivial` there), and the period is 1 for all.

## 5. Does the response end after a cycle? (G3, G5, G7)

**The clock does not return for a state with twist t > 1.** One turn T multiplies the state by its twist t, apart from the phase of the characters. After a full cycle of the characters the factor t^N > 1 is left (Lean, `cycle_leaves_factor`). So case (c) does not hold for such a state. A state with t = 1 does return. (The sentence "never periodic" on `reeb-thermal-circle` is about the thermal step, which is a second circle and not this clock.)

Two kinds of tick have to be kept apart:

| Tick | Weight of tick k | Case |
|---|---|---|
| a step in **length** (option R) | the same for each step, as long as the charged particle is lighter than the scale of that step | (a), up to the particle's own length |
| a **turn of a closed charged line** | k Q² t^(−k), with t its twist | (b), a finite sum |

**Steps in length.** The response counts Q² and does not see the phase of a character. So it is the same in each cycle. It ends for each particle at its Compton length, and for good at the electron's. This is a true last tick. It is given by the mass and not by the gears. At the short end nothing makes the ticks weaker, and no page names a first one.

**Turns of a closed line.** Here a weight that shrinks does stand in the book, under the premise *closing is turning* (`2027-01-02-the-closed-charged-line.md`). A line with k turns answers with k² Q²/k, so turn k has the weight k Q² t^(−k). The sum is finite without a last tick, for t > 1:
- all turns: Q²/(t^(1/2) − t^(−1/2))²;
- only the turns at which a gear of period p stands as before: p Q²/(t^(p/2) − t^(−p/2))².

This is the interesting case of the question, but it does not fill the gap:
- its tick is a turn and not a factor in length (G5 fails);
- the twist t, the sign and the spin factor are open in that note;
- it was shown there, under the condition named there, that no such sum gives q[9][10].

So no value is given. To use the factor t^(−k) for steps in length would be a factor put in by hand.

## 6. Graphs of braids (G8)

Discs are nodes, crossings are edges. No page found gives the crossings of one bundle different weights. With equal weights w, a bundle of n crossings has the conductance n w. **That [n] is the conductance of n edges with the weights q^(n−1), …, q^(1−n) is a reading.** With it:

| Graph | Conductance | Spanning trees, weighted |
|---|---|---|
| two strands, 9 crossings | [9] | [9] |
| three strands, 10 crossings, 5 and 5 | [5][5]/([5] + [5]) = [5]/2 | [5]² |
| a bundle of 9 in series with a bundle of 10 | [9][10]/([9] + [10]) | **[9][10]** |

- The braid with three strands and 10 crossings has two bundles in series. Its conductance is [5]/2 and **not [10]**. So the 10 of the formula is not the conductance of this graph.
- q[9][10] is not the conductance of any graph in this table. At q = 1 they give 9, 5/2 and 90/19, and the formula gives 90.
- *A product belongs to spanning trees and not to conductance.* For two bundles in series the numbers of trees multiply. This is a remark. It needs two bundles of 9 and 10 on a line, and the factor q is missing.
- Any sum of powers of q with positive whole coefficients is the conductance of *some* set of parallel edges, here of 90. So "there is a graph" selects nothing.

## 7. The line alone (G9)

**No.** A fixed closed line L around two charges a and b gives u^(2n(a+b)) = u^(2na) · u^(2nb). This is one factor for each charge and no joint term. So it does not change the force between them. The reason is that L carries no charge of its own kind: light does not respond to light at this order.

A sum over closed lines with different n would couple a and b. It needs a weight for each n, and I found none on a page. So the response needs charged matter.

## 8. Verdict

| Question | Answer |
|---|---|
| Diminishing returns | **yes**, exactly the parallel law, and the same as the sum of returns |
| Product or LCM | the same, 6, for coprime degrees |
| Is it the last tick? | **no**: the clock goes on after the cycle, for a state with twist t > 1 |
| Is there a last tick? | **yes, in length**: the electron's length. The first tick is missing |
| A weight that shrinks with k | only for turns of a closed line, and not for steps in length |
| 9 and 10 as conductances of the two braids | 9 yes as a reading, 10 **no** |

**alpha is not derived.** The gap is now one sentence: *the book does not say at which length the first tick is.*

## 9. Checks and scope

- Lean: `QOU/Electromagnetism/LastTick.lean`, five exact steps, no `sorry`, no measured value.
- By script, exact: the table of periods, and the conductance [5]/2 at q = 3/2. By hand: the sums over turns and the trees.
- The search for weights of crossings was a text search on the main pages.
- No value of alpha was computed or compared in this note.
