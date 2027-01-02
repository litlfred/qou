# Light counts crossings, and the two knots for a general datum

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no definition, no comparison with a measured value.

Owner, 2027-01-02, relayed by the swarm manager: *"keep pushing on why genus 4 and light counting crossings."* and *"on more general QOU model and general V_i, L_i, can we state analouge -- The classification of knots: something real: T(2,9) and T(3,5) are the only torus knots of genus 4, with 9 and 10 crossings"*

## 1. Rules, written before the calculation

- **C1. General datum.** Strands V_i of degrees d_i >= 2, N = sum of the d_i, and the surface of genus g_N with 2 g_N - 2 = N! (1/2 - 1/(N-1) - 1/N) that the other session studies. The question is for which data every d_i is the braid index of a torus knot of genus g_N. All N are to be decided, not only small ones. Whatever list comes out is reported.
- **C2. Exhaustion.** Separately: for which of these data are the knots on d_i strands ALL torus knots of genus g_N, as for (2,3)?
- **C3. Light.** State what a line does to a braid, for equal and for different charges. Then say for each of three things, the product [9][10], the factor q, and the base q, what has to be added. An addition is called a choice unless an axiom gives it.
- **C4. Genus of the knot and genus of the surface.** Test whether a symmetry of Bring's surface acts on homology as the monodromy of T(2,9) or T(3,5). Test whether the straight closed curves of the tiling {5,4} contain a chain A8 or a tree E8. If nothing ties the two genera, say that it is a free choice.
- **C5.** Count the choices that remain. No result is preferred because it gives 9 and 10, and no number is compared with a measured one.

*Known before these rules:* the manager's formula and list up to N = 12; and, in my head, that (N-2)! divides 2 g_N - 2, which decides C1. So C1 is a proof and not a prediction. C4 is open to me.

## 2. Answer

1. **For a general datum only degrees 2 and 3 work, for every N.** If a strand of degree d is the braid index of a torus knot of genus g_N, then d is 2 or 3. Both always occur (N ≥ 5, at least two strands). So for two strands of different degrees the datum is (2, 3) and nothing else. This is proved for all N.
2. **Light sees crossings and nothing else of a braid.** But that number is not a property of the knot. For a positive braid it is 2g − 1 plus the number of strands, and 2g − 1 = 7 for both knots. So 9 = 7 + 2 and 10 = 7 + 3, and the difference between them is only the degree of the strand. With all curls removed, light sees nothing of either knot.
3. **The product, the factor q and the base q do not follow.** Each needs an added choice.
4. **Nothing I found ties the genus of a knot to the genus of the surface.** It is a free choice.

## 3. General datum (C1, C2)

A torus knot T(p, m) with p < m has genus (p−1)(m−1)/2 and m(p−1) crossings (cited as in `2027-01-02-genus-four-knots-em-coupling.md`), so crossings = 2g + p − 1 (`crossings_eq`).

*Which degrees.* 2 g_N = 2 + (N−2)! · K with the whole number K = (N² − 5N + 2)/2. A torus knot of genus g_N on d strands needs d − 1 to divide 2 g_N. Since there are at least two strands, d ≤ N − 1 and the number d − 1 divides (N−2)!. So it divides 2, and d is 2 or 3 (`degree_two_or_three`). For N ≥ 5 both occur, as T(2, 2g+1) and T(3, g+1), with 2g + 1 and 2g + 2 crossings (`degrees_two_three_occur`).

| Datum | N | g_N | The knots | Crossings |
|---|---|---|---|---|
| (2,2) | 4 | 0 | none | |
| (2,3) | 5 | 4 | T(2,9), T(3,5) | 9, 10 |
| (3,3) | 6 | 49 | T(3,50) | 100 |
| (2,2,2) | 6 | 49 | T(2,99) | 99 |
| (2,2,3) | 7 | 481 | T(2,963), T(3,482) | 963, 964 |
| (2,3,3), (2,2,2,2) | 8 | 4681 | T(2,9363), T(3,4682) | 9363, 9364 |

With more than two strands every datum made of 2s and 3s works. A single strand of degree N is not covered by this argument; by the second reader it never works either (for N = 5 it gives T(5,3), whose braid index is 3). So the list for two strands, (2,3) and (3,3), is complete for all N, and "different degrees" leaves only (2,3) (`only_two_three`).

*The sentence on the classification.* "The knots on d_i strands are **all** torus knots of genus g_N" is true for (2,3). It fails for N = 6, 7 and 8: for example T(8,15) also has genus 49. It holds again for N = 9, datum (2,2,2,3). I checked N ≤ 9. Exactly two torus knots for one genus is not rare: up to genus 40 it happens for 3, 4, 7, 13, 14, 19, 20, 26, 31, 32, 35 and 37.

*What is true for any datum:* the formula crossings = 2g − 1 + d. *What is special to (2,3):* it is the only pair of different degrees that fits the surface, under the two premises of section 6.

