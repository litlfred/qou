# Why nine states: points, curves and shapes

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no definition, no comparison with a measured value.

Owner, 2027-01-02, relayed by the swarm manager: *"keep pushing on the blow-up and why 9 states"*.

Two readings of the manager are tested. **Shapes:** a surface of genus `g` has `3g-3` independent shapes, 9 for genus 4, and `3g-2` with one marked point. **Points:** the two-sheeted surface `x² = y^n` has `n` swap points, and `n` points on a sphere are, up to a factor, one state of the strand of `n` copies of `V`.

## 1. Rules, written before the calculation

- **S1. General first.** Every statement is made for general `n`, general genus and general number of sheets. Genus 4 is put in last.
- **S2. Count or states.** "Nine states of one strand" is granted only if a weight that a page gives (the cap weight of `V`, or the dilation of the cone) makes the nine an even ladder with step `q²`. A count alone is called a count.
- **S3. Same rule for all.** Whatever rule picks the points for two sheets is applied to three sheets and to the closed surface, and the result is reported.
- **S4. Point or state.** Is a configuration of points a state? Decided at `q = 1` and, separately, at real `q`.
- **S5. Map or chance.** For the icosahedral group, is there a true map between the shapes of Bring's surface and the strand of nine states?
- **S6. One picture.** Do nine points, of which the observer holds one, give the *product* `[9][10]`, or another value?
- **S7. Choices** are counted and compared with the five of `2027-01-02-tetrahedral-flip-and-light.md`, section 10.
- No weight is fitted. "No" is an answer.

*Known before these rules:* the target `[9]`, `[10]`, all claims of the manager, and in my head: the closed two-sheeted surface has `2g+2` swap points and not `2g+1`; the curves between neighbouring points are the chain of earlier notes; and for three or more sheets the weights of the cone have no constant step. Open to me: S5.

## 2. Answer

1. **Nine is the number of places.** Take the owner's rule that strands are a *row* of loops (*"only a chain gives strands that can be braided"*). To reach every loop of a surface of genus `g`, a row needs `2g` loops. These are the crossings of `2g+1` strands. The bracket `[2g+1]` is the weighted count of the `2g+1` places at which one different letter can stand, and this is a true map (section 3a). For genus 4: eight loops, nine strands, nine places.
2. So "nine states" are nine *places in a row of nine strands*. They are not the nine states of one strand made of eight `V`. That strand has the same value `[9]`, but the map does not lead to it.
3. **Both lengths come together.** If a surface is a row of loops closed by discs, the row has `2g` loops (one disc) or `2g+1` (two discs), and no other number. This gives `[2g+1]` and `[2g+2]` for every genus.
4. **Nothing here needs two sheets or a held point.** It works on Bring's surface, where the page `arrow-chains-five-letters` already has the rows of eight.
5. **Still put in:** the two conditions above, genus 4, and everything that makes a strength out of the two numbers (section 7).
6. **Other sources give only the number, or need more:** the shapes `3g-3` (section 6), points on two sheets (sections 3 and 5), least cost (section 5a). For `x³ = y⁵` the dilation of the cone gives eight uneven steps and no `[9]`.

7. **Both numbers come from one row** of nine sorted, closed strands: the word of eight equal letters with the other one last has the share `1/(q[9][10])` (section 3c). This holds for every `n`. That light is this share is put in.

This is the known reading by the chain (`coupling-as-chain-response`) with a better reason for its nine. It is not a new derivation.

## 3. Points (S1 to S3)

