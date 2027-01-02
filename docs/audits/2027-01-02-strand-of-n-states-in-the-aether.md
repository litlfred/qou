# A strand of `n` states in the aether: a thickened sphere, a block, and one unit of charge

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, nothing adopted.

**Asked by** the owner, 2027-01-02, relayed by swarm manager #2, verbatim: *"keep pushing on the nine-state strand in the aether"*. Follows #23047 (the divisors) and #23051 (the blow-up in the category). The two splittings of section 3 were found by swarm manager #2 and, independently, by W-FSC of the other swarm.

## 1. Rules, fixed before the script and the Lean

- **D1. General `n` first.** Nine and ten come last. `V` has degree 2 and `X_n = Sym^{n−1} V` has `n` states.
- **D2. Four levels of "the same"**, always named: as numbers; as a list of pieces; as algebras or modules; as an object that a page singles out.
- **D3. The sphere.** Two spheres are the same only with the same neighbourhood. The self-intersection is always given.
- **D4. Targets are known:** `[n][n+1]` at `n = 9`. So every alternative that is as natural is listed with the value it gives, and none is dropped for its value.
- **D5. The objection from the surface** (one loop of a handle mixes the blocks of the aether) is answered first, yes or no.
- **D6. Choices are counted.** No coupling, no measured value.

**Known before the script ran:** the two sums from the manager; by hand, that the charge `−1` gives `[n][n−1]`, that the divisor made just before the last has self-intersection −2, that the book's quantum sphere has no matrix quotient, and that the coend has only pieces with an odd number of states. The script checks these and decides one thing that I do not know: whether `V ⊗ Sym^{n−1} W` has the value `[n][n+1]` for an *independent* `W` of degree 3, with no link between `W` and `V` (so far I only expect it).

The rules were committed in d2f4615a5d before the script was run. One correction to them: the value of `Sym⁸ W` for an independent `W` was already in `2027-01-02-what-can-produce-nine-ten.md`. So nothing in the script was unknown to the book's audits except the count of curves in section 4.

## 2. Answer in short

1. **Does the surface destroy the block?** On a surface with a handle the block is not kept; at real `q` the handle's second move does not even act on the states (without completion). On a ring the block is kept. And the divisor with orders 9 and 10, without the two points where it meets its neighbours, *is* a ring. So the aether fits this divisor, and not a handle.
2. **The layers are the block, as more than a list.** A sphere of self-intersection −2, thickened to order `n`, has as its functions the block `End(X_n)` with its products replaced by their leading parts.
3. **With one unit of charge the same sphere gives `[n][n+1]`.** With one unit of the opposite charge it gives `[n][n−1]`. Nothing found here chooses the sign.
4. **The aether alone never gives the product.** Its pieces all have an odd number of states, and the pieces of `[n][n+1]` all have an even number. One strand `V` must be added from outside. Then both neighbours appear together: `V` beside the block gives `[n][n+1] + [n][n−1]`.
5. **It is not the observer's sphere of the book.** That sphere has self-intersection −1, and its quantum version has no matrix quotient at real `q ≠ 1`.
6. So "9 and 10 are nested" in #23047 is not the last word: one order, 9, and one `V` give the product. But the sign, the single `V`, and the reading of the order stay chosen. Seven choices are counted in section 8. Section 10 removes the sign, but then both orders are read again, so the two gains do not add.

## 3. The two sums

`Hom(X_n, X_m)` splits once into each strand with `|n − m| + 1, …, n + m − 1` states, in steps of 2 (Clebsch–Gordan). So, as lists of pieces and as numbers:

| charge | pieces, number of states | sum | what it is |
|---|---|---|---|
| 0 | 1, 3, …, 2n − 1 | `[n]²` | `End(X_n)`, a block of the aether |
| +1 | 2, 4, …, 2n | `[n][n+1]` | `Hom(X_n, X_{n+1})` |
| −1 | 2, 4, …, 2n − 2 | `[n][n−1]` | `Hom(X_n, X_{n−1})` |

Lean: `block_sum`, `charged_sum`, over every commutative ring. The first row is standard and was used in `2027-01-02-top-level-of-a-finite-sphere.md`. The second is the sum of linked loops from #23038, now with a space behind it.

## 4. The sphere

