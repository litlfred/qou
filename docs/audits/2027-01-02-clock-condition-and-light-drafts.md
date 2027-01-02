# Draft texts: the clock condition, and light as the turning of the line

Date: 2027-01-02. Status: **draft texts and an impact list**. No page is changed. Work item `qou-vwl3`.
Owner, 2027-01-02, on a card, relayed by the swarm manager: *"what is impact of the slected? clock condition seems like cohernecey condiition on QOU itself, no? in order to hold mulitple fundametnal strands, interetewined or not..."*, with the choices "Add the clock condition" and "Add light as turning of the line".
Follows `2027-01-02-conditions-on-the-field-of-light.md` (#22980).

## 1. Rules, fixed before the results

- **D1. One clock.** I prove or refute: in any balanced category the natural automorphisms with the product rule of `T^n` are `T^n` times a symmetry of charges. For two strands I say when separate clocks are possible, in three cases: they do not see each other, they meet by a phase, they act on each other by a force.
- **D2. Texts.** Each draft is stated first for any strands `V_i` and lines `L_i`, then for the Standard Model. New words are named and counted. What is proved, chosen and open is marked in the text.
- **D3. Light.** The category after the vacuum's choice is described. What is inherited and what is new data is listed.
- **D4. Impact.** Pages are searched and the ones that matter are read. For each of the two texts: what changes, what is contradicted, what becomes provable, what is given up, and whether a stated number moves.
- **D5.** No number is fitted. If a stated number and a draft do not fit together, I say so and do not choose `f` to repair it.

## 2. Answer

1. **The owner's reading is right for half of the condition.** A category has one clock. One number `n` of turns serves every object, and no axiom is needed for that (`def:categorical-time`).
2. **The clock is unique.** Anything that keeps time the way `n` turns do is `n` turns, times a symmetry of charges. This is proved for every balanced category.
3. **"Intertwined or not" decides the rest.** If strands do not see each other, or meet only by a phase, each can have its own number of turns. The category does not forbid it. Strands that act on each other by a force share one number, if their meetings are counted by one number as well. **Strands that are coherent and bound to a line, and stay so after the turns, share one number too.** That is the case of the Standard Model.
4. **So the new part of the clock condition is small:** the weight of a face is a reading of this clock. What stays open is how many turns `f`, and their direction.
5. **Light** as the turning of the unbroken line can be stated for every datum with a neutral direction. It needs one new number in the general case. Under one scale this number is `q^(3/4)`.
6. **No stated number moves.** Three places on the pages do not fit without a decision (section 6). The strongest is the length at which the three strengths are equal.

## 3. What is proved (D1)

Notation: `T^n` is `n` turns, `M` is a meeting of two objects (a full turn of one around the other), and `t` is an automorphism of the identity functor, that is, one natural invertible map `t_X` for each object. Lean: `QOU/Foundations/OneClock.lean`, no `sorry`.

**1. The clock is unique up to charges** (`product_rule_iff`). Let `t` be as above and `n` a whole number. Then `t_{XY} = M^n ∘ (t_X ⊗ t_Y)` for all `X`, `Y` exactly when `t = T^n · χ` with `χ_{XY} = χ_X ⊗ χ_Y`.
*Why:* `T^n` has the same rule. In the quotient the meetings cancel.
Such a `χ` is a symmetry of charges: on a line `L^n` it is the number `χ_L^n`. If the duals have turns equal to those of the strands, and `t` has this property too, then `χ` is equal to its own inverse, so on strands that are irreducible it is a sign. Setting it to 1 is a choice.

**2. Strands that do not see each other.** Take the product of sectors, for example `⟨V⟩`, `⟨W⟩` and `⟨L⟩`. Then `t = T^a` on the first, `T^b` on the second and `T^l` on the third is natural for **every** `(a, b, l)`. This uses that every morphism respects the sectors, which is what a product of sectors means. A further morphism between sectors would tie them. Each sector has the product rule with its own number. Only the demand of *one* rule for all pairs, those in different sectors included, would make them equal; and where `M = 1` that demand is the only thing that says so.

**3. Strands that meet by a phase.** The same holds. A phase is a number on every pair, and a third number `k` of meetings can be used for it. So *a nontrivial meeting alone does not tie the clocks*. This corrects the first reading.

**4. Strands that act by a force** (`force_one_clock`). Take three strands `X`, `X'`, `Y`. Let `t` count `j` meetings between `X` and `X'`, and `k` between their pair and `Y`. Then `M_{X,X'}^(j−k)` commutes with `M_{X',Y}`. So `j = k`, unless some nonzero number of meetings of the first two commutes with a meeting of the last two. For phases it always commutes. For one Hecke strand three times, with `q` not a root of unity and `d ≥ 2`, it does not: otherwise the two crossings would commute, and on the part `(2,1)` they do not.
*From meetings to turns (by hand):* the theorem speaks about numbers of meetings. Let `a` be the turns of `V` and `b` those of `W`, and let `V` and `W` meet with one number `k` for all their products. With `X = X' = V` and `Y = W`, the number `j` is `a`, so `a = k`. With the roles exchanged, `b = k`. So `a = b`.

**5. Bound strands** (`bound_clocks`, `bound_one_clock`). Let `V` and `W` be bound to `L`. Take `a` turns for `V`, `b` for `W` and `l` for `L`. Ask that the charged strands are still bound: the scale of a full turn of two like strands equals the number of a full turn of two unlike ones. Then
`v^(2(a−l)) = 1` and `w^(2(b−l)) = 1`,
where `v` and `w` are the scales with which `V` and `W` cross themselves. If these are not roots of unity, **`a = b = l`.**
*Why:* before the turns, the line makes up exactly for the scale of the strand. If the line turns more or less often than the strand, it makes up for too much or too little.
In the Standard Model `v² q = 1` and `w³ q = 1`, so it is enough that `q` is not a root of unity. An exact check in fractions for degrees 2 to 5 and turns from −4 to 4 found no exception.

**Scope.** Item 5 uses the demand "still bound after the turns". It is natural, but it is a demand. Without it, separate clocks for `V`, `W` and `L` contradict nothing in S0 to S2. By the page on "bound", at most two strands can be bound to one line in the full sense. For more strands there is the weaker condition on like strands only. Alone it does **not** tie the clocks: with volume forms it gives the one equation `(a−l)/d = (b−l)/e`, which has the solution `a = −5`, `b = −6`, `l = −3` in degrees 2 and 3. Ask in addition that the strands are still *coherent* after the turns. Their ratios become `t^a` and `t^b`, so `a = b`. Then `a = l` if the degrees are different. For equal degrees `l` stays free.

## 4. Draft: the clock condition (D2)

### 4a. Volume 0, after `def:bound-to-a-line`

One definition is unavoidable, since the weight of a face is named nowhere. It has one new name for the datum (*face weight*) and one for the condition.

> **Definition (Face weight; on the clock).** Let `C` be a balanced category with duals, in which a strand and its dual have the same turn. A **face weight** is an automorphism `w` of the identity functor of `C`, with `w_{X*} = (w_X)*`. It is the factor with which a face carries the object `X`. It is **on the clock** if there is a whole number `f` with
> `w_X = T_X^(−f)` for every `X`.
>
> **What it says.** A face that carries `X` costs `f` turns of `X`, backwards. The clock belongs to the whole category, so there is one `f` for all strands, whether they see each other or not. The number `f` and the direction are data: the clock does not choose them.
>
> **What it does not say.** It gives the cost and not the number of states. For a strand with more than one letter, the sum over `X` also needs the dimension and the character of `X`. A category has no faces; where they are is the lattice, and that is a separate assumption.

> **Proposition (One clock).** *1. An automorphism `w` of the identity functor satisfies `w_{X⊗Y} = M_{X,Y}^(−f) ∘ (w_X ⊗ w_Y)` for all `X`, `Y` exactly when `w = T^(−f) χ` for a monoidal automorphism `χ` of the identity functor.*
> *2. Let two Hecke strands be bound to a line `L`, with scales that are not roots of unity. Count the full turns of the strands and of the line with whole numbers `a`, `b` and `l`. If the charged strands are still bound, then `a = b = l`.*

Item 1 says why the turn is the right cost: it is the only one, up to a sign on charges, that is conserved when two objects meet. Item 2 is the owner's point: **coherent and bound strands cannot have separate clocks.**

If a shorter text is wanted, the definition can be one sentence on the page `def:categorical-time`: *"A weight `w_X` for the faces of a lattice is on the clock if `w_X = T_X^(−f)` for one whole number `f`."*

### 4b. The Standard Model

One line, as a new clause after S2, and "and a face weight `w`" in the list of data:

> - **S3** *(One clock)* The [face weight](#) `w` is on the clock: `w = T^(−f)` for a whole number `f ≠ 0`. This clause is an assumption of this paper.

*Where to put it.* (a) As S3, which is what the owner chose. It can be stated in `C`, because a face weight is a family of maps in `C`. (b) On the page "What the axioms leave out", as a third further assumption beside "Local phase". I recommend (a). Then "S0 to S2" stays correct wherever it is used, since nothing in S0 to S2 changes.

*One more word is needed on a reading.* That the weight `w` belongs to the gauge fields of row 1 to 3 is part of N64 and not of S3.

## 5. Draft: light as the turning of the unbroken line (D3)

### 5a. In general

Let `V` be a strand of degree `d`, bound or not, and let `V_y = V ⊗ L^y` have a letter without charge. The choice of the vacuum is this letter.

- **The category after the choice.** It is a category `C'` with a functor `F : C → C'` that keeps tensor products and sums, and in which the chosen letter becomes the vacuum: `F(V_y) ≅ ∅ ⊕ V'`, with `V'` of degree `d − 1`.
- **The unbroken line.** `E = det V'`. Since the vacuum letter has no charge, `E ≅ F(det V_y)`. If the volume of `V` is the vacuum, then `E ≅ F(L^(dy))`. So no new line is invented: *it is the line of `dy` units of `L`, seen after the choice.*
- **What is inherited:** objects, tensor products, duals as objects, and the charge `Q` that counts `E`.
- **What is not inherited: loop values and the clock.** The loop of `V` is `q + q^(−1)` for `d = 2`, while two lines with the usual loop give `1 + 1`. So the way duals close up, and the turn, are new data too. The turn of `C'` is not the image of the turn of `C`.
- **What is new data: the crossing of `C'`.** `F` does not keep crossings. Before the choice `L^(dy)` turns around an object by its hypercharge. After it, `E` must turn by the electric charge. For a letter of `V_y` these are different. The reason is that the crossing of two letters of `V` contains an exchange, and the choice cuts it. For lines the new crossing is one unit `u`: `E` crosses itself by `u`. With the usual loop value 1 for `E`, this `u` is also its turn. A functor of this kind is known from restricting to a smaller quantum group; it keeps tensor products and not crossings (from memory).

> **Definition (Field of light).** Let `C'` be the category after the choice of the vacuum, with a crossing in which `E` meets every object by a phase. The **field of light** is the field of the line `E`. It acts on `X` by the phase operator `φ^E_X` of `E`. On an object of charge `Q` this is the number `u^(2Q)`.

> **What it says.** Light turns the phase of everything that has a charge, and it does this in step with the charge. Light itself has charge 0, so it does not turn light. This is not the definition of the photon, which is a class of elements on three strands. How the two are related is open.

New words: *category after the choice of the vacuum* and *field of light*. New data: the crossing of `C'`, its turn and its loops.

### 5b. The Standard Model

`d = 2`, so `V'` is the line `E` itself: `F(V_y) = ∅ ⊕ E`. `E` has charge 1 and is `F(Λ²V_y)`. `W_x` has charge `−1/3` on all three letters. With one scale, the part of the old crossing that the field of light sees is its projection on the electric direction:

> `u = q^(3/4)`, where `3/4 = 1/∑Q²` over the five letters with charges `1, 0, −1/3, −1/3, −1/3`.

This needs a fourth root of `q` for `E` alone. It is a choice of the crossing of `C'` and not a consequence of `C`.

**The two drafts fit together.** Put the clock condition on `V` and `L` before the choice. In units of `f ln q` the squared strengths are `g² = 4` and `g'² = 12/5`. The rule of row 1 and 2, that the parts add, gives `1/e² = 1/4 + 5/12 = 2/3`, so `e² = 3/2`. Put the condition on `E` after the choice, with the same `f`: `e² = 2 · 3/4 = 3/2`. The same. The turn of `C'` is new data, so this is a check of the choice `u = q^(3/4)` and not a consequence of `F`. With this choice the clock condition survives the choice of the vacuum, in second order of the fields and at one edge.

## 6. Impact (D4)

### 6a. The clock condition

| Where | What happens |
|---|---|
| `def:standard-model` | one more datum and clause S3; S0 to S2 unchanged |
| `rem:sm-axioms-account`, "What the axioms leave out" | "The three couplings … are not decided" becomes: they have one common number `f`, at one edge; `f` and the edge are not decided |
| `rem:weak-mixing-angle-what-is-missing` | the premise "trace action with equal weights" can be **replaced**: S3 and "bound" give `g'²/g² = 3/5` at one edge |
| 26-parameter table, rows 1–3 and 14 | `sin²θ_W = 3/8` changes its condition from the equal-norm premise to S3, N64 and second order. The number stays. Row 14 writes `sin²θ_W(0)`; the `(0)` must become "at the edge of S3" |
| `intro-named-choices` | speaks of the three axioms S0 to S2 and counts the choices. S3, the longer N64 and, for light, the choice `u = q^(3/4)` belong there; N76 stands there too |
| same page, "The term of the electromagnetic field" | "`K` is an input" becomes `1/K = (3/2) f ln q` at one edge; `f` is the input |
| `prop:split-bundle-cross-symmetry-single-norm` | stays true; S3 is a new way to meet its hypothesis |
| `sm-beyond-table`, equal-norm row | a third way to the rule is added |
| `plaquette-tiling-area-law-creutz-ratio` | says that no weight `u` is derived. It stays true. S3 would be a different `u` than the two in item 4 |
| N64 | its lattice field is one strand, `V`. S3 needs fields of `V`, `W` and `L`. **N64 has to be extended** |
| `prop:qou-canonical-action` | has no term quadratic in the curvature. No contradiction, but S3 does not come from this action |
| the two-stage threshold theorem | uses one common strength `u_U` as a free input. S3 would be a reason for it. The identities stay |

**Becomes provable:** one strength for colour and weak fields and `sin²θ_W = 3/8`, at one edge, from S0, S1 and S3 with N64, in second order and before the finite constants between lattice and continuum.
**Given up:** "light has no own term", in both forms (for all fields, and for lines only). The strength of light is then not only the answer of the charged pairs.
**Not given:** `f`, the length of the edge, `α`.

### 6b. Light as the turning of the line

| Where | What happens |
|---|---|
| `sm-qed-exchange` | agrees. "On a state of definite charge it acts by a phase in the same way" becomes a definition |
| `pieces-phase-force` | agrees. Its last sentence, "no axiom gives the strength `λ`", is **already out of date**: with "bound", `λ` is a root of `q` (`prop:strength-of-the-line`). Independent of these drafts |
| `rem:sm-axioms-account`, "Local phase" | "the photon is its mixture with the neutral weak field" gets a place where it can be stated |
| `def:photon` | unchanged. The relation stays open |
| `force-knot-identification`, part I | **does not fit**: there charge is the eigenvalue of an involution on crossings, and electromagnetism "exists in the †-structure". Here charge counts `E`, and light is a phase |

**Becomes provable:** light does not turn light; charges add; the phases of all particles are powers of one number.
**Given up:** nothing that is proved.
**Not given:** the strength of the force. A phase has no length in it.

### 6c. Where a stated number does not fit by itself

1. **The bare formula of N76.** It says `α = q^(−1)/([9][10])` as a function of `q`. The clock condition says `α = 3 f ln q/(8π)` at one edge. At `q = 1` the first is `1/90` and the second is 0. So they are not the same function for any fixed `f`. They can both stand only if they belong to different lengths, and N76 names no length. I do not choose `f` to make them agree at one `q`. **If S3 is adopted, the page needs a sentence about which length it means, or the formula stays a separate choice.**
2. **The length of equal strengths.** S3 and "bound" give equal strengths at *one edge*. The running on the pages starts from equal strengths at a very high energy `M_U`. But a page that compares N64 with data (`bring-s5-isotropy-and-lattice-greens-pole-comparison`) uses an edge of about 0.7 fm, a nuclear length. Both cannot be the same edge. Either the field lattice of S3 is much finer than the one on that page, or `3/8` holds at 0.7 fm and the running on the pages starts in the wrong place. **This is the main price, and it is for the owner to decide.** I recommend the first: the lattice of S3 has its own length, which stays free.
3. **The strong strength.** The pages fix `α_s` from a mass of the proton and run it upwards. With S3 it is tied to `α` at one edge. So one of the two inputs (`f` with the length, or the anchor of `α_s`) becomes a test. Nothing moves until the length is fixed.

No other stated number depends on these two texts, as far as my search by words shows.

## 7. What I would put to the owner

1. **Take both texts**, with S3 as in 4b, and say that the lattice of S3 has its own free length. *(recommended)*
2. Take both, but put the clock condition under "further assumptions" and not in the axioms.
3. Take only light as the turning of the line now, and wait with S3 until the length is settled.
4. Take only the proposition "One clock" into Volume 0, with no new assumption.

## 8. What was checked

- Lean: `OneClock.lean` compiled directly, no `sorry`, standard axioms only. Items 1, 4 and 5 of section 3 are in Lean. Items 2 and 3, the step from meetings to turns, the scope of item 5, the remark on `χ`, and the statement about three Hecke strands are by hand. The full library was not built.
- Exact fractions: section 3 item 5 and the numbers in 5b.
- The category after the vacuum's choice is described and not constructed. That a crossing with `u = q^(3/4)` exists on all of `C'` was not proved.
- A second reader built the Lean file from source, and corrected the scope of item 5, the step from meetings to turns, the loops of `C'`, and the impact list.
- Pages were searched by words, and the ones named here were read in part. Another page may be touched.

## Literature

- A. Joyal and R. Street, *Braided tensor categories*, Adv. Math. 102 (1993): balanced categories and twists. Cited on `def:categorical-time`.
- That two twists on one braiding differ by a monoidal automorphism of the identity is known, and is in Lean already as `twist_ratio_monoidal`. Section 3 item 1 is its version for `n` turns. I did not search for the statements on bound strands in the literature.