## 4. What light sees (C3)

Let n-fold charge of the line L cross itself by μ^(n²). On strands with one charge every letter of a braid acts by the same number, because in a commutative group the braid relation makes the two letters equal (`line_sees_one_letter`). So a braid acts by μ^(n² w), with w the number of crossings counted with sign. If the closure is a knot, all its strands are one thread, and "one charge" is not an extra assumption. For unlike charges each crossing counts n_i n_j.

**This is a number of the braid and not of the knot.** One more strand with one more positive crossing leaves the knot as it is and adds 1. T(2,9) has 9 on two strands and 10 on three. For positive braids w minus the number of strands is 2g − 1, the same for both knots. In general this difference is not a number of the knot either: one more strand with a negative crossing lowers it by 2. With all curls removed (framing 0) the line gives 1 for every knot. **So what light sees of a single knot is its framing only** (pointed out by the second reader).

| Wanted | What one line gives | What has to be added |
|---|---|---|
| [9] and [10] one at a time | μ^9, μ^10 | the difference between the braid and its mirror image, divided by the same for one crossing; and braids on exactly d strands |
| the product [9][10] | side by side: μ^19 | a signed sum over four pairs, each braid or its mirror: μ^19 + μ^−19 − μ − μ^−1 (`four_signs`), divided by (μ − μ^−1)²; or two lines that do not see each other. S1 has one line |
| the base q | V and W bound to L give q = μ^(30 m²) | no state has μ^(n²) = q when μ is not a root of unity, because 30 is not a square (`no_charge_gives_q`); for the electric charge Q = k/3 the exponent is ¾Q², and it is never 1 (`no_electric_charge_gives_q`) |
| the factor q in front | nothing | one more crossing of the same kind, for example one curl |

## 5. The two genera (C4)

The fibre surface of T(2,9) or T(3,5) is, as a surface, Bring's surface with one disc removed. That alone says nothing, since any two surfaces of genus 4 with one boundary are the same. I tested the extra structure:

- **Symmetries.** The monodromies of T(2,9) and T(3,5) act on homology with orders 18 and 15. No element of S_5 has order 9, 15 or 18 (`perm_five_orders`). So neither is a symmetry of Bring's surface. By hand, from the second reader and read only once: no power of them except the identity is one either, even up to deformation. For order 2 the power has 10 fixed points, and Bring's curve is not hyperelliptic. For order 3 it has fixed points, and on Bring's surface elements of order 3 have none. For order 5 the turns at the fixed points differ. The braid moves of orders 2, 4 and 5 generate S_5 and give nothing more.
- **Curves with these symmetries.** They are y² = x⁹ + 1 and x³ + y⁵ = 1, also of genus 4. Neither is Bring's curve, whose whole group is S_5.
- **Straight curves of the tiling {5,4}.** There are 10, each with 6 edges. Each meets three others, in two points each, and no two meet in exactly one point. So they contain no chain A8 and no tree E8; they do not even contain a chain of two.
- Other curves on the surface do form A8 and E8, as on every surface of genus 4. The tiling does not name them as far as I tested, and choosing them breaks the symmetry. I tested only the straight curves. *Later the same day:* the 20 shortest curves do contain A8 and E8 (`2027-01-02-photon-in-a-chart-and-on-the-surface.md`).

*In the corpus* the equality of the two genera is called a hypothesis (`2027-01-02-genus-four-knots-em-coupling.md`, section 2), and `index_reading_free` proves the pair of integers free. I found nothing newer that ties them, for (2,3) or for general N.

## 6. Choices that remain (C5)

1. The surface is the one of genus g_N. (The other session.)
2. A knot has the genus of the surface.
3. The knot is the closure of a **positive** braid on exactly d strands. Then it has 2g − 1 + d letters, for every such knot and not only for torus knots. ("Torus knot" is stronger and is not needed for 9 and 10.)
4. The braid index of the knot is the degree of the strand.
5. Light is read on exactly these braids, curls included. The curls are the whole signal. The charge of light on the strands enters as n² and is set to 1.
6. Braid minus mirror image, divided by one crossing.
7. The product, and not one line for both.
8. The base is q and not μ.
9. The factor q.
10. The result is 1/α.

What is gained: given 1 to 4, the numbers 9 and 10 are consequences, and for two different degrees (2,3) is forced. That is a real statement about the datum. It is not a derivation of α, because the choices are not in the axioms.

## 7. Limits

Genus, crossing number, braid index and the monodromies are cited. Lean has the arithmetic and the algebra: `QOU/Electromagnetism/LightCrossings.lean`, no `sorry`. The counts come from `computations/probes/ribbon_genus_four/crossings_table.py`, whole numbers only. The formula for g_N is taken from the other session.

*On the rules:* they were written before the calculation, and the sha256 of that text (beginning 1c13620851ae7048) was sent to the swarm manager at once. They were not committed then, because the request before this one was frozen for its reader. The text of section 1 and the head above it are unchanged.
