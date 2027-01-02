# A charge on a row of strands, and what a strength would be

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.

Owner, verbatim, relayed by the swarm manager: "try". The two questions are the manager's: one rule for all strands, and why the number should be a strength.

## 1. Rules, fixed before the checks

Known before the rules: the manager's formulas, and by hand that 1 - [n-1]/(q[n]) = q^(n-1)/[n].

- **T1.** One relation for all quarks in the two symmetric sectors. "Links with a common V letter and links with a common W letter in one chain" holds only if one copy of the representation (8,1) has its states p_i from the V sector for some i and from the W sector for others.
- **T2.** p_i(n) counts as a probability only if it is a squared length in a positive form that the crossings respect. Say for which q.
- **T3.** The product p_1(9) p_10(10) counts as a probability only if a process is named whose steps have these probabilities. Name what the process leaves free.
- **T4.** "The charge passes to one more strand" must be computed without naming the first strand. If the number is another one, say so.
- **T5.** Is the symmetric state the vacuum, and is the added strand the photon, by a page? Compare with the entry of the photon operator with the same product, with its power of q and its sign.
- **T6.** State the ordinary definition of the coupling, and whether a probability has its normalisation. No numbers.
- **T7.** Direction: does a page decide first to last or last to first.
- **T8.** Count the choices.

A later question of the manager, without a rule before the check: does the step 1/(q[2N−1][2N]) hold for every number N of letters? It is answered in section 7. Another later question, also without a rule before: is the response of the chain anywhere the response between two charges at a distance, and with which factor? Section 6a.

## 2. Answer

1. **The probability picture is right as mathematics.** For real q the number 1/(q[n][n+1]) is exactly the probability that one charge was on the first of n strands and passes to an added one.
2. **It is not yet "the charge passes to one more strand".** That probability, from any strand, is another number: q^-n/[n+1]. One must ask for the first strand.
3. **No page makes this number a strength.** The state is not the vacuum, the added strand is not the photon, and the ordinary coupling is not a probability.
4. **One chain cannot use the letters of V at one link and those of W at the next.** All links must have the same mixture.
5. **The formula for N letters fails for V alone and for W alone.** It needs N = 0 or 1 mod 4. Five letters are allowed, two and three are not.
6. Not a derivation. The count is not smaller.

| Rule | Result |
|---|---|
| T1, one relation in both symmetric sectors | **holds**; links of both kinds in one chain: **fails** |
| T2, probability | **holds** for real q ≠ 0 |
| T3, the product | **holds** with a named process |
| T4, without the first strand | **another number** |
| T5, vacuum and photon | **fails** |
| T6, normalisation | **fails**, no page gives it |
| T7, direction | not decided |
| N letters | **fails** for N = 2, 3, 6, 7 |

## 3. One relation, and mixed chains (T1)

*One relation.* Two quarks cross by g_V g_W, scaled to q² on equal quarks. If all colours are symmetric, g_W is the number q and the relation (S − q²)(S + 1) = 0 holds; the same if all weak letters are symmetric. Both sectors are kept by all crossings, so the relation holds on their sum too. So n quarks carry H_n(q²) there. This uses that V and W are coherent.

*What the sectors are.* In the first one the colours of nine quarks are all symmetric. This is not a state without colour. So these nine quarks are not a free body.

*Mixed chains.* Each sector has one copy of the representation (n−1, 1), and both copies are the same. Let the state of link i be a_i times the V state plus b_i times the W state. The crossing at a neighbouring link must give back a multiple of its own state. This forces a_i b_j = a_j b_i (exact; **Lean** `same_mixture`). So all links have the same mixture, and "a common V letter here, a common W letter there" is not one chain. This closes the way from the eight quark curves to H_9(q²) for links from these two symmetric sectors. (Nine quarks with one common letter of V do carry H_9(q²), on their colours.)

## 4. The probabilities (T2, T3, T4)

Exact: `charge_on_strands.py`. **Lean**: `QOU/Electromagnetism/ChargeOnStrands.lean`.

In a fitting basis the crossing of like strands is a symmetric matrix. For real q its two parts are then orthogonal. The symmetric state of n strands with one charge has the amplitudes q^(1−i) for one of the two choices of the odd letter (for the other see section 6), and the charge is on strand i with the probability

> p_i(n) = q^(n+1−2i)/[n].

For q on the unit circle these are not positive numbers, and the picture is lost. These are also the weights of the quantum trace of *one* strand with n letters. Here n counts strands, and so this is not the trace of the book.

