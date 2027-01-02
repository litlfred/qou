# Light as a network of the charge line: mesh loops, pair loops and the start value

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text.
Second part of `2027-01-02-vacuum-loop-on-the-line.md` (#22955).
Owner, 2027-01-02, relayed by the swarm manager: *"what about lookign at dual electric networks... for exmaple for simplest interaction on L? single loop by phtoton"*; *"does an edge cost exactly one twist of L per tick"*; *"2-double loop?"*; *"D^4 high order corrections... using full twist?"*; *"keep pushing on the screening from V and W pairs. check V+W*"*; *"dual strands are the parrallel.."*; *"back to the gears....need something in mutliples of that"*.

## 1. Rules, fixed before the results are written

*Known to me beforehand:* the manager's own computations in the messages with these quotes, and the two values of the start. I had sketched the algebra of D1, D3 and D5 in my head before writing these rules. No number had been computed.

- **D1. Network.** Every edge carries a whole charge `n`, charges balance at every corner, and the weight of an edge is `U^(−n²)`. I ask whether the law of parallel paths is exact or holds only for real currents, and whether a phase is still needed.
- **D2. Identification.** "An edge with charge `n` is the strand `L^n`" and "it costs one inverse turn" are each marked *on a page* or *new*.
- **D3. Number of loops.** What gluing two tetrahedra along a face does to loops on both sides is worked out for framing 0 and for framing −1.
- **D4. Moves.** I ask for *all* positive weights of a face, not only the Gaussian one, whether a weight that sees the charge can survive the move from 2 to 3 tetrahedra.
- **D5. Pair loops.** The weight of a pair is left as a symbol `w`. I ask for the sign, the dependence on `Q`, whether the parallel law is exact, and whether any page fixes `w`. A textbook coefficient is named as such.
- **D6. Carriers of V.** They are counted or left out by what the pages say, not by the result.
- **D7. Gears.** A rule "only after N ticks" counts only if a page or a ruling states it for pair loops. Its effect is computed for a general N.
- **D8. Start value.** It is given as a formula with all its choices. One comparison with the measured value, at the end, and only for the *direction* in which screening moves it. No length, number of loops or number of turns is solved for.
- **D9.** Each step: *proved*, *by hand*, *chosen*, *open* or *refuted*.

## 2. Result in short

1. **The network picture is the better one, and it settles the sign.** An edge that carries charge has a cost. Loops of `L` only share the charge among more paths, so they lower the cost. That is the law of parallel resistors, and it agrees with the refutation in #22955.
2. **No phase is needed.** It was the first of the five choices there. It is replaced by "charge balances at every corner".
3. **The cost itself is still chosen:** one inverse turn for each edge and tick. No page says it, and the clock of the book does not.
4. **The number of turns cannot come from the move 2 → 3.** No weight on the faces that sees the charge survives that move, Gaussian or not. So the term of fourth order has no fixed weight from there either. Weights on tetrahedra, edges or corners are not covered.
5. **Pairs of matter do act as a parallel path, with a strength proportional to `Q²`,** if their weight is positive. But only to second order, and their weight `w` is on no page.
6. **The book gives no screening number.** With the assumed actions of the Standard Model the logarithm has the textbook coefficient, and that is an input.
7. **On the book's own lattice, with one turn per face, the start of light alone already lies above the measured `1/α`.** Screening only raises it. So that combination is excluded, under the premises of section 9. With another number of turns it is not. Two numbers stay free: the turns per face and the length of an edge.

| step | verdict |
|---|---|
| loops of `L` lower the cost (sign) | proved by hand, and in #22955 |
| a phase is needed | refuted for the network |
| edge with charge `n` is `L^n` | new identification |
| one inverse turn per edge and tick | chosen |
| number of loops | fixed for framing 0; not for the cost |
| a charge-seeing weight kept by the move 2 → 3 | refuted for weights on faces, by hand |
| pair loops go as `Q²` | by hand, second order |
| size of the pair term, edge length | open, no page |
| carriers of `V` | must be counted if the action of the weak field is used |
| start value on the star lattice, one turn per face | excluded for light alone, under named premises; with the fifth component not decided |

## 3. The network (D1, D2)

**Set-up.** Let `a = c ln q`, so the weight of an edge with charge `n` is `e^(−a n²)`. Charges balance at every corner. The sum goes over all charges on the edges. With quarks the charges are `n = k/3` with `k` whole. I write the formulas of this section for whole `n`, which is enough without quarks. With thirds, the step of a loop is 1/3, and the correction below depends on `3n r₁/(r₁+r₂)` modulo 1.

**What loops do.** Any two ways to spread the same outer charges differ by loop charges on the independent cycles. So the sum over the edges *is* the sum over the mesh loops. Nothing is left to add, and these loops must not be counted again as a correction.

**The parallel law.** Take one edge with charge `n`, resistance `r₁`, and a loop with charge `m` that returns by a path of resistance `r₂`. The cost is `r₁(n − m)² + r₂ m²`.
- *For real `m`* the minimum is `n² r₁r₂/(r₁ + r₂)`. The manager's computation is right.
- *For whole `m`* there is a correction. The cost is `n² r₁r₂/(r₁+r₂) + (r₁+r₂)(m − n r₁/(r₁+r₂))²`. So the sum over `m` is the parallel law times a theta sum that depends on `n r₁/(r₁+r₂)` modulo 1. For `r₁ = r₂` it has one value for even `n` and another for odd `n`.
- So the parallel law is exact only when `n r₁/(r₁+r₂)` is whole. The case `r₂ = 0`, the loop of framing −1, is one: the charge's own cost `U^(−n²)` is cancelled by `U^(+n²)`. When `a` is small the correction is exponentially small in `1/a`.

**The sign.** So `U^(+n²)` is a gain of the vacuum against the cost of the charge itself. This is consistent. But it moves the question: the cost `U^(−n²)` of the edge is now the premise. It needs the *inverse* turn, and the page on the clock says that the direction of time is separate data.

**No phase.** If the field is integrated out, balance at the corners is all that remains of it. So the field and its phase are a way to write the balance. Balance itself has a reason in the book: between `L^n` and `L^m` with `n ≠ m` there is no map. This uses that an edge with charge `n` is the strand `L^n`.

**Is that on a page?** No. `def:electrical-network` has a conductance for each edge and no charge on it. I searched the chapters on networks and on braids for edges that carry a strand or a charge. So D2 is *new* in both halves. `bound-to-a-line` speaks about crossings and not about edges.

**What the edges alone give.** With one layer of edges per tick, two charges at rest have the cost `2a Q₁Q₂/(4πr)` per tick on a cubic lattice, at long distance. So the law of Coulomb needs only the edges. Light that moves needs more: a cost `a_s` for the change of the charges from tick to tick, the faces in space. The strength is then `α = √(a a_s)/2π`, and the speed of light is `√(a/a_s)` edges per tick: the more the faces in space cost, the slower is light. So "the same weight in space and time" is two statements at once: one edge per tick for light, and the same number of turns. The lattice page has this step as a free number.

## 4. One loop or two (D3)

An inner face lies between two tetrahedra.
- *Framing 0.* Two parallel loops, each summed over all charges, are the same as one loop times a constant, because the first already removes everything that the second can see. So they fuse. In a state sum a face has one label, and it is summed once.
- *Framing −1.* Each loop gives `U^(n²)`, so two give `U^(2n²)`. They add. A loop and its mirror cancel (formally).

So the gluing fixes the number of *labels*: one for each face. It does not fix the *weight* of the face. Two halves, one from each side, can be any two numbers with the same product. The question "one loop or two" is the question "how many turns", and no page answers it.

## 5. The move 2 → 3 and the fourth order (D4)

**The term.** The note on the weight of `D⁴` has the face term `b(2 − 2cos φ)` with `b` free. The form of Villain with the cost `a` agrees with it to second order in `φ` for `b = 1/(4a)`. So `b` and the number of turns are the same unknown. The twisted operator carries the phase of the new edge, and no turn of `L` on the charge. So `b = 1/(4c ln q)` would be a choice.

**Does a weight that depends on the charge escape the move?** Not if it sits on the faces.

*Claim.* Let the weights sit on the faces, each depending only on the flux through its own face. Let the outer faces have weights that are nowhere zero. If gluing 2 → 3, with the phase of the new edge summed over, changes the total only by a constant, then the weight `W` of the inner face is constant.

*Proof.* Before the move the inner face `012` has the flux `φ`. After it the three new faces have the fluxes `φ_i + z`. Here `z` is the phase of the new edge, and `φ_i` comes from the two edges that join the corner `i` to the two tips. After the sum over `z` only the differences `φ_i − φ_j` are left. The flux `φ` does not occur, and it is independent of them. The outer faces are the same before and after, and cancel. So `W(φ)` is a constant. ∎

(This shorter proof is the second reader's. It needs no positive charge parts and no equal weights.)

**In four dimensions,** where light lives, the move is 2 → 4. There is no inner face before it, so the argument is another one. Let all faces have the same real weight `W > 0`, with charge parts `ŵ(m)`. The sum over `z` of four factors must be constant. Its charge parts are `ŵ(m₀)ŵ(m₁)ŵ(m₂)ŵ(m₃)` with sum of the `m` zero. Take `(m, −m, 0, 0)`: `ŵ(m)² ŵ(0)² = 0`, and `ŵ(0) > 0`. So again `ŵ(m) = 0` for all `m ≠ 0`.

**Not covered:** weights on tetrahedra, edges or corners that see the charges. The result is about weights on faces only.

So the earlier result is not an accident of the fourth order. A cost of the charge on the faces always breaks the move. The theories that keep it have no strength, as in the chain of loops with framing 0.

## 6. Pairs of matter (D5)

**One edge with one pair.** The edge has charge `n`. A pair, a strand of charge `Q` and its dual, may run beside it, in either direction. The flux on the edge is then `n ∓ Q`. Let `w` collect everything that does not depend on `n`: the cost of the two strands, the sign of the loop, and `U^(−Q²)`. The sum is

`e^(−a n²) (1 + w (e^(2aQn) + e^(−2aQn)))`.

- **Sign.** For `w > 0` the cost of charge goes down. So pairs screen. For `−1/2 < w < 0` they do the opposite. The sign of a fermion loop is part of `w`, and no page fixes it for such a loop.
- **Size.** To second order in `n` the cost `a` becomes `a'` with `1/a' = 1/a + 4Q² · w/(1 + 2w) + …`. This is for small `2a|Qn|` and `w > −1/2`; at `w = −1/2` the sum for `n = 0` vanishes. So the pair is a parallel path, and its conductance goes as `Q²`. Here the owner's picture holds.
- **Not exact.** A parallel resistor would need a flux of any size on the pair path. A pair carries `Q` once. For large `n` the cost becomes `a(|n| − |Q|)²` plus a constant, and not a smaller multiple of `n²`. So the parallel law is the linear response only.
- **Which part of the turn belongs where.** The whole turn of the matter strand can enter only `w`, so it says how many pairs there are. How they answer depends on `Q` alone.

**Does the book give `w`?** No.
- The turn of `X` and of its dual are equal. If each strand of a pair cost its own inverse turn per tick, `w` would be fixed. That is the premise of section 3 again, now for matter. No page states it.
- It would not be enough. One needs the cost of a step in space, and the sign of the loop.
- It would also not be small. With the turn `q^(9/5)` a step costs the factor `q^(−9/5) ≈ 0.83`. On a cubic lattice in four dimensions a path has 8 directions, and the plain sum over paths converges only below 1/8. So this premise, read naively, gives no finite sum.

**Logarithm or constant?** Loops much shorter than the distance give a constant. Loops of all sizes up to a length `ξ` give a logarithm up to `ξ`. So there is a logarithm only if matter is light compared with one over the edge length. In the book the mass of the matter on the lattice is an input.

**The electric part of a turn.** The turn on `V_y` is one number, `q^(9/5)`, for both letters. So it is the same for the electron and the neutrino (Lean on main, `blind_to_weights`). The electric part `q^(3/4 · Q²)` is therefore not a part of the turn `T`. It is the part of the *crossing* along `Q`, after the vacuum has chosen its direction, and keeping only that part is the reading "at long distance".

## 7. V + W* and the common factor

**Is `c` always one over the sum of squares?** Yes, for any degrees, under the premise of one scale and if the charges of all letters add up to 0, and it is a statement about projection. Under these premises the exponent of a crossing is the plain product of the weights on the letters (the term `−1/N` for each pair of letters drops out because the sum is 0), and the charge of a state is its product with `Q`. The part along `Q` is then `Q_A Q_B/(Q, Q)`, with `(Q, Q) = ∑ Q_i²` over all letters. So `c = 1/∑ Q_i²`. For the charges `1, 0, −1/3, −1/3, −1/3` it is `3/4`. The norm is on main (`norm_of_charge`).

**Matter has the same factor.** The sum of `Q²` over all exterior states of `N` letters with total charge 0 is `2^(N−2) ∑ Q_i²` (Lean on main, `sum_sq_exterior`), and half of it on the even part if `N` is odd. For `N = 5` it is `4t` with `t = ∑ Q_i²`. So on a cubic lattice with the choices of section 9

`1/α(ℓ) = t · [ 2π/ln q + (4g/3π) · ln(ℓ/edge) ]`, matter pairs alone, `g` generations.

The common factor `t` is not a coincidence. Both terms measure `Q` with the one form on the letters. It also means that the charges say nothing about the ratio of the two terms. The coefficient `1/3π` for each two-component state is textbook. It follows from the fermion action that N64 assumes, and not from S0 to S2.

## 8. The carriers of V, and the gears (D6, D7)

**Carriers.** The axioms S0 to S2 contain no dynamics, so they give neither the size nor the sign of the contribution.
- The pages do say that `V` acts on itself: its force on itself is not zero. Among its carriers are two with the charges ±1.
- If the weak action of row 2 of the Standard-Model table is used, the textbook sign follows, and it is opposite to that of matter. Leaving it out while using the fermion action of row 3 would be a choice by the result.
- A loop with positive weights always screens (#22955). So the opposite sign can only come from weights that are not all positive, here from the spin of the carriers.

**Sum of all charged fields.** With matter, carriers and one Higgs doublet the slope of `1/α` in the logarithm of the length is `11/6π` above the weak scale (`2027-01-02-strength-at-a-length.md`, textbook). It is positive. So the sum still raises `1/α` with the length, although the weak part alone falls.

**Gears.** I found no rule by which a pair may answer only after a common number of ticks. The owner's card "Only the ticks line up" is about the meeting of two charged bodies, and its text says "Nothing is added to the book". It is not about pair loops. So a rule with 5, 12 or 60 would be new.

*What it would do, for a general N:* the logarithm is the sum of `1/s` over loop lengths `s`. Keeping only multiples of `N` leaves `1/N` of it. So such a rule divides the slope by `N`. I do not evaluate it.

## 9. The start value (D8)

Let `X = 2π/(c ln q)` and let `f` be the number of inverse turns per face.

| lattice | `1/α` at one edge length |
|---|---|
| hypercubic | `X/f` |
| star lattice, photon alone | `√5 · X/f` |
| star lattice, with the fifth component left without a mass | `(4/√5) · X/f` |

The factors for the star lattice are from `2027-01-02-two-draft-texts-on-alpha.md` and `2026-12-26-form-of-the-coulomb-term.md`. I did not recompute them.

**Choices in it:**
1. edges carry strands `L^n` and charge balances;
2. `f` inverse turns per face;
3. the charge is the electric one, with the premise of one scale and the reading "long distance";
4. the lattice;
5. the same weight in space and in time.

So there is no single start value.

**The one comparison.** Take `f = 1` on the star lattice, the lattice of the book.
- *Light alone:* the start `√5 · X` is larger than the measured `1/α` at long distance. By section 8 the charged fields raise it further. So this is **excluded**, under choices 1, 3, 4 and 5 and two more premises: the charged fields are exactly those of the Standard Model, with textbook slopes at leading order; and `1/α` of the lattice at one edge is taken as `1/α` of the continuum at that length. The constant between the two is not computed.
- *With the fifth component kept:* **not decided by this.** The value is the sum of light and a second field without mass, and the textbook slope is for light only. The part of light is excluded as above. The total could reach the measured value only if the fifth part grows.

On the cubic lattice `f = 1` is not excluded by the direction, and there the edge length decides.

**Does a page give `f` on the star lattice?** I found none: not by the area of a face, not by its ten or five-fold symmetry. By section 5 no move 2 → 3 with weights on the faces can give it. **So two numbers stay free: `f`, and the length of an edge.**

**Length.** No page gives the length of an edge (`2027-01-02-strength-at-a-length.md`, section 2).

## 10. What was checked

- By hand: everything new here. A second reader redid the computations and corrected the speed of light, the scope of section 5 and the exclusion in section 9. Three steps were also checked with decimal numbers, as a sanity check only: the even/odd pattern of section 3, the second order of section 6, and that a Gaussian weight is not kept by the move of section 5. The Lean of the network statements is the work of another session, and I do not cite files that I have not seen.
- The resistances that the manager gave for planar duality were checked with the sum rule of Foster: two joined tetrahedra `3 · 2/5 + 6 · 7/15 = 4`, and the prism `3 · 3/5 + 6 · 8/15 = 5`, as five and six corners demand. Each pair of dual edges adds up to 1.
- Not shown: that no principle can fix `f`. Shown is that balance, gluing, the clock and the moves with weights on faces do not.

## Literature

- J. Villain, J. Phys. France 36 (1975) 581–590. T. Banks, R. Myerson and J. Kogut, *Phase transitions in Abelian lattice gauge theories*, Nucl. Phys. B 129 (1977) 493–510: the same theory in terms of charges and loops. Both from memory.
- R. M. Foster (1949), the sum rule for resistances, from memory.
