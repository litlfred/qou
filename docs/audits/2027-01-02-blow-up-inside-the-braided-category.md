# The blow-up inside the braided category: one turn of the clock

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, nothing adopted.

**Asked by** the owner, 2027-01-02, relayed by swarm manager #2, verbatim: *"keep pushing on the longest row and blow-up inside braided category"*. This note takes the blow-up. Another thread has the longest row. Follows `2027-01-02-blow-up-from-the-sphere-to-the-strand-surface.md` (#23047).

## 1. Rules, fixed before the script and the Lean

- **C1. The word "blow-up"** is used only if the operation, drawn in space, is the blow-up of a point through which the strands pass. An operation that only adds a handle is called a handle.
- **C2. Inside the category** means: built from the tensor product, the braiding, the clock `T`, cap and cup. No fibre, no scheme, no finiteness unless it is named.
- **C3. General first:** any list of strands `V_1, …, V_n`, alike or not. Then `m` like strands. Degrees 3 and 2 last.
- **C4. Every premise is named**, with the place where it enters: duals, like strands, closing, finiteness, `q` at a root of unity.
- **C5. Equal numbers are not a map.** If a count of handles agrees with a genus, I say so and say whether an object or a map stands behind it.
- **C6. The manager's candidate** (one copy of the coend `A` for each handle) gets a plain answer: blow-up, cover, or handle.
- **C7. No coupling and no measured value.** A "no" is a result.

**Known before the script ran**, by hand or from a source found in a search: blowing up a point with `m` strands removes a full turn from the braid (Oblomkov and Shende say so); the steps for `T(3,5)` and their handle counts 3 and 1; the formula for the handle count. So the script only checks: (i) the recursion for all coprime pairs up to 40, with crossings, strands and handles; (ii) that the closed braids before and after the swap of sheets have the same Alexander polynomial, as a guard against an error in the moves.

The rules were committed in 61b6337f88 before the script was run.

## 2. Answer in short

1. **Yes, the blow-up exists inside the braided category, and the book already has it under another name.** Let strands `V_1, …, V_n` pass through one point. Blowing up the point takes **one turn of the clock** off the whole bundle: one factor `T` on `V_1 ⊗ … ⊗ V_n`. In words: every pair of strands meets once less, and each strand loses one turn about itself. For strands without framing only the first part is seen (section 4).
2. **It needs very little:** a tensor product, a braiding and the clock. No duals, no fibre, no surface, no finiteness, any `q`, any strands, alike or not.
3. **Cap and cup are needed for the second blow-up.** After one turn is taken off, `T(3,5)` is still on three strands. Only when the braid is closed can it be drawn on two, and then the next turn comes off. So the owner's "cap cup" belongs in this picture, at an exact place.
4. **Time does happen in the blow-up, but it is the clock `T`, not Wick time.**
5. **Each blow-up with `k` strands takes away `k(k − 1)/2` handles of the strand surface:** for `T(3,5)` three and then one, together four. This holds for all `T(p, m)`. It is a count; no map is claimed.
6. **The manager's candidate, one coend `A` per handle, is a handle and not a blow-up.** It counts the same four, and no exact step from one to the other is known to me.

## 3. Literature

