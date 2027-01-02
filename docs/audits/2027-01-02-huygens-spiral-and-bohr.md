# The Huygens q-spiral as the tick of time, and Bohr's hydrogen atom

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text.
Owner, 2027-01-02, relayed by the swarm manager: *"R = q-sprial Hughyen time tick"*, *"L = lenfth/time...."*, *"check Bohr hydorgen model.... can we see it there?"*
Follows `2027-01-02-strength-at-a-length.md`.

## 1. Rules, fixed before the derivation

- **B1, Bohr.** I check whether a relation of Bohr's atom fixes alpha, or only says what alpha means. A relation fixes alpha only if it still holds for one value of alpha and fails for the others, with every length in it given by the book.
- **B2, clock and levels.** I check on the pages whether the square n² of the level is the square of the Dirac clock generator, and which premise the book names for it. I state what would follow for alpha.
- **B3, the spiral.** A logarithmic spiral r = r₀ e^(bθ). I list each page that has a spiral of Huygens or a growth per turn, with the growth that the page gives. The candidate premise P is: *one meeting takes light's way once round the circle of radius r, and the growth of the spiral in one turn is the exponent of the meeting.*
- **B4.** P counts as the book's own only if a page gives both halves. What is missing is named.
- **B5, running.** P is put at the short end, exactly as condition (i-a) of the note before, with the same variants F and S, the same masses and the same c = 3/4. It is also tested at long distance, as (i-b). Nothing else is varied. The value of P at the short end, about 40, was known to me before this rule.
- **B6.** The needed ratio of lengths is reported, and it is said whether a page has it.

*Change of scope after the commit of these rules (d9b66a5f00), asked for by the swarm manager before anything was evaluated:* B5 and B6 are dropped. In their place there is one line of arithmetic in the note on the strength at a length.

## 2. Does Bohr's atom fix alpha? (B1)

**No. It says what alpha means.** The lowest orbit has two conditions: m v r = ħ and m v² r = alpha ħ c.
- They give v = alpha c exactly (Lean, `speed_is_strength`). So alpha is the way of the electron divided by the way of light in the same time. It is also the reduced Compton length divided by the Bohr radius.
- **For every alpha there is such an orbit,** with the radius r = ħ/(m c alpha) that belongs to it (Lean, `every_strength_has_an_orbit`). The conditions hold for all values, so they select none.
- The book says so itself. `bohr-model-physical-scale`: the hypothesis κ = alpha ħ c "is not derived". `bohr-model-closure`: κ "is not part of the programme".

So "L = length/time" is visible in the atom, as the speed alpha c. But one of the two lengths, the Bohr radius, is known only through alpha.

## 3. Do the levels come from the clock? (B2)

**The whole numbers n² do, under a premise. The length a₀ does not.**

| Step | Source | Status |
|---|---|---|
| 𝒟² = K + 1, and K = a(a + 2) gives 𝒟² = (a + 1)² | `super-time-square` | on the page |
| T = q^((𝒟² − 1)/2) | `super-time-square` | on the page |
| n² = 4C + 1 for the one-row diagram (n − 1) | `rydberg-content-ladder` | proved there |
| The kinetic term of level n is τ n², with τ the same for all n | item 2 of `bohr-model-closure` | **open premise** |
| The energy is K_n/s² − κ/s | item 1 of `bohr-model-closure` | **open premise** |
| r_n = n² a₀ | `bohr-model-from-scale-balance` | proved from the two premises |

With a = n − 1 this gives exactly

r_n = a₀ 𝒟² = a₀ (1 + 2k), where T = q^k on level n

(Lean, `radius_is_clock_square`). One unit of k adds 2a₀ to the radius.
- The identity is exact algebra. As a statement about the atom it holds under items 1 and 2, both open: without item 1 there is no balance and so no radius. Item 2 names the full-twist exponent 4C + 1 and not the clock; it becomes the clock's square through K = 4C on the same label a = n − 1.
- k = (n² − 1)/2 is a whole number only for odd n. For n = 2 it is 3/2, so "length per tick" needs half steps.
- a₀ is a common factor and drops out of every ratio r_n/r_1. So **the clock cannot say anything about alpha here.**
- The radii 1, 4, 9, … are not a geometric sequence (Lean, `radii_not_geometric`). So the orbits do not lie on one spiral with equal turns between them. The spiral is in T and not in r.
- The manager also compared the ratio of Bohr radius and Compton length with whole powers of q once: ln(137.036)/ln q = 47.16, not a whole number. I confirm the arithmetic and tried no variant.

## 4. The spiral of Huygens (B3, B4)

- `Core/QSpiralClock.lean` has the spiral as a clock: its evolute is the same spiral, turned and scaled. Its text says that one full turn multiplies the distance by **q = e^(2πa)**. This reading is a comment there and is not used in a proof.
- The premise P needs a growth of **q^(3/2)** in one turn, since the exponent of a meeting is 2cλ = (3/2)λ. That is not the growth written in the file.
- `wavefront-propagation` and the pages on Huygens have waves, rays and the cycloid. I found none with the time of a meeting, or with light going once round a circle.

| Half of P | On a page? |
|---|---|
| One meeting takes light's way once round | **no** |
| The growth in one turn is the exponent of the meeting | **no**; the Lean comment has q and not q^(3/2) |

P would give 2π alpha = (3/2) λ: while light goes once round, the electron on the lowest orbit moves by 2π alpha times the radius. This is a clear picture, but **P is an added premise**. Its value, 1/alpha = 40.1, was known before.
As P names no length, it also meets the obstacle of the note before: as long as charged matter still contributes, it can hold at one length only.

## 5. Verdict

| Question | Answer |
|---|---|
| Can the idea be seen in Bohr's atom? | **yes**: alpha is the electron's speed in units of light, and n² is the square of the clock generator, under item 2. For the radii n² a₀, items 1 and 2 are needed; both are open |
| Does Bohr's atom fix alpha? | **no**, it holds for every alpha |
| Is there a q-spiral in the radii? (radii under items 1 and 2) | **no** |
| Does a page give the time of one turn? | **no** |

**What would help:** a page that gives the Bohr radius, or the time of one meeting, without using alpha.

## 6. Checks and scope

- Lean: `QOU/Electromagnetism/BohrOrbitAndClock.lean`, no `sorry`, no measured value.
- Point nucleus of infinite mass, no spin and no relativistic correction, as on the book's page.
- The search for pages was a text search for Huygens, spiral, growth, per turn, once round and circumference on the main pages, and for the first three in Lean. A page with other words could have been missed.