**The ladder.** Write `x² = y^n + a₁y^(n-1) + ... + a_n`, and let the cone be stretched by `y → q²y`, `x → q^n x`. Then `a_k` has the weight `2k`. The sum over the `a_k` is `q² + q⁴ + ... + q^(2n) = q^(n+1)[n]`. The `n` numbers `a_k` fix the `n` swap points, where the two sheets meet, as a *set*. No single `a_k` belongs to one point.
- Without `a₁`, the common shift, `2g` are left, the true shapes near the tip. For genus 4: eight.
- *The step is no choice here,* if `y` is the ratio of the two letters of `V`: their cap weights are `q` and `q⁻¹`, so `y` has `q²`.
- *Why only two sheets.* For `x^p = y^m` without common factor, `3 ≤ p < m`, the highest weight is `pm` and the next is `pm - p`. A constant step would be `p`. But `pm - m` is a weight too, and `p` does not divide `m`. ∎ The script confirms it for `m < 30`.

**The same polynomial on the chain.** Neighbouring swap points are joined by a curve. So `n` points give a chain of `n-1` curves, and the form of the chain note has the determinant `1 + t + ... + t^(n-1)`, at `t = q²` the same ladder (`chainDet_geom`, Lean). Both hold for every `n`. That the ladder of the `a_k` equals the sum over places in section 3a is an equality of numbers; I have no map between them.

**Three sheets in the same form.** The eight curves of `T(3,5)` form `E8`. Its determinant is `1 + t - t³ - t⁴ - t⁵ + t⁷ + t⁸`, which is 1 at `t = 1`, and not nine.

**The closed surface.** In the window `x² = y^n`, `n` odd, one more swap point sits at infinity. The closed two-sheeted surface of genus `g` has `2g+2`: ten for genus 4. With three sheets and only simple swap points it has twelve, by the formula of Riemann and Hurwitz. In general the window of `T(p,m)` has `(p-1)m` swap points, one for each crossing. Only for two sheets can they be placed freely.

## 3a. Why the row gives nine (added after the rules; the manager's fifth part)

**Exactly two rows fill the surface** (counted by W-FSC and the manager, checked here). Let `k` loops stand in a row, each meeting only the next, and once. Their neighbourhood has Euler number `1-k`, with one hole for even `k` and two for odd `k`. The closed surface has `2-2g`, so the rest has `1-2g+k`.

| Row | Rest |
|---|---|
| `k = 2g` | Euler number 1, one hole: one disc |
| `k = 2g+1` | Euler number 2, two holes: two discs |
| `k > 2g+1` | does not fit: the neighbourhood has genus above `g` |
| `k < 2g` | more than discs is left |

So "the surface is a row of loops closed by discs" leaves `2g` and `2g+1`, for every genus, and nothing else. One disc is one cap, two discs are a cap and a cup.
- This replaces "longest", and it gives both lengths at once. It also says "every loop is reached".
- It is a condition put in. The pages read a result on a closed diagram (`observation-closure-reading`). I found no page that says the observer sees only discs.
- Least action alone would prefer no loop at all.

**The places.** Let `n` strands stand in a row, with one letter different from the rest. That letter has `n` places. A crossing between the strands `i` and `i+1` singles out the pair `p_i = a·(place i) - b·(place i+1)`. These `n-1` pairs are the loops (`2027-01-02-coherently-bound-strands-and-the-chain.md`, section 3). Their table of products has `a² + b²` on the diagonal and `-ab` beside it. With `a² = q`, `b² = 1/q` this is the balanced form of the chain. By the formula of Cauchy and Binet

> determinant = sum over the place `k` that is left out = `Σ_k a^(2k) b^(2(n-1-k))` = `[n]`.

So each of the `n` terms of `[n]` *is* one place. This holds for every `n` (script, exact for `n < 11`).

**The nine terms belong to one state** (found by the checker). Put `v = Σ_k a^k b^(n-1-k)·(place k)`. It is orthogonal to every `p_i`, and its norm is `Σ_k a^(2k) b^(2(n-1-k)) = [n]`. The cap with the cup of neighbours is the product of `p_i` with itself. So `v` is *the* state of least cost of `n` strands with one letter different. For nine strands: `[9]` is the norm of one of the ten states of `Sym⁹ V`, spread over nine places. This joins the places to section 5a, and it shows again that the places are not nine states.