*The process.* Add a strand. In the new symmetric state the old strands have the old probabilities, times the probability that the charge is not on the new strand (`conditional`). So one can read the step as: **with probability p_(n+1)(n+1) = q^-n/[n+1] the charge passes to the new strand, wherever it was; otherwise nothing changes.** It is the only process in which the charge never moves between old strands. In it the product is a probability:

> charge was on strand 1, and passes: p_1(n) p_(n+1)(n+1) = 1/(q[n][n+1]) (`first_passes`),

and this is what strand 1 loses (`first_loses`). So it is both the product and the difference. The process is the only one of its kind, since the two symmetric states fix its rate for every old strand. There is also a reading without a process: the row with an uncharged strand added is found *not* in the new symmetric state with exactly the probability q^-n/[n+1] (independent reader, n = 2, 5, 9).

*Without the first strand.* The probability that the charge passes at all is q^-n/[n+1], for n = 9 it is **1/(q^9 [10])**. From strand i it is q^(1−2i)/([n][n+1]). So [9] comes in only because one strand is singled out, and the factor q^-1 only because it is the first one, farthest from the new strand.

*One charge.* With two charges on the row the loss of strand 1 is another expression. So exactly one charge is a choice too.

*This is the response of the notes before.* 1 − [n−1]/(q[n]) = p_1(n). The form of the action on states with one different letter, and the probabilities in the symmetric state, belong to the same crossing and the same block. They are the parts with the factors −1 and q². What is new: the probabilities do not depend on the scale of the crossing. So in this reading the scale is no longer a choice, and the factor 1/q comes from the place.

*The two quantities side by side.*

| | Depends on the scale of the crossing | For bound strands, s^5 = q^-1 | What is still chosen |
|---|---|---|---|
| Response, the inverse of A | yes | q^(1/5)/([9][10]) | the scale |
| Share, or the probability | no | **1/(q[9][10])** or q/([9][10]) | the direction |

Does the owner's premise single out one of them? It says that the strands are bound and cross in a chain. It does not say what is read from the chain. So it singles out neither. What one can say: the share and the probability are the quantities that do not change when the crossing is scaled, and the coherence of V and W is also a statement without the scale (only the ratios agree). That is a reason to look at them first, and not a derivation.

## 5. Vacuum and photon (T5)

- *Vacuum.* In the book the vacuum is the unit object, without strands. The symmetric state of nine strands is not that. Also, strands of matter are odd on the page `prop:even-strand-generation`, and a pair of them is antisymmetric. Nine odd strands with two letters have no antisymmetric state at all. So the symmetric state needs its own reason.
- *The added strand* is a like strand, V or W. The photon is neutral and is no such strand. The photon of the book lives on three strands.
- *The entry of the photon's dual operator* is (−1)^(n−1)/([n][n+1]) (`2027-01-02-the-dual-of-the-photon-trace.md`). It has the same product and no q. Its relation to the probabilities is simple: the projection to the symmetric state has the entry 1/[n] from the first strand to the last one. So up to the sign the entry is a product of two such **amplitudes**, 1/[n] and 1/[n+1]. The step above is a product of two **probabilities**. So they are not the same number, and the q is the difference between them.

## 6. The normalisation (T6, T7)

The ordinary coupling is defined by the force: two unit charges at distance r have the energy αħc/r, that is α = e²/(4πε₀ħc). It is not the probability of an event. In the probability of a process α comes with factors such as 1/π and with a logarithm of the lengths. So "α is the probability that the charge passes to one more strand" is a new definition. It would have to show that the force between two charges follows with the factor 1 and not with 4π or 1/π. No page does this.

*Direction.* If the odd letter is the other one of the two letters of V, the probabilities run the other way: q^(i−1) in place of q^(1−i) for the amplitudes (exact). So "one charge among neutral strands" and "one neutral among charged" have opposite directions. Together with the end at which the strand is added this is one yes/no. I found no page that decides it.

## 6a. Is there a distance?

**No page found connects the chain to a distance.** The places that come near:

- *The chain itself.* Its response between the first curve and the curve j+1, made symmetric by the scale of the curves, is [m−j]/(q[m+1]) for m curves (exact). For q = 1 it falls along a straight line, as in a row of resistors, and for q > 1 about as q^-j. It never falls as 1/r. The distance along the chain is a number of curves, and no page gives a curve a length between charges.
- *The lattice.* `prop:fcc-charge-pair-energy` proves that the response G between two places falls as 3/(2π|v|). This is a real Coulomb law. But its strength s is put in: `rem:fcc-discrete-poisson-coulomb` takes s = (2π/3)αħc/a, so that Coulomb's law comes out.
- *The network of the line* (`2027-01-02-light-as-a-network-of-the-line.md`, section 3) has two charges at rest with the cost 2aQ₁Q₂/(4πr) for each tick. The cost a of an edge is free there.
- `2027-01-02-where-a-length-enters.md` found no length for the charge line either.