**Every curve has a −2 sphere.** In the chain of blow-ups for `x^p = y^m`, the divisor made one step before the last has self-intersection −2. Reason: when it is made it has −1, the last blow-up is at a point on it, and nothing comes after. The script checks 248 curves. For `T(3,5)` it is (3,2), of order 9. For `T(2,9)` it is (5,1), also of order 9. For `T(4,5)` it is (4,3), of order 15.

**Its functions.** The neighbourhood of a smooth sphere of self-intersection −2 is standard (Grauert; the obstructions vanish, because the normal line is negative). It is the space of the line `O(−2)` over the sphere. Functions on it are the even forms in two variables, and cutting at order `n` leaves the degrees `0, 2, …, 2n − 2`. These have `1, 3, …, 2n − 1` states.

**Is it the algebra `End(X_n)`?** Not the same algebra: functions commute and matrices do not. But they are related exactly. Over ℚ, and at `q = 1`:

- `End(X_n)` is a quotient of the enveloping algebra of `sl_2`. Filter by the number of factors, and keep leading parts only.
- The leading part of the Casimir becomes 0. So the algebra of leading parts is a quotient of the functions on the null cone `h² + 4ef = 0`, which are the even forms in two variables.
- The layers `0, …, n − 1` have the same size on both sides. So the algebra of leading parts of `End(X_n)` **is** the functions on the thickened sphere. ∎

The null cone is on the page `def:exceptional-divisor`, item 1, as the image of `P(V)` under the degree-two map. So the page has the cone, and the block is its first non-commutative form.

**At `q ≠ 1`.** The page `internal-coend-reflection-equation-algebra` gives an algebra map from the aether to `End(M)` for every object `M`. For `M = X_n` and `q` not a root of unity it is onto: it hits each piece of `End(X_n)`, because the `k`-th power of the raising operator is not zero for `k < n`. So the block is a quotient of the whole aether with its braided product. The value of the Casimir on `X_n` *determines* `n`, but it does not cut out the block: the aether modulo that value still has all pieces 1, 3, 5, … without end. The block is a further quotient, by the pieces with `2n + 1` states and more.

**W-FSC's statement "the sphere cut at degree 8 is `End(Sym⁸ V)`".** As a list of strands it is right. As algebras it is not, for the sphere of the book:

