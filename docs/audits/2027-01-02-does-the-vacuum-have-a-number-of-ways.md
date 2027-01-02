# Does the vacuum have a number of ways?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text. No comparison with the measured coupling.

The question is the swarm manager's, after the owner's "what does electric circuit say": is the admittance of the vacuum the level q[n][n+1] of an operator that the book already has?

## 1. Rules, fixed before the checks

Known before: the level q[n][n+1] of an operator X₊X₋ occurs in earlier notes; the sum over the ways of the manager.

- **V1.** Name the operator, the space it acts on, its scale, and what n is there. The factor q counts only if it does not come from the scale or from the order of X₊ and X₋.
- **V2.** It is an operator *of the vacuum* or *of charged pairs* only if a page says so or it follows from a definition.
- **V3.** A level, a trace and a sum over ways are different things. State which of them equal q[n][n+1], and for which space.
- **V4.** If the vacuum's answer is a sum over charged pairs, compute this sum for the operator. It counts only if it gives q[9][10] without choosing one level.
- **V5.** n = 9 counts as derived only if it is not put in.

## 2. Answer

**No. n = 9 stays put in by hand, and no page makes this operator the answer of the vacuum.** One new fact: the level [n][n+1] is also a count of charged states.

| Rule | Result |
|---|---|
| V1, the operator | known: L = X₊X₋ on functions on the quantum sphere. The factor q is its scale and order |
| V2, operator of the vacuum or of pairs | **fails**, no page found |
| V3, level, trace, ways | one level, and a *count* of states; **not** a trace of L |
| V4, a sum over pairs | needs a cut at the ninth level; without a cut it has no end |
| V5, n = 9 | **put in by hand** |

## 3. The operator (V1, V2)

From `2027-01-02-the-loop-as-spectral-operator.md`: L = X₊X₋ acts on the functions on the quantum sphere, and n is the degree of a function. Level n is q[n][n+1]. The other order X₋X₊ gives q^-1[n][n+1], and the distinguished Casimir of the book gives [n][n+1]. So the factor q is not explained by L.

The functions of degree up to n are also the operators on one body with n+1 states (`2027-01-02-top-level-of-a-finite-sphere.md`). So L speaks about one body, or about a direction in space. Nothing there is a pair of charges made by the vacuum. L is made from the weak strand, and on its own it is neutral. The photon operator of the book is a sum of braids on three strands. I found no page that identifies the two.

## 4. Level, trace, ways (V3)

Exact: `vacuum_trace.py`.

- **Trace of L**, meant as the whole sum up to a level N. For q = 1: 2, 8, 20, 40, 70, 112, ... on functions of the height, and 6, 36, 120, ... on the whole sphere. 90 does not occur, for any N: both lists only grow, and they jump over it (70 to 112, and 36 to 120). A trace that is q[9][10] for all q would be 90 there. So 1/α = q[9][10] is not a trace of L.
- **A count.** But the level itself is a sum:

> [n][n+1] = [2] + [4] + ... + [2n].

  The terms [2k] are the numbers of states with spin k − 1/2. These are the states of a particle on the sphere with one unit of charge (or with spin 1/2): the lowest level has 2, the next 4, and so on. So **[n][n+1] is the quantum number of charged states on the first n levels**. For n = 9 these are 90 states at q = 1. This is the trace of the number 1 and not of L.
- **Ways.** All ways from n places to n+1 places, divided by the one way i → n+2−i, give q[n][n+1], for every i (exact; the manager's count). This does not depend on a scale or an order, so here q has another source: the mirror way. But to divide by this way is a choice. Divided by the way from i to i one gets other powers of q.

## 5. The vacuum as the answer of charged pairs (V4)

The note `2027-01-02-conditions-on-the-field-of-light.md` has the condition B′: a line has no own term. Then the strength of light is only the answer of charged pairs, and this fits the circuit: an admittance is a sum over ways for a charge. The count above looks like such a sum. Three things are missing:

1. *The cut.* All levels together give no finite number. To stop after the ninth is the number 9 again.
2. *The weight.* Each state would count as 1. In the answer of pairs to a field, a state counts with its charge squared and with its energy. The sum then grows with a logarithm for q → 1 (`2027-01-02-a-coupling-induced-by-matter.md`), and it was shown there that no constant factor makes it q[a][b]. The count with weight 1 is not that sum. No page gives this weight.
3. *The sphere.* Why charged states on the sphere of the *weak* strand should be the vacuum of light is open.

Also, on the page B′ has the value 1/α = 0 at one edge of the range and needs a length.

## 6. What is gained

A clear form of a possible premise: **"1/α is the number of charged states on the first nine levels, each counted once."** It explains the pair [n][n+1] by one number n. It leaves open n = 9, the factor q, the weight 1 and the sphere. So it is not better than the chain, where nine has a source in the surface. I know of no reason that joins the nine strands there with the nine levels here.

## 7. Limits

"No page found" rests on a text search and on the earlier notes. The sums are exact for the ranges in the script. The identity of section 4 for every n follows by induction from [n+1] − [n−1] = q^n + q^-n (by hand). No measured value was used.