*The factor.* Suppose one puts in the missing statement: **the response of the chain is the resistance ρ of one edge of a network in space.** Let light go one unit of length per tick. Then the strength of the force is not ρ:

| Network | Strength |
|---|---|
| cubic, unit = edge | ρ/(4π) |
| face-centred cubic, unit = the lattice unit of the page | ρ/(8π) |

(By hand, from the law at long distance; for the second row 12 edges meet at each place, and (ρ/12) · 3/(2π|v|) = ρ/(8π|v|).) So the factor is not 1, and it depends on the lattice and on how far light goes in one tick. In a network this speed follows from its electric and magnetic costs, so it is not free once these are given. To get the factor 1 one must say instead: **the response of the chain is the coefficient of ħc/r itself, for two unit charges far apart.** This is the definition of the coupling put on the chain. No page says it or gives a reason for it.

**The one missing statement in short:** why is the number read from the chain the coefficient of ħc/r between two unit charges, and not, for instance, the resistance of an edge, which brings 1/(4π) or 1/(8π)?

## 7. N letters

The arrows of N ≥ 3 letters span 2(N−1) dimensions. Is there a chain of 2N−2 of them, which would give 2N−1 strands and the step 1/(q[2N−1][2N])? Exact search, complete for each N (`letters_chain.py`, `letters_arf.py`):

| N | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|
| chain of 2N−2 arrows | no | no | yes | **yes** | no | no | yes |

*Why.* Modulo 2 there is a quadratic form that is 1 on every arrow: Q = Σ x_a y_a + Σ x_a, for tails x and heads y. On the part with y = 0 and Σx = 0 the form is zero. This part has the dimension N−1, half of the whole, so the Arf invariant is 0 for every N ≥ 3 (independent reader). A chain of 2N−2 curves has determinant 1, so it spans everything. With Q = 1 on each curve it has Arf invariant 0 only if 2N−1 is 1 or 7 modulo 8, that is **N = 0 or 1 modulo 4** (criterion of Levine, from memory; counted for N = 2 to 8). So for N = 2 or 3 modulo 4 there is no such chain. For N = 2 the two arrows do not meet. That a chain exists for every N = 0 or 1 modulo 4 is not shown.

*What it means.* The formula does not give [3][4] for V alone and [5][6] for W alone. For two letters the two arrows do not meet at all. For five letters it holds, and no longer chain of arrows exists. (For four letters there is one of seven arrows, so there the number of curves is not fixed by the letters.) "Five letters in all" then gives genus 4, eight curves and nine strands, **if** the loops are given by the arrows and there is a chain that reaches all loops. So the first choice can be weaker: not "Bring's surface", but "a surface whose loops are the arrows of the five letters". It is still one choice. Why there should be 2N−1 *like strands* I do not see. It is the number of curves in the chain plus one and nothing more.

## 8. Choices (T8)

1. The loops of the surface are the arrows of the five letters.
2. Every loop is reached (the owner's principle).
3. The curves are crossings of like coherent strands (the owner's premise).
4. One charge.
5. The symmetric state.
6. The charge is at first on the strand farthest from the new one.
7. Which end, or which of the two letters is the charge.
8. The step adds a tenth strand.
9. This probability, and not the amplitude, is the coefficient of ħc/r. (The amplitudes of section 5 give 1/([9][10]) without q.)

**Nine**, and **ten** if the curves are taken literally as curves between V and W: these are crossings of like strands only if Z replaces S0. This is the same count as in the note before. The scale of the crossing is gone, and the symmetric state has come. Number 9 is the large one, and it has now a clear form: show that the force between two charges is this probability, with the factor 1.

## 9. Literature

On the pages: `def:coherent-strands`, `prop:strength-of-the-line`, `prop:even-strand-generation`, and the notes named above. From memory and not read here: Jones-Wenzl projectors (Wenzl; Frenkel and Khovanov); the Burau representation (Burau, Squier); the Arf invariant of a Seifert form and the determinant modulo 8 (Arf, Levine). The symmetric state with one odd letter is the one-magnon state of the quantum-group spin chain (Pasquier and Saleur), also from memory.

## 10. Limits

q is real in sections 4 to 6. The statements about the pages are from reading them, and "no page" means that I found none. The target was known. No measured value was used.
