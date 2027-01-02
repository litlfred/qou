# Why genus 4? The surface of the crossing and the two roots of the full turn

2027-01-02. Research note, draft. Work item `qou-vwl3`. No page, number, choice or definition changes.

**Asked by** the owner, 2027-01-02, relayed by swarm manager #2, verbatim: *"keep pushing on why genus 4 and light counting crossings."* and *"on more general QOU model and general V_i, L_i, can we state analouge -- The classification of knots"*. This note takes the genus only.

**The idea under test** (the manager's, not read by others): strands `V_i` of degrees `d_i`, `N = ∑ d_i`. In the braid group on `N` strands let `δ = σ₁⋯σ_{N−1}` and `ε = δσ₁`. Their images in the permutations `S_N` give a surface with symmetry `S_N`. For `N = 5` it is Bring's surface, genus 4.

## 1. Rules, written before the work

- **G1. Three words** for each step from the datum `(V_i, L_i)` to the surface: *proved* (Lean, or a complete argument, or a cited theorem), *chosen* (a premise that the axioms do not contain), *open*.
- **G2. Forced** means: it follows from the axioms on the strands. "Natural", "the simplest" and "gives 4" are not reasons.
- **G3. General first.** Every statement is for general `N` and general `d_i`. Five, and three and two, come last.
- **G4. Allowed moves.** Independent strands have no maps between them except numbers. A step that puts a letter of one strand in the place of a letter of another is a premise and is listed.
- **G5. The same test for what the datum does allow.** I also compute what the construction gives for each strand on its own, and I report it whatever it is.
- **G6. Same surface** means isomorphic as a complex curve with its symmetry. Equal genus does not count.
- **G7. Rivals.** I list other readings that are as natural (the lines counted as letters, a crossing of another order, other roots), with the genus each gives. None is picked by its genus.
- **G8.** A negative result is reported as it is.

**Known before this was written:** the genera 0, 0, 4, 49, 481 for `N` = 3 to 7, from the manager. So 4 is not a prediction here.

The rules were committed in 20c7e1415d before the work below.

## 2. Answer

1. **The mathematics holds, for every number of strands.** One crossing and the two roots of the full turn fix one surface with the symmetry of all permutations of `N` letters. It is the curve on which the first `N − 2` power sums vanish: the same surface, not only the same genus. For `N = 5` it is Bring's surface, with genus 4.
2. **It does not derive genus 4 from the axioms.** Four premises stay chosen: letters of different strands may change places; all letters are marked at once; only a one-parameter family of positions is used; and the base curve of the model is this surface. The first is against what independent strands allow. The second decides the genus: with one marked letter the same crossing and roots give a sphere.
3. **With the moves that the strands do allow, each strand on its own gives a sphere:** genus 0 for degree 3 and for degree 2.
4. **What is gained.** "Least genus", the second choice on the page `chi-minus-six-chain`, can be replaced by "one crossing and the two roots of the full turn". The number of choices stays the same. For `N = 5` and `N = 6` the two rules agree. For `N = 7` they do not: 481 here, while the least genus is 169.
5. **The surface does not see the strands.** It depends only on `N = ∑ d_i`. Degrees 3 and 2 give the same surface as one strand of degree 5.

## 3. The braid side

Let `N = n + 1`, with crossings `σ₁, …, σ_n`, `δ = σ₁⋯σ_n`, `ε = δσ₁`.

- `δσ_i = σ_{i+1}δ`, and `ε^(N−1) = δ^N`. **Proved** in Lean from the braid relations alone, in every monoid (`run_shift`, `root_pow`). That `δ^N` is the full turn was in Lean already (`torusWord_fullTwist`).
- Every braid with a power equal to a power of the full turn is conjugate to a power of `δ` or `ε`. **Cited:** Kerékjártó and Eilenberg; Birman, Gebhardt and González-Meneses, *Conjugacy in Garside groups III: periodic braids* (arXiv math/0609616), which the corpus cites for this too. Not proved in Lean.
- `δ` and `σ₁` generate the whole braid group, by the first line.

So "the two roots of the full turn and one crossing" is a canonical description of the braid group on `N` strands. That part is not a choice.

## 4. The surface

**Permutations.** `δ` becomes a cycle of length `N`, `ε` a cycle of length `N − 1`, `σ₁` an exchange of two neighbours, and `ε = δσ₁`. For `N ≥ 3` they have the orders `N`, `N − 1`, 2 and generate all permutations. **Proved** (`order_full`, `order_root`, `generates`).

**Unique.** If a full cycle times an exchange leaves a place fixed, the exchange is one of neighbours on the cycle (`fixes_iff_neighbours`). Any two such pairs differ only by renaming the places (`triple_unique`). **Proved.** So the surface with these three branch types is unique, by Riemann's existence theorem (cited).

**Genus.** `1 + (N!/2)(1/2 − 1/(N−1) − 1/N)`. Cleared of fractions it is the canonical degree of the power-sum curve, `riemann_hurwitz_eq_tower`. The values 0, 0, 4, 49, 481 and "positive exactly from `N = 5`" were in Lean already (`bring_tower_exact_values_n3_to_n9`, `generalized_bring_tower_n5_unique_minimal_hyperbolic`).

**The same curve, for every `N ≥ 3`.** A complete argument by hand:

1. On the curve `p_1 = … = p_{N−2} = 0` in `P^{N−1}` the coordinates are the roots of `x^N + ax + b` in some order, up to a common factor, with `(a, b) ≠ (0, 0)` (Newton's identities).
2. Such a polynomial has at most one double root (Lean, `bring_jerrard_trinomial_unique_double_root_smoothness`), and no triple one. So at least `N − 1` coordinates are different, the Jacobian matrix has full rank, and the curve is smooth. A smooth complete intersection of dimension one is connected.
3. Divide by all permutations. The quotient is the line of `[a : b]` with weights `N − 1` and `N`, a sphere. A permutation that fixes a point multiplies the roots by some `λ`, so `a = λ^{N−1}a` and `b = λ^N b`.
   - A double root: one exchange, order 2.
   - `a = 0`: the roots form a regular `N`-gon. A cycle of length `N`.
   - `b = 0`: one root is 0 and the others form a regular polygon. A cycle of length `N − 1`.
   - Otherwise nothing but the identity.
4. So the curve is a connected cover of the sphere with exactly the three branch types above. By uniqueness it is the same surface, with its symmetry.

The loops around the three points move the roots as `σ`, `ε` and `δ` do, up to full turns. So this is the family `x^N + ax + b` seen as `N` moving points.

## 5. What is proved, chosen and open

| Step | Status |
|---|---|
| strands `V_i` have the total degree `N = ∑ d_i` | proved (degrees in the axioms) |
| `N` letters: a basis of each strand | **chosen.** The axioms give the strand and its degree, not letters |
| letters read as the `N` moving points of a braid | **chosen.** The braids of the model exchange strands. Here they exchange basis letters inside the strands |
| letters of different strands change places | **chosen, and not a symmetry of the axioms.** `δ` runs through all letters. A full cycle keeps no proper block (Lean `full_cycle_keeps_no_block`), so it is not in the product of the `S_{d_i}` |
| one crossing and two roots describe the braid group | proved |
| all letters are marked at once, so that all permutations act on the surface | **chosen, and it decides the genus.** See "How many letters are marked" below |
| a family with one parameter | **chosen.** `N` points up to shift and scale have `N − 2` parameters. Only for `N = 3` is that one. For `N = 5` the curve is one slice of a space of dimension 3 |
| go to permutations: a crossing counts as its own inverse | **chosen,** but harmless for the genus (below) |
| uniqueness, genus, same curve as the power sums | proved, with the cited theorem of Riemann |
| the base curve `M_0` of the model is this surface | **chosen.** No axiom connects the two |

**How many letters are marked.** The family `x^N + ax + b` has the same three branch points for every cover. The cover is a choice: mark `k` of the roots, in order. For `N = 5` (script):

| marked letters | sheets | genus |
|---|---|---|
| 1 | 5 | 0 |
| 2 | 20 | 0 |
| 3 | 60 | 1 |
| 4 or 5 (all) | 120 | 4, Bring's surface |

With one marked letter the genus is 0 for every `N`: `−2N + 1 + (N−2) + (N−1) = −2`. In words of the model the premise is: the full symmetry of all letters acts on the surface.

**The crossing of order 2.** The crossing of the model, without its scale, obeys `σ² = (q − 1/q)σ + 1`. Its square is a plain number only if `q = 1/q`, that is `q² = 1`, since `σ` itself is no number. Up to scale it has a finite order exactly when `−q²` is a root of unity other than 1. For real `q > 0` that is `q = 1` only, so at the real `q` of the model the crossing gives no cone point. But the surface does not need one: leave the branch point of the crossing out, take the cover given by the permutations, and fill the holes. The result is the same surface. So the premise is "only the places of the letters count". It is not a condition on `q`.

**Compared with the page.** Step 5 of `chi-minus-six-chain` has two choices: `S_5` acts freely on a map, and the genus is the least possible. The first remains here. It is the exchange of unlike letters, with all letters marked, together with "only places count". The second is replaced by the one-parameter family.

## 6. Rivals

| Reading | Result |
|---|---|
| only moves inside each strand, one strand at a time | degree 3: genus 0. Degree 2: genus 0. Degree 4: genus 0 |
| moves inside each strand, on the common curve | a family of curves; for degrees 3 and 2 it has two parameters (draft note #22926, not checked here) |
| all letters, the line not counted | `N = 5`, genus 4 |
| all letters, the line counted as a letter | `N = 6`, genus 49 |
| the same family with fewer marked letters | `N = 5`: genus 0, 0, 1 for one, two, three letters |
| least genus of a surface on which all permutations act, keeping the orientation | `N = 4, 5, 6`: the same as the clock. `N = 7`: 169, from the orders 2, 3, 10, against 481 |

*Why these are the least.* The script searches all covers of the sphere with three branch points. All others have a larger genus for `N ≥ 5`. With four or more branch points on a sphere, `2g − 2` is at least `N!/6` (orders 2, 2, 2, 3; the orders 2, 2, 2, 2 would give a torus, on which only solvable groups act). Over a base of genus 1 or more it is at least `N!/2`, since a cover of a torus without branch points has a commutative group. So `g ≥ 11, 61, 421` for `N = 5, 6, 7`.

The line is not a letter in the axioms: its charges shift the letters of the strands. So leaving it out is the better reading. I note it because it changes the result.

For `N = 5` the orders 2, 4, 5 are the only ones with genus at most 4. This agrees with the Lean in `S5GenusFourSignature`, where they follow from genus 4. So for `N = 5`, once all permutations act on the surface, these rules all end at Bring's surface. What has to be explained is that symmetry, which exchanges unlike letters, and not the genus.

## 7. Which statement in the book is right?

`chi-minus-six-chain`, step 5, is right: genus 4 rests on two named choices, and neither follows from the axioms. `intro-key-results` says "Bring's genus-4 state space (proved modulo Archimedean condition)" and that realising the axioms over the real numbers "singles out" the surface. That is stronger than what the book proves.

Draft text for the owner, not applied:

> **Bring's genus-4 state space (proved from two named choices).** The axioms leave the genus of the base curve free. Two choices fix it: the curve carries the full symmetry of five letters, and it has the least genus that this allows. They single out Bring's surface (genus 4, `S_5` symmetry, Euler characteristic −6).

The line of `chi-minus-six-chain` itself needs no change. One sentence could be added there: *"The second choice can be replaced: one crossing and the two roots of the full turn on five strands give the same surface."*

## 8. Checks and limits

- Lean: [`QOU/BringsSurface/GenusFromTheBraidClock.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/GenusFromTheBraidClock.lean), no `sorry`. It does not construct the surface.
- `python3 computations/audits/genus_from_the_braid_clock.py`: integers only; checks the triple for `N` = 3 to 7 and searches all covers with three branch points for `N` = 4 to 7. Covers with more branch points are excluded by hand in section 6. It also computes the covers with fewer marked letters.
- By hand: section 4, "the same curve"; the remark on filled holes; the bound in section 6.
- The independent reader found the missing premise on marked letters and the bound that makes 169 the least.
- **Literature.** A curve given by vanishing power sums for general `N` is studied in Korchmáros, Lia and Timpanella, *A generalization of Bring's curve in any characteristic* (arXiv 2112.10886). I know it from a search result only; the site could not be reached from here, so its theorems are not used. I found no source that states the link to the orders 2, `N − 1`, `N` for general `N`, and I do not claim that it is new. In the corpus: the page `generalized-bring-tower-and-n5-uniqueness` and its audit of 2026-12-30 name the curve as the cover belonging to `x^N + ax + b`.
- Not treated: knots for general `V_i`, `L_i`, and light counting crossings.
