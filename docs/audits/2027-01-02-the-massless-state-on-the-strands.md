# The massless state on the row of strands

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text. No comparison with the measured coupling.

The questions are the swarm manager's, after the note of another session, `2027-01-02-fsc-phase4-bridge-synthesis.md` (#23027): the form A = V + q²V^T is the square of an odd operator D between n curves and n+1 strands, and D has one massless state on the strands.

## 1. Rules, fixed before the checks

Known before: the factorisation and its massless state (#23027), and that the weights of this state are q^(N+1−2i)/[N].

- **M1.** "Forced, given A" holds only if every D in which curve j touches only the strands j and j+1, and whose square is A, gives the same weights. All such D are to be found.
- **M2.** Say whether the massless state is a new state or the symmetric state with one charge. A choice falls only if it follows from something already chosen.
- **M3.** D is "a part of the book's Dirac operator" only if a page has it as a restriction, a quotient or a case. The same shape is not enough.
- **M4.** The state is light only if it has the charge, the letters and the place that the pages give to light.
- **M5.** A strength is "read at the end" only if a page or a known law gives the rule. Say if the rule gives the weight, or a change of the weight, and which factor.
- **M6.** For obstruction (i) of their part 4B: name the premise it uses, and what is left without it.

## 2. Answer

1. **The massless state is not a new state. It is the symmetric state with one charge.** So the number 1/(q[9][10]) is the same as before. What is new is a reason for "symmetric": it is the state that costs no action.
2. **D is not fixed by A.** If all curves are alike there are exactly two D, and they are the two directions: 1/(q[9][10]) and q/([9][10]). So D does not decide the direction either.
3. D has the shape of the book's odd Dirac operator. It is not a part of its twisted Dirac operator.
4. **The state is matter, not light:** it has one odd letter on a row of strands.
5. A strength that is read from a state at an edge is a *weight* times an unknown factor. It is not the *change* of a weight.
6. **The count stays nine, or ten.** One choice gets a better reason.

| Rule | Result |
|---|---|
| M1, forced, given A | **fails**: one free number; two cases if all curves are alike |
| M2, a new state | **no**, the symmetric state with one charge |
| M3, part of the book's twisted Dirac operator | **fails**, same shape as the general definition |
| M4, light | **fails** |
| M5, a rule for the strength | **no page found**; the known law gives the weight |
| M6, their obstruction at q = 1 | rests on the clock and on a rate f with f ln q → 0 |

## 3. All such D (M1)

Exact: `massless_row.py`. **Lean**: `QOU/Electromagnetism/MasslessRow.lean`.

Let curve j touch the strands j and j+1, and let D² on the curves be A, up to the scale of single curves. The action 1 + t of a curve is then split into a part a_j on its first strand and b_j on its second one:

> a_j + b_j = 1 + t, and b_j a_(j+1) = t.

So **a_1 is free**, and it fixes all the others (`next_curve`). Each choice gives a D with one massless state for one charge. On the strands each gives crossings that obey the Hecke relations. The weight of the massless state on the end strand is

> 1 − a_1 R, with R the response at the end (for every n: the projection to the massless state is 1 − x₊A^-1x₋, and its first entry is 1 − a_1 R; also exact for n = 2 to 6).

This explains how the share and the response of the earlier notes are related: **the share is a_1 times the response.**

*If all curves are alike*, then (a − 1)(a − t) = 0 (`uniform_two`), so a = 1 or a = t. The first gives the step 1/(q[9][10]), the second q/([9][10]). "All alike" has a reason: coherent like strands have the same crossing at every place. So the premise of the owner leaves exactly two, and they are the two directions. D in #23027 is the first one.

## 4. The state (M2)

On the strand side, D² = Σ (t − S_i), the sum over the neighbours, with S_i the crossing of the strands i and i+1 (exact). So a state is massless when every crossing gives t on it, and this is the symmetric state. For real q the matrices are symmetric in a fitting basis and t − S_i is never negative. So the symmetric state is **the state of least action** of this D².

- *What is gained.* "The symmetric state" was a choice. It now follows from the owner's principle of least action, if D² is the action on the strands. That is the same form A, seen from the strands. So this is an exchange: a new premise, "the action on the strands is D²", for the choice of the state.
- *An open point.* On the page `prop:even-strand-generation` the strands of matter are odd. Then the crossing has a further sign, and least action would give the antisymmetric state. So the statement needs the crossing without that sign.
- *What is not gained.* "One charge" stays a choice. On the full row of N strands with two letters there are N+1 massless states, one for each number of charges (exact for N = 4). They all have action 0. So "exactly one massless state" holds only after the number of charges is set to one. #23027 works in this part from the start.

On the page `prop:colour-ladder-massive-kenyon-chain` the balanced form of A stands as a chain with a mass, [2] − 2 (pointed out by another session). So the *curves* have a mass for q ≠ 1, and only the one state on the strands has none.

## 5. The book's Dirac operators (M3)

- `def:odd-dirac-operator` defines D for *every* pair of maps x₊, x₋. So D here is a case of it, as any pair is. The definition does not choose the pair.
- `def:categorical-dirac-operator` is q^-1N + (1 − q^-1)P on a Hopf object, with a connection. It has no curves and strands, and does not exchange two spaces. I found no restriction or quotient of it that gives D.
- `prop:braiding-dirac-twist-defect` has the crossing itself as x₊. Its square is the full turn and not the sum of the t − S_i.
- `prop:koszul-dirac` comes nearest. It acts on rows of N Hecke strands, and its square is the *number* ⟨N⟩, which is [N] up to a power. So its denominators are [9] and [10] for nine and ten strands. But its square is one number on the whole row, and A is not.

So one link to the pages is real: D² on the strands is built from the crossings of the book. The name "Dirac" adds nothing to this so far.

## 6. Light or matter (M4)

Against light:

- The state has one odd letter on a row of like strands. For V this is a charge. Light has no charge and no letters.
- Light in the book is the whole with no charge. The row without an odd letter is massless as well, but there is no charge on it, so there is nothing to be found on the end strand.
- "Massless" means here D = 0 on a row of nine strands. It does not say that something moves with the speed of light. There is no space in D.
- There is one such state because there is one strand more than curves. This holds for every such row, and has nothing to do with light.

For light speaks only the word *massless* and the number one.

## 7. What reads a strength (M5)

There is a known law of this kind. If a field lives in a further direction and has a massless state there, then its coupling squared at an edge is the coupling squared of the whole times the **weight of the massless state at the edge** (known from models with an extra dimension, from memory). Also the contact energy in an atom goes with the weight of the electron at the nucleus. On the pages I found no rule that reads the electric strength in this way.

With such a law the strength would be p(9) or p(10) times an unknown strength of the whole:

- it is the weight, and not the change of the weight when a strand is added;
- the factor is not 1 but the strength of the whole.

The weights are q^8/[9] and q^9/[10] at one end, or q^-8/[9] and q^-9/[10] at the other. None of them is the formula. So this law does not help. It would also be the coupling of the massless state, and that state is not light.

## 8. Their obstruction at q = 1 (M6)

Section 3.2 of #23027 says: the twisted Dirac operator gives α = (q − 1)v, this goes to 0 for q → 1, and the chain gives 1/90.

- α = (q − 1)v by itself excludes nothing. It says v = α c_q with c_q = 1/(q − 1), the speed of light there. Any α that is not 0 at q = 1 then has a v that grows like c_q.
- The limit 0 needs more: that the energy of a meeting is the charge part of the turn, 2 ln q · Q_A Q_B, **and** that f ln q goes to 0, with f the number of meetings. A bounded f is enough. f may also grow, but more slowly than 1/ln q (`2027-01-02-two-dirac-operators-and-the-charge.md`, section 5). Then α = 2f ln q. The Lean theorem `strength_from_rate` is the algebra of this and not a proof of the two premises. No page fixes f.
- **Without the clock the obstruction is gone.** With the clock it says: the chain needs f = 1/(2 ln q · q[9][10]), which grows just like 1/ln q for q → 1. So the chain and a fixed rate of meetings exclude each other. That is a real tension, but not a proof against the chain.

## 9. Choices

As in `2027-01-02-one-charge-on-a-row-of-strands.md`, section 8. Number 5, the symmetric state, is exchanged for the premise "the action on the strands is D²", together with the owner's principle of least action. This is no gain in the count. Number 7, the direction, is now exactly the choice between the two uniform D. **Nine, or ten with curves between V and W taken literally.**

## 10. Limits

D is assumed to be local: each curve touches two neighbouring strands. Without this there are many more. The independent reader corrected the statement on the number of meetings and the word "gained" for choice 5. No measured value was used here. The note #23027 compares with measured values; I did not use these.
