# One V between two loops: which letter, and is the share a divider?

Date: 2027-01-02. Status: research note. Work item `qou-vwl3`. No page text. Follows section 10 of `2027-01-02-tetrahedral-flip-and-light.md` (#23039).

Setting: a loop of `n-1` and a loop of `n` strands lie side by side. They join to the colour `x = 1, 3, …, 2n-1`, each once. A state of weight `w` has the share `q^w/([n][n+1])`. For `w = -1` this is the form of the bare formula, `1/(q[n][n+1])`.

Questions of the swarm manager: (1) is "one V joins them" the strand of an observer on the sphere `P(V)`; (2) which page rule singles out the letter with weight `q⁻¹`, for V or for its dual; (3) is the share the share of a divider on a page, so that no field of light on faces is needed.

**Rules.** The answer is read from the pages; the value is not used. If the pages give `q`, that is the result. A picture is called a picture. The formula and the target were known to me, so nothing here is blind. All steps are by hand unless marked.

## 1. Answer

1. **The letter: the pages give `q⁻¹`.** The Higgs strand of the pages is V with its charge, not the dual. Its neutral letter is the lower one, with weight `q⁻¹`. This uses the page's sign of the charge and its side for closing the trace.
2. **One V: a reading, not a reason.** The Higgs value of the pages lies in one strand V. That puts "one V" and "which letter" in one statement: *the strand between the loops is the Higgs strand in its vacuum value.* No page says that two vacuum loops join to it. For the observer on the sphere I found no page.
3. **The share is a divider, and needs no light on faces.** It is the product of two shares on main: the strongest of `n` parallel wires and the weakest of `n+1`. But no page says that this divider is the one of the vacuum. The gap is the same as before.

## 2. The letter (question 2)

| Step | Page |
|---|---|
| `H = V ⊗ L^y`: the Higgs doublet is one strand V with its charge | `sm-neutrino`, item 2 |
| V with this charge has hypercharge `+1/2` | `sm-charge` |
| `Q = T₃ + Y`, so the letters of H have the charges 1 (up) and 0 (down) | `sm-og-hypercharge`; the same two charges on `field-of-light` |
| the weight is `q^(2T₃)`: up `q`, down `q⁻¹` | `higgs-doublet-one-strand` |
| the trace gives the hole `q⁻¹` and the particle `q` | `stationary-measure-is-pivotal-trace` |

So the neutral letter of H has the weight `q⁻¹`. The last two rows agree: the charged letter is the particle, the neutral one the hole.

**The sign trap.** For the opposite charge the neutral letter has the weight `q`. This is the dual of H, and also the lepton doublet `V ⊗ L^(-y)`, whose neutral letter is the neutrino, up. The pages put the vacuum value in H (`higgs-value`, `∅ → H`), not in its dual.

**How firm is it?** It rests on conventions of the pages, not on a theorem:

- `field-of-light` only says that *one letter* becomes the vacuum. That it is the lower one comes from `Q = T₃ + Y` with `Y = +1/2` for H. Calling `L` its own dual changes the sign.
- The trace is closed on the right. Closed on the left, or with `q → 1/q`, the two weights change places.
- After the choice of the vacuum, loop values are *new data* (`field-of-light`). So the weight `q⁻¹` is the one before that choice. That it survives is not stated.

## 3. One V (question 1)

**Charges decide which loop is the opposite one.** To join `n-1` and `n` strands to one, `n-1` pairs must cancel. With the line this needs opposite charges: `n` strands H and `n-1` strands of its dual. The joint state then has `Q = (w+1)/2`, in *every* colour `x`. So

> neutral means `w = -1`, and each colour `x` has exactly one neutral state.

- **Gain:** all neutral states have the same share, `1/(q[n][n+1])`. The factor `q⁻¹` follows from "neutral", for every colour.
- **Limit:** there are `n` of them. The number alone does not single out the colour of one V. Counting one and not all `n` is a choice.
- If the larger loop has the opposite charge, neutral means `w = +1`, and the factor is `q`. So "the larger loop has the charge of H" is a choice too.

**What singles out one V.** The Higgs value of the page is a map from the empty strand to H, and H is *one* strand V. If the vacuum state between the loops is that value, then `x = 1` and `w = -1` together. This is one reading in place of two. It fits the remark passed on by the manager that u, d and the right-handed electron see the same strength: the strand belongs to the vacuum and not to the probe.

**The observer on the sphere.**

- `exceptional-divisor` defines the sphere as `P(V)`, the lines in V. So it is a sphere of *one* V by its definition. The value of the Higgs gives one point on it, and the letter is that point.
- An `observation` on the pages is a direction in the Hecke algebra together with a shift of `q`, and its result is read on a closed diagram (`observation-closure-reading`). It has no strand V of its own and no point on the sphere.
- So "the observer has one strand V" is a picture. I found no page that says it.

## 4. The divider (question 3)

**Yes, it is a share of a divider that is on main.** `CircuitShares.lean` has `n` parallel wires with the conductances `q^(n-1), …, q^(1-n)`, sum `[n]`, and proves (`share_difference_eq_product`, cleared of denominators)

> `1/(q[n][n+1]) = p₁(n) · p_{n+1}(n+1)`.

`p₁(n)` is the share of the strongest of `n` wires, and `p_{n+1}(n+1)` that of the weakest of `n+1`. This is the neutral state "top letter in the loop of `n-1` strands, bottom letter in the loop of `n` strands", `w = (n-1) - n = -1`. So the two loops side by side are two dividers, one after the other, with `n(n+1)` ways in all. The same number is the step of the chain of curves, as shown there.

- **The trace is a divider on a page:** `stationary-measure-is-pivotal-trace` makes `K^{⊗n}/[2]^n` a probability. The shares here are the same kind of thing for two loops.
- **My objection, half answered.** A share is a ratio. It does not change if all conductances get a common factor. So it exists without a strength of light on faces, and the "strength zero" of the flip is no obstacle to the *number*.
- **What remains.** In the circuit form, `α = (Z₀/2)/(h/e²)`, which is also `(e²/h)/(2/Z₀)`. For the share to be this ratio, the conductance `2/Z₀` of the vacuum must be the sum of all `n(n+1)` wires, and one neutral wire must be one quantum `e²/h`. No page says this. It is the gap of `2027-01-02-what-the-circuit-says.md` ("no page makes" the statement) and the free unit of `2027-01-02-the-vacuum-strip.md`. `2027-01-02-conductance-of-the-vacuum.md` gives reasons against counting the vacuum's conductance in quanta.

**So, honestly, no:** the share is the share of a divider, and not yet the strength.

## 5. Choices, counted again

1. Two loops apart, with opposite charges, the larger with the charge of H.
2. The state between them is the Higgs value: one V, in its neutral letter.
3. 8 strands (then 9).
4. The share is the strength: one neutral wire is one quantum, and all wires together are the vacuum.

Four instead of five, because the letter and the single V are now one reading. None is derived. Choices 3 and 4 are the two walls. Nothing here gives `q`.