**Why the tree of `T(3,5)` has no nine.** Its eight loops are not the crossings of a row of strands, so there are no places to sum over. Its determinant is 1 at `q = 1`. Row and tree lie on the same surface of genus 4, and the owner's rule picks the row.

**Against it.**
- *Loops and strands of `V`.* Eight loops are the crossings of *nine* strands. The value `[9]` of *eight* strands `V` in one is the same number by the same three-term rule. No map that respects `V` joins them (see below). So the picture "loops of 8 and 9 strands joined by one `V`" does not follow from the loops.
- *Places and states* (shown by the session of the flip note, checked by hand here). All `n` places of one different letter have the same weight `q^(n-2)` under `V`. The `n` states of `Symⁿ⁻¹ V` have the weights `q^(n-1), q^(n-3), ..., q^(1-n)`, and `q^(n-2)` is not among them. So every map that respects `V` is zero (before the choice of the vacuum). The numbers agree for this reason: with `v` the top state of `Symⁿ V`, lowering puts the one different letter on all `n` places, and raising back gives `EFv = [n]v`. So nine strands give `[9]` as the strength of *one step*, and eight strands give it as a *trace* over all states. A bridge exists only if one says "the position in the row is the letter count of `V`". I know no page that says it. It would be one more choice.
- *Symmetry.* A row breaks the symmetry of Bring's surface. Splitting the five letters into 2 and 3, as the vacuum does, leaves 12 rows of eight (24 with a direction). No renaming inside the two parts keeps any of them (script). So the vacuum's choice does not pick a row. All twelve give the same `[9]`.
- *The ninth loop* is not one of the short ones, and it runs through the disc that closes the hole. Its phase there is a further assumption (`coupling-as-chain-response`, item 6).

**Other degrees, without judging.** The formula is `[2g+1][2g+2]`. If the surface is the fibre of `T(t, 2t-1)`, `g = (t-1)²`: `[3][4]`, `[9][10]`, `[19][20]` for `t = 2, 3, 4`. If it is spanned by the arrows of `N = 2t-1` letters, `g = N-1`: `[5][6]`, `[9][10]`, `[13][14]`. The two rules for the genus agree only at `t = 3` (and `t = 1`).

## 3b. Two pictures of the manager, tested (parts eight and nine)

**Cup, cap and nine strands.** Take two discs and `n` strands from one to the other, each with one half turn of the same hand. The surface closes with one disc for odd `n = 2g+1` and with two for even `n = 2g+2`. Conversely, a surface of genus `g` with two discs taken out is cut to one disc by exactly `2g+1` strands, with one disc taken out by `2g`. All this is right (Euler number). It is the surface of section 3 again: its two sheets are the two discs.

*What survives:* the number of strands. *What does not:*
- **"The row is automatic."** The count does not fix the order in which the strands arrive at the second disc. For nine strands 8064 of the 40320 orders leave one disc (script; `2(n-1)!/(n+1)` for odd `n`). Only for a suitable order does each loop through neighbours meet just the next. So the row is still the owner's rule.
- **The cup as a map.** A disc with nine strands `V` is not a cup of the pages, which makes *two* strands. Nor is it another map from the empty strand: before the choice of the vacuum there is none to an odd number of `V`, for any `q`. After it the page `sm-neutrino` (item 3) has one to a single `V`, the Higgs value. Its ninth power is a product of nine single maps and not one disc with nine strands. So this is a picture of the surface and not a diagram of the category. That "an observation has two closings" therefore gives no reason for two sheets.
- **The half turns** are put in. With flat strands the same two discs give a sphere with `n` holes. I found no page that gives a strand one half turn here.
- **The product.** Nine strands give `[9]` as places of one letter and `[10]` as the sorted strand. These are two readings of the *same* strands and not two factors.

Compared with the frame of `universal-frame`: that one is the page object, but it is a statement on handles and has no cup and cap with `2g+1` strands. Neither gives one `V` for each loop (section 5a).