- The functions up to degree 8 are not closed under products.
- The book's quantum sphere (weight 0 in `O_q(SL_2)`) has no matrix quotient of size `n ≥ 2`. Let `z = βγ`. Then `x_+` multiplies an eigenvalue of `z` by `q²` and `x_−` divides it. With `x_− x_+ = q² z(1 + qz)` and `x_+ x_− = z(1 + q^{−1}z)`, a finite ladder with `z ≠ 0` must start at `−q` and end at `−q^{−1}`. That needs `q^{2k+2} = 1` for some `k ≥ 0` (Lean, `no_matrix_level`). If `z` has only the eigenvalue 0, a simple quotient has `z = 0` and size 1. ∎
- Other spheres of Podleś do have such quotients: those whose two roots differ by the factor `q^{2n}` (script, `n = 2` to 7). These are the q-fuzzy spheres of Grosse, Madore and Steinacker, [hep-th/0005273](https://arxiv.org/abs/hep-th/0005273). For real `q` they are the discrete series of Podleś. Seen in a search, not read.

## 5. One unit of charge

- **The place for it.** Sections of `O(1)` on the same thickened sphere are the *odd* forms in two variables, of degrees `1, 3, …, 2n − 1`. Together with the even ones they are all functions on the plane `V`. So the page's own blow-up of `V`, divided by `±1`, has two halves: the even half gives the block, the odd half gives the charged part. One unit of charge is the odd half. This is natural.
- **The sign.** Cut `V` after degree `2n − 1`, and the odd half is `[n][n+1]`. Cut after degree `2n − 2`, and it is `[n][n−1]`. The even half is `[n]²` both times. So the sign is the question whether the last odd layer is kept. **With order 9 both `[9][10]` and `[9][8]` are allowed.** I found no page that decides.
- **Not from the aether.** The manager proposed to use the page's map for `M = X_n ⊕ X_{n+1}`, with `Hom(X_n, X_{n+1})` as an off-diagonal part. The map from the aether does not reach it. All pieces of the aether have an odd number of states, all pieces of the off-diagonal part an even number, and a morphism between them is zero. ∎
- **With one `V` added.** `V ⊗ End(X_n) = Hom(X_n, X_{n+1}) ⊕ Hom(X_n, X_{n−1})` (Lean, `one_strand_beside`). For `n = 9`: 162 = 90 + 72. To keep only the first part one must project `V ⊗ X_n` to its symmetric part. This is the sign again.
- **One `V` and eight alike `W`.** `V ⊗ Sym^{n−1} W` has the same *value* `[n][n+1]` for `W` of degree 3, **also when `W` is independent of `V`**, if both are counted at the same `q`: `[2]` times `[n][n+1]/[2]`. The *pieces* agree only after `W` is read as `Sym² V`, and no page does this: in the book `W` and `V` are independent. So this third description is an equality of numbers, and the eight alike `W` are not in the aether, where `W*` and `W` alternate.

## 6. Handles or a ring

- **Handle.** The states of a surface with one hole and `g` handles are made from `A^{⊗g}`. The turn along one loop of a handle keeps each block. For the turn along the other loop there are two cases (Lyubashenko; Ben-Zvi, Brochier and Jordan; from general knowledge, not read):
  - *Finitely many strands.* It acts on the states and mixes all blocks.
  - *Real `q ≠ 1`, infinitely many strands.* On a state it would be an infinite sum, and the unfinished aether has only finite ones. So **the moves of the surface do not all act on these states**. The reason is algebraic; whether the sum converges in some completed space is not checked. The *operators* of the surface, `A` for each of the two loops, do act on the states, and the second move acts on these operators by exchanging the loops. A block inside the sum is labelled by one value of the Casimir of the first loop, and the exchange turns this into a value for the second loop.
  - In both cases the block is not kept by the handle. At real `q` the reason is not mixing: this move has no action on the states that could keep it. **The objection stands, in this changed form**, for `V` and for the strand of nine states alike.
  - W-FSC's remark that `V` is not mixed into `W` is right when `V` and `W` are independent, with every strand a product of a strand of each: then the move is a product too. It exchanges the blocks `Sym^k V` among themselves, so it does not save a cut at `k = 8`.
- **Ring.** Ben-Zvi, Brochier and Jordan make the same object `A` the algebra of the *annulus* (quoted on the page). The moves of a ring that fix its edges are the powers of one turn. This turn is the clock, and on the block `X_n` it is one number. **So a ring keeps every block.**
- **Which one is the divisor?** The divisor (3,2) meets two others. Without these two points it is a sphere with two holes, a ring. That is why it has Euler number 0. So the aether sits on this divisor without any handle. **This is not so for every curve.** For `p = 2` the −2 sphere meets only the last divisor, so it is a disc and not a ring; for `2 < p < m` it meets two (computed by the checker for all pairs up to 40). So `T(2,9)`, whose sphere has the same order 9, has no ring. This is a reason for `T(3,5)` against `T(2,9)`, if the ring is asked for.

This answers the objection for the block. It does not choose which block. That the order `n` of the curve along the ring is the size of the block is a reading. Two facts speak for it: the function has `n` sheets there, and the thickened closed sphere has the size of the block. But the closed sphere has the symmetry of `V`, while the ring has only a turn. I have no map that joins the two.

**Why only the `V` part of a row?** The manager asks whether "the strands of a row can be braided among each other" singles out `V`. In `A^{⊗g}` the row is `X*, X, X*, X, …`. For `V` the area form makes `V*` and `V` alike, so all `2g` strands are alike and every braid acts on the row. For `W` a crossing of neighbours changes the order of `W*` and `W`, and only braids that restore the order act. So the property is true and separates `V` from `W`. But no page demands it, and the row of `W` is a valid row with a smaller group. `W` is not excluded. In the block picture `W* ⊗ W = 1 + 8` stands beside `V* ⊗ V = 1 + 3`, with the same rights.

## 7. The observer's sphere

| | the page's sphere | the sphere of the block |
|---|---|---|
| made by | blowing up a point of a plane | one step before the last blow-up |
| self-intersection | −1 | −2 |
| circle bundle | `S³`, the page's Reeb bundle | `S³/±1` |
| layers to order `n` | 1, 2, 3, …, n | 1, 3, 5, …, 2n − 1 |
| states | `n(n+1)/2` | `n²` |

The second is the first divided by `±1`: squaring along the fibres, and the same `P(V)` below. So there is an exact relation, but they are two spheres. That the observer's sphere is the divisor of the curve is not on any page.

## 8. Choices

1. The curve `T(3,5)`, and a divisor of it.
2. The order of a function read as the size of the block.
3. The whole sphere used for the layers, although the curve leaves only a torus of its symmetry.
4. One strand `V` added, and no more.
5. The sign: `n + 1` and not `n − 1`.
6. The count with the clock's `q` (the quantum trace).
7. Any step from this number to a strength.

Against #23047 this is better in one place: the product needs one order and one `V`, not two orders, **if the sign is chosen**. Section 10 removes the sign, but by reading both orders again. So one can have one order with a chosen sign, or both orders without that choice, and not both gains. No choice has gone away because a page decides it. Choice 5 is taken up in section 10.

## 9. Checks

Lean: `QOU/Electromagnetism/StrandInTheAether.lean`, compiled with Lean 4.35 after building its three own imports, no `sorry`, axioms at most `propext`, `Classical.choice`, `Quot.sound`. Script: `computations/probes/strand_in_the_aether/blocks.py`, exact; all checks passed. By hand: the algebra of leading parts, the map onto the block, the two proofs marked ∎ in sections 4 and 5, and section 6.

## 10. The sign of the charge (added after the checker's first reading)

Asked by the swarm manager: does a page fix `[n][n+1]` against `[n][n−1]`?

**Answer. For all `n` together there is no sign: it is the question "which `n`". With `n` the order of the curve, the curve itself gives the upper neighbour, if both of its orders are read and not only one. So one choice goes, and choice 2 becomes larger.**

1. **Only a name, as long as `n` is free.** `Hom(X_n, X_{n−1})` is the dual of `Hom(X_{n−1}, X_n)`, the upper statement for `n − 1`. So is the share `q^{n−1}/[n] − q^n/[n+1] = q^{−1}/([n][n+1])`. What is chosen is a pair of neighbours.
2. **The curve gives a pair.** On a divisor next to the last one, the two terms `x^p` and `y^m` have orders that differ by 1 (#23047), for every `T(p,m)`. The curve itself has the smaller order, `n`, and the other term has `n + 1`. The order `n − 1` belongs to neither. For `T(3,5)` on (3,2): 9 and 10. The checker's form of the same: order 9 with one unit of either sign allows `[9][10]` and `[9][8]`, order 10 allows `[10][11]` and `[10][9]`, and only `[9][10]` is in both lists. So "both terms give the same number" fixes the sign, for every curve. No page states this premise, and it was found with the target known.
3. **The row gives a pair.** Loops in a row closed by discs: `2g` or `2g + 1` loops (`2027-01-02-why-nine-states.md`). One loop less leaves more than discs. So the lower neighbour is excluded there too, by a condition already counted in that note.
4. **The page's sphere has an upward side.** `def:exceptional-divisor` defines it from `Sym(V^∨)`. So it comes with `O(1)`, whose sections are `V^∨`, which is `V` by the area form. `O(−1)` has no sections: on the sphere without thickening, `n = 1`, the two values are `[1][2]` and `[1][0] = 0`. Hence "the one strand `V` is there already on the bare sphere" selects the upper value for every `n`. This is a reason, but the page does not ask for it.
5. **The area form cannot decide, the line `L` can tell them apart.** `V` is its own opposite, so `V` alone sees no sign. Bind `V` to a line `L` with charge `y` (`def:bound-to-a-line`). Then `V ⊗ X_n = X_{n+1} ⊕ (X_{n−1} ⊗ L^{2y})`. The lower part exists only when the added `V` closes with a `V` of the block, and the closed pair leaves two units of charge behind. So adding is not only another name for removing. But charge is conserved in both parts, so `L` separates them and forbids neither.

**The count.** In section 8, choice 5 goes. Choice 2 takes its place and now reads: *both* orders of the curve are the sizes of the two ends. Six choices instead of seven. The reading of an order as a size has no map behind it, as before.