- **Blow-up and braid.** Oblomkov and Shende, [arXiv:1201.2115](https://arxiv.org/abs/1201.2115): if a point has multiplicity `m`, its link is the closure of a braid `σ` on `m` strands, and the link of the blow-up is the closure of `σΔ^{−2}`. They call it well known. Seen as a quotation in a search, not read in the paper.
- **Blow-up as a loop with framing ±1:** Kirby 1978, Fenn and Rourke 1979, both cited on the page `kirby-moves-chain-surgery`. Not read here.
- **Surfaces and the coend:** Lyubashenko 1995; Ben-Zvi, Brochier and Jordan, [arXiv:1501.04652](https://arxiv.org/abs/1501.04652). Used as the pages quote them (`internal-coend-reflection-equation-algebra`), and the abstract of the second seen in a search.
- **In the book:** the clock and the meeting time (`def:categorical-time`); least strands and least crossings for a braid that contains a full turn (`positive-full-twist-braid-minimality`); in Lean, `T0FullTwist.full_twist_eq_twists`. I found no page that calls a turn of the clock a blow-up. That sentence would be new for the book; its parts are not.

## 4. The operation

Let `b` be a body: a braid on `X = V_1 ⊗ … ⊗ V_n` that ends at the same strands. Its blow-up at the point where all strands meet is

> `b ↦ b · Δ^{−2}`, with `Δ² = (T_{V_1}^{−1} ⊗ … ⊗ T_{V_n}^{−1}) · T_X`.

`Δ²` is the full turn: every pair of strands has its meeting `M = β β` once. For two strands the formula is the balancing axiom of the clock. For three strands of any kind it is in Lean on main (`full_twist_eq_twists`). For `n` strands it follows by induction from the balancing axiom.

- **Why this is a blow-up (rule C1).** Near the point, blowing up replaces the small ball by a disc bundle over the sphere of directions, with self-intersection `−1`. Strands through the point become separate fibres. On the edge of the ball these fibres are circles of the Hopf bundle, and any two of them are linked once. So `m` straight strands through the point are `m` Hopf circles, which is the closure of one full turn. In the blown-up picture they are parallel, with no turn. That is the statement quoted from Oblomkov and Shende.
- **Two forms.** For *ribbons* the blow-up takes off all of `T_X`, and the framing of each strand changes too. For strands *without framing* it takes off `Δ²`. The two differ by one self-turn `T_{V_i}` of each strand.
- **It is natural.** `T_X` commutes with every morphism, so for ribbons the blow-up of a conjugate is the conjugate of the blow-up (Lean, `peel_conj`, for `T_X` only). `Δ²` commutes with those morphisms that commute with `T_{V_1} ⊗ … ⊗ T_{V_n}`: with every braid, and with every morphism of `X` if each `V_i` is simple, but not in general. In both cases a closed braid has a well-defined blow-up once its strands through the point are given.
- **It acts by numbers on pieces.** Where a piece `Y` of `X` is simple, the turn is the number `θ_Y / (θ_{V_1} ⋯ θ_{V_n})`. For `m` like Hecke strands this is the power of `q` on the page `young-symmetrisers-over-any-ring`. For two strands the numbers are `q²` and `q^{−2}`; for three, `q⁶`, 1, `q^{−6}`.

**The exceptional divisor as an observer.** Let a closed loop `Y`, made with a cup and a cap, go round the bundle `X`. This is a natural endomorphism of `X` too: it reads off a number on each simple piece. The Kirby move says that a turn is a weighted sum of such loops. At a root of unity the weights are the Kirby colour, which is on the page. For real `q > 1` and the `SU(2)` strands:

- **No finite sum of loops is a turn on all bundles at once.** On the piece with `k` states a loop with `j` states gives `[jk]/[k]`, which grows at most like a fixed power of `q^k`. The clock gives `q^{±(k² − 1)/2}`, with a square in the exponent. For the sign `+` it grows too fast. For the sign `−`: a finite sum, times `[k]`, is a Laurent polynomial in `q^k`, and unless it is zero it cannot fall faster than every power of `q^k`. ∎
- On one given bundle only finitely many `k` occur. There a finite sum works, by interpolation, with coefficients that depend on the bundle and need division.

So "an observer with cap and cup on the exceptional divisor" has an exact meaning: a loop round the bundle. One loop reads the piece. The full turn is the clock, and for general `q` it is the simpler object of the two.

## 5. The chain for `T(3,5)`, and for all `T(p, m)`

Write `δ = σ_1 ⋯ σ_{p−1}` on `p` like strands. Then `δ^p = Δ²`. Lean: `three_peel`, `three_swap`, `peels_eq`.

| step | strands | word | crossings | what is used |
|---|---|---|---|---|
| start | 3 | `(σ_1σ_2)^5` | 10 | |
| blow-up | 3 | `(σ_1σ_2)^2` | 4 | one turn of the clock, no closing |
| redraw | 2 | `σ_1^3` | 3 | **closing** by cap and cup, like strands |
| blow-up | 2 | `σ_1` | 1 | one turn of the clock |
| redraw | 1 | none | 0 | closing |

In the redrawing, `σ_1σ_2σ_1σ_2` becomes `σ_1^3σ_2` under any trace. The last strand is then a curl, which closing turns into a factor `T_X^{±1}`. On an open bundle this step does not exist. It also needs all strands alike, while the blow-up itself does not.

**General.** For coprime `p < m`: take off turns while `m > p`, then close and change the roles of `p` and `m`. This is Euclid's algorithm. The blow-ups have `k_1 ≥ k_2 ≥ …` strands, and

> `∑ k_i(k_i − 1) = (p − 1)(m − 1)` (Lean `peels_eq`; checked for 450 pairs).

The right side is twice the genus of the strand surface. So a blow-up with `k` strands accounts for `k(k−1)/2` handles: **one for each pair of strands, for the turn they make around each other.** For `T(3,5)`: 3 + 1 = 4. For `T(2,9)`: 1 + 1 + 1 + 1. For `T(N−1, N)`, the braid in the plane of Bring's own cone, a single blow-up with `N − 1` strands does all.

The page on least strands applies as long as a full turn is left: a positive braid that contains it has the fewest strands and the fewest crossings. So the number of strands in each blow-up is not a choice. The chain is the one that always works with the fewest strands. Here least action, as fewest crossings, is satisfied. It does not select the curve.

**Against the weighted picture of #23047.** The blow-ups with 3 and 2 strands are the divisors (1,1) and (2,1). The divisors (3,2) and (5,3) are blow-ups where only **one** strand passes. There the clock acts as a framing of that strand, `T_X`, and no pair meets. So the divisor with the orders 9 and 10 takes no handle and no crossing. Inside the category it is not distinguished.

## 6. The coend: one `A` per handle?

`A = ∫ X* ⊗ X` is on main inside the category. For a surface with one hole and `g` handles the literature has two objects:

- `A^{⊗g}`, whose maps to and from the strands are the **states** of the surface (Lyubashenko);
- an algebra on `A^{⊗2g}`, the **operators**, one `A` for each loop (Ben-Zvi, Brochier, Jordan).

**(1) Is it a blow-up?** No. Blowing up a point of the cone puts in a sphere and lowers the turn of the braid. Tensoring with `A` adds a handle to a surface. The cover from Bring to the sphere is a third thing. The agreement is this: the two blow-ups of `T(3,5)` account for 3 and 1 handles, so the objects would be `A^{⊗3}` and then `A^{⊗1}`. A rule "blow-up with `k` strands goes with `A^{⊗k(k−1)/2}`, one copy for each pair" fits every `T(p, m)` **by count**. I have no map that realises it. Such a map would have to send a meeting `M_{X,X}` of two strands to a state in `A`. The universal property of `A` does send `M_{X,Y}` to a pairing on `A`, so there is a place to begin. Nothing more is claimed.

**(2) Choices and finiteness.** The genus is fixed by `p` and `m`. One hole is fixed by `p` and `m` being coprime. For finite categories, Lyubashenko's `A^{⊗g}` carries the moves of the surface. For general `q`, `A` lives in `Ind(C)`. The object, its Hopf structure and the clock survive. The operator that exchanges the two loops of a handle needs an integral, and a pairing on `A` without kernel, so it is not available in general. The second version does not need finiteness. Neither is needed for the blow-up of section 4.

**(3) Which genus for general degrees?** Only `(d − 1)(N − 1)/2` comes out of the blow-ups, with `d` strands and the power `N = d + e`. The genus of the power-sum curve does not: for `N = 6` it is 49, while the braid in its plane, `T(5,6)`, gives 10. For `N = 5` it is 4, against 6 for `T(4,5)`. So the two roads to genus four stay different. That `d` strands with the power `d + e` is the right braid remains chosen.

## 7. Time

- The pages define the clock `T` inside the category, with no temperature: "the time operator `T` is there before transcription". The blow-up takes off one tick.
- After transcription the pages read the clock as the turn along the Hopf fibre, and say that this is a reading. It agrees with section 4, where the strands through the point are Hopf circles. It also agrees with #23047, where the radius belongs to this loop.
- Wick time, the thermal step, needs a fibre and two torus weights. It plays no part in the blow-up.

So of the sentence "Wick time is happening inside of this blowup" this much is exact: **one turn of time is what a blow-up removes.** The word Wick has to go.

## 8. A question from the manager: a row of length 8 or 9 in `H_5`

*Is there a natural row of 8 or 9 operators, each braiding with the next and commuting with the others, in the Hecke algebra `H_5` that acts on Bring's cone?* **No**, where `H_5` is a sum of matrix algebras over ℂ. A row of 8 is a homomorphism of the braid group on nine strands into the units of `H_5`. The simple pieces of `H_5` have dimensions 1, 4, 5 and 6. By Formanek 1996 (*Braid group representations of low degree*; from general knowledge, not read) an irreducible representation of `n ≥ 7` strands of dimension below `n − 2` has dimension 1. For nine strands the bound is 7. So on every simple piece only dimension 1 occurs in the steps of a composition series. The commutator subgroup of the braid group on at least five strands is equal to its own commutator subgroup, and its image is unipotent, so that image is trivial. Hence all 8 operators are equal. The natural row in `H_5` has length 4: its generators. ∎
This says nothing about rows of curves on the surface itself.

## 9. Choices and gaps

**Chosen:** the braid `T(d, d + e)`; that its strands are alike; that it is closed.
**Not chosen:** the turn, the number of strands in each step, the order of the steps, the handle count.
**Open:** a map behind "one `A` for each pair of strands"; whether the book wants to call a turn of the clock a blow-up; why an observation should take turns off at all. I know no page that gives a reason for the last.

**Checks.** Lean: `QOU/PreTranscription/T0BlowUpTurn.lean` and `QOU/BringsSurface/BlowUpHandles.lean`, each compiled on its own with Lean 4.35, no `sorry`, axioms at most `propext`, `Classical.choice`, `Quot.sound`. Script: `computations/probes/blow_up_braided/peel.py`; all checks passed, and the closures before and after four swaps have equal Alexander polynomials. By hand: sections 4, 6 and 8, and the induction to `n` strands.