**Area form and volume form.** The claim: `W` closes all five letters with its volume form, three discs, which gives `T(3,5)` and genus 4; `V` closes the same surface with its area form, two discs, which then needs nine strands. So nine would not be put in.

*What survives:* the arithmetic. With `N = d+e` strands on `d` discs, `2g = (d-1)(N-1)`, and `n = 1 + 2g/(e-1)` strands on `e` discs have the same Euler number. The swaps differ by `d-e`. For `(3,2)`: ten and nine. The corner `Λ²V ⊗ Λ³W` is neutral by axiom S1.

*Where it breaks:*
- **Discs are counted in two ways.** For `V` the two discs are two *closings*, a cap and a cup, each of degree two. For `W` the three discs are the *degree* of one closing. If a disc is a closing, `W` also has two. If a disc is a letter, one is back at "letters are sheets". For Bring's three sheets the page denies this, and the page's own curve with letters as sheets gives `T(3,3)` (`2027-01-02-blow-up-from-the-sphere-to-the-strand-surface.md`, 10.1, draft #23047).
- **Five strands through the closing of `W`.** The volume form joins three. That five run through is put in, and it puts in the genus.
- **"Only together"** holds for `V ⊗ V` against `W ⊗ W ⊗ W`. But `V ⊗ V*` closes alone.
- **The same surface** means the same genus and one edge, no more.
- **Other degrees.** For `e < d < 9` the number `n` is whole and both sides have one hole only for (3,2), (4,3), (5,2), (7,2), (7,3), (7,4), (8,5) (script). For `e = 2` it is `n = d²`, for odd `d`.
- **The product** is not one factor from each side, as the manager says too.

So genus 4 is still put in, now as "five strands through three discs".

## 3c. Both numbers from one row (added last)

Asked by the manager. The formula was proposed by W-FSC too, and the manager checked it with full projectors for `n ≤ 5`. Much of it was on main before: `2027-01-02-one-charge-on-a-row-of-strands.md` has the probabilities of one charge on `n` symmetric strands, and the same product when a strand is *added*. New here: **no strand is added. `[n+1]` is the trace of the same `n` strands.**

Take `n` strands `V`, sorted (least cost), and close them with the trace, the last strand first. Then one letter has the weight `q`, call it `u`, and `d` has `q⁻¹`. Divided by the whole `[n+1]`, every word of letters has a share, and the shares add to 1.

> **The word `u…ud`, the other letter last, has the share `1/(q[n][n+1])`.**

*Proof.* Closing the last strand of `n` sorted strands leaves `n-1` sorted strands, so the shares of a word with `u` and with `d` added give the share of the word. (For a word with `k` letters `d` this is `q^(k+1)[n-k] + q^(k-n)[k+1] = [n+1]`.) So the first `n-1` letters are all `u` with the share `q^(n-1)/[n]`, and all `n` are `u` with the share `q^n/[n+1]`. The word is the difference, `q^(n-1)/[n] - q^n/[n+1] = 1/(q[n][n+1])`. ∎
- The identity is on main in Lean: `share_difference` and `share_difference_eq_product` (`CircuitShares.lean`), there for `n` and `n+1` wires. The meaning as one word is by hand, with a script over all words for `n ≤ 10` at one `q`.
- In two factors: the state with one different letter, `q^(n-2)/[n+1]`, times the share of its last place, `q^(-(n-1))/[n]`.
- *It is the chain again.* `1 -` (share of equal letters) is the response at the free end (`chain_response_is_share`, on main). So this is the quantity of the chain route in another dress, not a second confirmation. The flip picture (#23039) is another object: there `[n]` counts states of a second loop, here places.

**What is free in it.**
- *Not free:* the norm. The share is a diagonal entry of the projector and does not change if the letters are rescaled.
- *Free: the side of the closing together with the letter* (corrected by the checker). Closed from the left, the same projector has the weights inverted. The rule is:

> if the different letter stands at the end that is closed first, the share is (its weight)/([n][n+1]).

  The same word `u…ud` closed from the left has `q^(3-2n)/([n][n+1])`.
- *One sign is left of it, if rows nest* (the manager). Ask that a sorted row of `n` strands, with its last strand closed, is the sorted row of `n-1`. This fixes the weights once the order is given, for every `n`: with the weights exchanged, the words `u…u` and `d…d` of `n-1` letters get different factors unless `q^(2n-2) = 1` or `[2] = 0`. Two mirror images remain. Read the row in the order in which it nests. Then the change at the last strand has `1/(q[n][n+1])` if the equal letters have the larger weight, and `q/([n][n+1])` if they have the smaller. So side, order and factor are *one* yes/no: which letter is the equal one.
- *The word as an event* (the manager). Read strand by strand: after `m` letters `u` the next one is `d` with the share `q^(-(m+1))/[m+2]`. So the word is "**the first change comes at strand `n`**". The shares for `n = 2, 3, …, M` add up to `q/[2] - q^M/[M+1]`. This describes the word well. It does not pick `n`, since the change can come at every strand, and I found no page that reads a row in this way.
- *Free: the word, or that the change comes at the last strand.* It is one of `2ⁿ`, found with the target known, and for `n > 2` the word `d…dud` has the same share. If only the last letter is read, the share is another number, a sum over all words that end in `d`. If only the first is read, it is `1/(q[2])` (the manager; corrected by the checker). The whole row has to be read.
- *Only for `V`.* For three letters the whole is `[n+1][n+2]/[2]`.

**One closed diagram with the value `[n][n+1]`?** Any map on the sorted strand that respects `V` is a number (`q` generic). So its closure is this number times `[n+1]`, and the question is only where the number `[n]` comes from.

| Candidate | Value |
|---|---|
| sorted strands, closed | `[n+1]` |
| take one strand out, put it back at each place with a factor `q` for each crossing, sort, close | `q^(n-1)[n][n+1]` |
| the same, divided by the weighted number of places `q^(n-1)[n]` | `[n+1]` |
| one letter changed and changed back, `EF`, closed | `q[2]²` for `n = 2`, so not `[n][n+1]` |
| norm of the state with `k` letters different | `[n choose k]` |
| two loops with `n` and `n+1` *states*, linked once | `[n(n+1)]` up to sign |

**Against it.**
- *Can an observer read a word?* The pages say that what does not depend on the observer is a closed diagram (`observation-closure-reading`). A single word is not one: it needs the letters, and so the choice of the vacuum. The page `stationary-measure-is-pivotal-trace` gives shares to words, but of strands that are *not* sorted.
- *The far end is the least likely place.* For `q > 1` the share of the last place is the smallest of the `n`. I know no reason why light should sit there.
- *Sorted strands are not the vacuum.* The note on main says it: nine odd strands with two letters are not the empty strand, and the symmetric state needs its own reason.
- *Which letter?* If `d` is the neutral letter (draft #23043), the word has eight charged letters and one neutral, not one charged letter.
- *Strength.* A share is not yet the coefficient of `ħc/r`. Section 6 of the note on main has the reasons. Nothing here changes them.

## 3d. Why genus 4, so why nine

The manager's answer: genus 4 is the least genus of a surface on which all permutations of five letters act, keeping the orientation. So nine is `2g+1` for five letters.

*This is on the pages and on main already.* `intro-key-results` and `brings-surface-example` say: genus 4 comes from two choices, the symmetry `S₅` and the least genus that allows it. (Lean: `s5_free_hypermap_least_genus_four`, in `S5MapLeastGenus.lean`: at least 4, for a free action on a connected map that keeps the orientation.) For other numbers of letters `2027-01-02-genus-from-the-braid-clock.md` has the table:

| Letters `N` | Least genus | Power sums | `2g+1` of the least |
|---|---|---|---|
| 3, 4 | 0 | 0 | 1 |
| 5 | 4 | 4 | 9 |
| 6 | 49 | 49 | 99 |
| 7 | 169 | 481 | 339 |

(`N = 4, 5, 6` computed again here; 169 and not 136 for seven letters.)

So for the strength of light, genus 4 is **not a new choice**. It is taken over from the book, with its two choices.

**The decisive point stays open.** The symmetry exchanges *all five* letters. The page `brings-surface-example` speaks of the five coordinates of the curve and of a rank-2 bundle over it, not of the letters of V and W. If the letters are those of V and W, a symmetry that turns a letter of V into one of W is against what independent strands allow. With the moves inside V and W alone, each strand on its own gives a sphere, genus 0. This too is in the note on main. I found no page that allows the exchange before the vacuum is chosen. On `joined-strands-su5` the five letters belong to *one* strand, and the page treats this as another theory.

**Later the same day:** `2027-01-02-what-brings-five-are.md` finds a way without the exchange. Read the five as *values* of an operator that keeps V and W, with an order inside each strand. Genus 4, and so nine, then needs one joint condition each of degree 1, 2 and 3, and not the symmetry of five letters.

## 4. Is a configuration a state? (S4)

- *At `q = 1`:* yes, up to a factor. A form of degree `n` in the two letters of `V` has `n` zeros on the sphere, and every set of `n` points comes from one form (standard).
- *At real `q`:* not as it stands. The two letters no longer commute, and a form does not split into points without an order. What remains are the states with `k` letters up and `n-k` down. They are exactly the configurations *that the dilation keeps*: `k` points at one end and `n-k` at the other. There are `n+1`, with the weights `n, n-2, ..., -n`, each once.
- So a loop of `n` strands does count configurations: those at rest under the Wick step. This is the best reason I have for "the loop runs over each state once". It does not say why the vacuum has such a loop.

**Two dictionaries, one apart.** They must not be mixed.

| | nine points | ten points |
|---|---|---|
| a strand for each *point* | 9 strands, `[10]` | 10 strands, `[11]` |
| a strand for each *curve* between neighbours | 8 strands, `[9]` | 9 strands, `[10]` |

The manager's pair of 8 and 9 strands is either 8 and 9 *points* (first row) or 9 and 10 *points* (second row). The second fits genus 4 better: nine points in the window and the tenth at infinity, or all ten in the window. In general `[2g+1][2g+2]`.

## 5. One picture or two? (S6)

Let the observer hold one of nine points. In the strand language nine strands split into eight and one. This does explain the single `V` and the neighbours 8 and 9. But it is *one* loop of nine, seen as eight and one. Closed, it gives `[10]`, and compared with the eight it gives `[10]/[9]`. The product needs two loops that do *not* share their points, and that is 17 points and not 9.

The product does come from a comparison: with one point more, the answer at the end of the chain goes from `[8]/[9]` to `[9]/[10]`, apart from the factor in front. The difference is `1/([9][10])` (`response_step`, `step_q`, Lean, for every `n`). So the picture with points is:

> The last swap point moves from infinity into the window. What the free end answers changes by `1/([2g+1][2g+2])`, up to the factor `q`.

This is the known chain, now with a meaning for 9 and 10 as numbers of points. It is not a new derivation.

## 5a. Least cost (added after the rules; lead shared with the swarm W-FSC)

W-FSC, relayed by the manager: put one `V` on each of the `2g` handle loops; among whole strands only the one with `2g+1` states has the loop value `[2g+1]`. Why this part? The manager: because it costs least, if a cap with a cup between neighbours costs. The manager also found that the determinant of section 3 is not `[9]` for the tree of `T(3,5)`, and asked what least cost gives there.

**Result: the same nine states, for a row or a tree.** Let the strands stand at the corners of a tree drawn in the plane, and let each edge carry a cap with a cup. The states on which all of them vanish are `n+1`, those of the one strand `Symⁿ V`.
- *Proof.* Where the cap-cup of an edge is zero, its crossing acts by the one number `q`. The crossings along the edges of a plane tree generate the braid group, and all are conjugate to each other. (The checker's argument: let `x-y` and `y-z` be neighbours in the order round `y`. Conjugating the crossing of `x-y` by that of `y-z` gives the crossing of an arc `x-z` beside both. This slide keeps a plane tree, the group and the conjugacy class. Slides turn every plane tree into a path, and the disc can be moved so that the path is the row.) So every crossing acts by `q` on such a state (Lean `least_cost_iff`, and `conjugate_same_scale` for the single step: for a group acting on a set, with a commutative group of scales; so over every commutative ring in which `q` is a unit), also those of a row. For a row the count `n+1` is standard: the states are fixed by their value on ordered words. ∎
- *Check:* eight strands at `q = 3/2` (mod a prime): 9 for the row and 9 for `E8`. Two separate pieces give more: two pairs have 9 instead of 5.
- Here the tree joins *strands*. That is not the tree of *loops* in section 3a, whose crossings form another group without strands. For strands only *connected* is used, and a row is not needed. For every genus: `2g` loops give `[2g+1]`, one loop more gives `[2g+2]`.

**What it does not explain.**
- *Loops and strands.* In the usual dictionary a turn along a loop is a crossing *between* two strands, so eight loops in a row belong to nine strands. Least cost of nine strands gives `[10]`. "One `V` for each loop" is another dictionary, and no page that I know gives it.
- *Letters in a word.* The manager notes that `n` letters of the quantum plane with the one rule `yx → q xy` have `n+1` normal forms (`gs-normal-form-basis`), and that `V ⊗ Symⁿ⁻¹ → Symⁿ` is one step of the Koszul complex. Right, and there the row comes for free. But nothing stops at eight letters. As loops, 8 = `2g` comes for free and the row is the owner's rule. As letters, the row is free and 8 is not explained. I found no page map that keeps both.
- *The two counts disagree for the tree.* The determinant of the loops is 1 at `q = 1`, and the states of least cost are nine. For the row both are nine.
- *The cost.* For real `q > 0` a cap with a cup is a non-negative operator, so zero is least if it *costs*. The page `sorting-color-energy` supports this sign: the ordered pair (`Sym²`) has energy 0, and a disordered pair costs `q + 1/q`. The operator `q - σ` has exactly these two values, and it is the cap with the cup (found by the manager). Three limits:
  - The page gives a price for a *swap*, `inv(π)(q + 1/q)`, which counts all pairs out of order. The sum over neighbours is another quantity. Both are zero only on what is ordered.
  - It is a statement about observation. No page says that the vacuum has this energy. The turn of a strand orders the parts the other way and is least where everything is closed (the manager's count, not checked here). I found nothing on the pages that decides between the two, so this stays open.
  - No element of the algebra turns a disordered pair into an ordered one (item 2 of the page). One can only select the ordered part. So "each outcome once" follows if one selects it, and not from the trace, which counts all parts.
- *One `V` for each loop, from the handles.* The manager's proposal: the frame `A` of `universal-frame` belongs to one handle, its part on the fundamental strand is `V ⊗ V*`, so `g` handles give `2g` strands in a row. The count is right. But the loops do not act on it as crossings. Of the two loops of a handle one acts on each part `X ⊗ X*` by a number, and the other mixes the parts (Lyubashenko, from memory). So the part with `X = V` is not kept. Also `2g` loops in a row give the braid group of `2g+1` strands, and `V` to the power `2g` carries that of `2g`. It is not the same row, and "only the part `V`" is a choice.
- *The product* again needs two separate loops, or the comparison of `2g` with `2g+1`.

**Points, loops or least cost?** Keep the loops of section 3a. No point has to be held, no dictionary "one `V` for each loop" is needed, and it is already on a page. I would not use "the observer holds two points": it is fitted to the numbers.

## 6. Shapes (S5)

**The number.** `3g-3 = 2g+1` only for `g = 4`. So shapes and points agree there by chance of the two formulas.

**The weight.** On Bring's surface the nine shapes are products of three forms on one sphere and three on the other. Their cap weight is `[3][3]`, not `[9]`.

**A true map, for the finite group.** The second three-dimensional representation sits in the binary forms of degree 6. Multiplying by the forms of degree 2 gives the forms of degree 8, and this is one to one onto all nine (script, exact). So nine shapes and the strand of nine states are the same for the icosahedral group, by a real map and not only by equal characters. But the second factor consists of sums of different cap weights. So the map does not carry the cap weight, and `[9]` does not pass over. At real `q` the finite group does not act on the strand.

**The nine cutting loops.** They are the edges of a network with 6 vertices. For nine equal steps one would like a symmetry that turns them in one cycle. There is none: its third power would have to fix all six vertices and turn three parallel edges, and a connected network of genus 4 has no three parallel edges (by hand). The most even network, three corners joined to three, gives 3 x 3 again.

**Which page counts shapes?** None that I found. The probe space of `def:observation` is a span of braid words that the observer chooses. It contains no shapes of a surface.

## 7. What is still chosen (S7)

For the loops in a row, in the order of the steps:

1. Strands are a row of loops (the owner's rule).
2. The surface is such a row, closed by discs. With 1 this gives `2g` and `2g+1`.
3. Genus 4, from Bring's surface. This is the book's, with two choices of its own (section 3d).
4. One letter is different from the rest, with the phase `q²` at each place. The ninth loop has the same phase.
5. The answer is read at the free end, as the change from one row to the other.
6. The factor in front, `q` or `1/q`.
7. This number is the strength of light.

Seven. The page `coupling-as-chain-response` also lists seven. The flip note has five, where "8 strands" is one entry and covers 1 to 3. The lists are not cut equally fine, so the numbers say little. What is gained: eight loops, nine places and the second length follow from 1 to 3, and no longer from "a longest chain of shortest loops" and "add one loop". What is not touched: 4 to 7.

**With section 3c** the comparison of two rows and the free end fall away. New are: the nine strands are `V`; they are sorted; they are closed by the trace; the whole word is read; the change comes at the last strand; which letter is the equal one (this was `q` or `1/q`). The row, the disc and the strength stay. That is nine, and genus 4 comes from the book with its two choices. Cut this finely, these are **not fewer** choices than before. What is gained is one object instead of two.

## 8. Checks and limits

- Script: `computations/audits/why_nine_states.py`, whole numbers and fractions only. Lean: [`QOU/StandardModel/LeastCostStates.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/LeastCostStates.lean), three theorems, no `sorry`. The theorems of the chain are on main.
- The map in section 3a is linear algebra (Cauchy and Binet); the determinant itself is `chainDet_geom` in Lean. I did not search whether a page already has the places.
- By hand: the argument on the constant step, sections 4 and 5, the cutting loops.
- The map in section 6 uses Klein's form `xy(x¹⁰ + 11x⁵y⁵ - y¹⁰)`. It splits the forms of degree 6 into 3 + 4. That the 3 is the second one and not `Sym² V` is standard (spin 3 under the icosahedral group is `3' + 4`).
- The note was first written before the manager's third message. Sections 2, 3a to 3d, 5a and 7 are from after it.
- **Literature**, from memory: crossings along a plane tree generate the braid group (Sergiescu 1993; argument in 5a); deformations of `x^p = y^m` and their weights (Milnor; Brieskorn); forms and points on the sphere (Majorana); Klein's book on the icosahedron. `H⁰(2K)` of Bring's curve as `4 + 5` is from the manager's message and agrees with forms of bidegree (2,2) on the quadric. Not searched: whether the last map is in print.
