# The strength of the electric force at a length

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text.
Owner, 2027-01-02, relayed by the swarm manager: *"work all options."* This is option R: a strength is always the strength at a length.
Follows `2027-01-02-how-long-a-meeting-takes.md` and `2026-12-29-charged-strand-response.md`.

## 1. Rules, fixed before the derivation

The form is 1/alpha(l) = 1/alpha(l₀) + b · (logarithms of lengths), for l > l₀, with l₀ the short end.

- **L1, lengths.** I list the lengths that a page of the book gives, and every page that fixes a ratio of two of them. A ratio counts only if a page states it with no measured value. The ratio of the short end to the electron's length is called Λ and is **not chosen**.
- **L2, matter.** Three generations of charged fermions of the Standard Model, charges as in the book, colour counted 3. Leading order only. Each particle adds its part between l₀ and its own Compton length. If the book gives a sum of its own for this, it is used where it applies, and the difference is stated. W particles and the region above the weak scale are named and treated as a separate variant, not left out silently.
- **L3, three conditions at the short end,** each alone and each with its premises:
  - (i) f = 1, a meeting takes the light time of r;
  - (ii) K = 0, no term of light of its own at l₀;
  - (iii) a fixed point of the running.
- **L4, result.** For each condition: alpha at the electron's length as an expression in q and Λ, and the inverse, Λ as an expression in q and alpha. Nothing is solved for a wanted value before all three are written down and committed.
- **L5, one comparison.** After that commit there is one comparison per condition. It is stated which Λ the measured alpha would need, and whether that Λ is on any page. A Λ found in this way is *fitted* and is called so. No condition, variant or charge content is changed after the comparison.
- **L6.** That the earlier induced part cannot give q[9][10] is not redone.

## 2. Which lengths does the book give? (L1)

| Length | Page | Ratio to the electron's length λ_e |
|---|---|---|
| Electron and pion | `calibration-lengths` | measured inputs. The page proves that these masses give "two length units and no third" |
| Width length L_β and ħc/E₀ | `calibration-lengths` | rational functions of q, of order 1 to 10. They belong to nucleon decay and not to light |
| Spacing a of the lattice of N64 | `bring-wall-lattice`, `effective-action-details` | **not given**: "the cutoff in MeV is the energy-scale datum of the units survey" |
| Correlation length ξ of a strand on this lattice | N64, mass term | q = e^(a/ξ), so **ξ/a = 1/ln q**. Which particle ξ belongs to is not said |
| Newton–Planck length | `spacetime-length-distance-layers` | measured, through Newton's constant; kept apart from the clock |

- So **no page gives the short end l₀ in units of λ_e** without a measured value.
- The only ratio with a is ξ/a = 1/ln q. If one reads ξ as the electron's length, this is Λ = 1/ln q. That is a reading and not on a page.
- The natural short end is a, because the bare part is a coefficient of the lattice action.

## 3. The running between the lengths (L2)

λ = ln q from here on. c = 3/4, with the clause on L (#22870) and the long-distance reading.

**Variant F, charged fermions only.** Over three generations Σ N Q² = 3 · (1 + 3 · (4/9 + 1/9)) = 8. At leading order

1/alpha(λ_e) = 1/alpha(l₀) + (2/(3π)) · (8 ln Λ − S), with Λ = λ_e/l₀ and S = Σ N Q² ln(m/m_e).

S holds the masses. It needs the mass ratios, so it is an input here. Light quarks are confined, so their part is not reliable at leading order.

**Variant S, all fields of the Standard Model above the weak scale.** There the W particles and the Higgs also count, and W has the other sign. The slope of 1/alpha per unit of ln(length) is 11/(6π) in place of 16/(3π), about a third (textbook, one loop: fermions 32/3, W −22/3, Higgs 1/3, sum 11/3, divided by 2π).

**The book's own closed-line sum does not help.** In it the number of turns is cut off at about 1/ln q. It contains no free length, so it cannot run from l₀ to λ_e (`2027-01-02-the-closed-charged-line.md`, `…-what-one-over-alpha-consists-of.md`).

## 4. Three conditions at the short end (L3)

**(i) A meeting takes the light time of r, f = 1.** Then 1/alpha = 1/(2cλ) = 2/(3λ).
- *First problem:* the premise has no length in it. Read as written, it holds at every r. But as long as charged matter still contributes, 1/alpha changes with r, so f = 1 can hold at one length only (Lean, `light_time_at_one_length`). **The premise and the running exclude each other** there, unless a further premise names the length. Beyond the electron's length nothing changes any more, and f = 1 can hold at all those lengths; that is case (i-b).
- (i-a) *At the short end* (added premise): 1/alpha(λ_e) = 2/(3λ) + (2/(3π)) (8 ln Λ − S).
- (i-b) *At long distance,* beyond λ_e, where nothing runs any more and where a page that names no length is most directly read: 1/alpha = 2/(3λ), **with no free number**.

**(ii) No term of light of its own at the short end, K = 0.** Then 1/alpha(l₀) = 0, and

1/alpha(λ_e) = (2/(3π)) (8 ln Λ − S).
- Premise: the leading logarithm is enough. A constant beside it is a question of what l₀ means exactly, and it moves Λ by a factor.
- *In variant S it is excluded.* The photon is a mixture, and the weak part starts at 0 too. Above the weak scale it changes by −19/(12π) per unit of ln(length), since W carries weak charge itself. So it would become negative (Lean, `no_own_term_excluded`, for the sign). K = 0 is possible only if W does not act on itself, or for the hypercharge part alone. This holds at leading order and for a start above the weak scale.

**(iii) A fixed point of the running.**
- At leading order the change of alpha is −b alpha² with b > 0. Only alpha = 0 is fixed. b = 0 would need matter in which the parts cancel. The matter of the Standard Model does not do that: 16/(3π) in variant F and 11/(6π) in variant S.
- At the next order the two terms for charged fermions have the same sign (textbook). So again only alpha = 0 (Lean, `no_fixed_strength`).
- **It gives no value.** Beyond these two orders nothing is claimed.

## 5. Result in q and Λ, before any comparison (L4)

| Condition | 1/alpha(λ_e) | Λ for a given alpha |
|---|---|---|
| (i-a) | 2/(3λ) + (2/(3π))(8 ln Λ − S) | ln Λ = (3π/16)(1/alpha − 2/(3λ)) + S/8 |
| (i-b) | 2/(3λ) | no Λ in it |
| (ii) | (2/(3π))(8 ln Λ − S) | ln Λ = (3π/16)(1/alpha) + S/8 |
| (iii) | no value | — |

The second column of (i-a) and (ii) is in Lean with the logarithms as letters (`ratio_of_lengths`). These formulas hold only if l₀ is shorter than the Compton length of every particle counted. For a longer l₀ only the particles with a Compton length above l₀ count: 8 ln Λ − S becomes the sum of N Q² ln(Λ m_e/m) over the particles with m < Λ m_e.

In variant S the formula for (i-a) has the slope 16/(3π) below the weak scale and 11/(6π) above it.

**Fixed now for the comparison (L5).** q = q₀ of the book, alpha at long distance from CODATA. S with the measured masses: charged leptons and heavy quarks (c, b, t) at their masses, and u, d, s once at 2 to 95 MeV (masses of the Lagrangian) and once all at 300 MeV (confined). The spread of the two is given. The Λ found is compared with the two ratios in section 2, 1/ln q and the measured Newton–Planck ratio. For variant S the switch is at the mass of Z.

## 6. The comparison (L5), made after the commit 1bc7593f7d

Measured: 1/alpha = 137.036 at long distance. S = 48.3 with the light quark masses of the Lagrangian, 56.6 with 300 MeV.

| Condition | 1/alpha it gives | Λ it would need |
|---|---|---|
| (i-b) f = 1 at long distance | **6.4**. Refuted, a factor of 21 | none to choose |
| (i-a) f = 1 at the short end, variant F | 7 at Λ = 1/ln q; 82 to 84 at the Newton–Planck ratio | 10^36.0 to 10^36.5 |
| (i-a), variant S | 38 to 40 at the Newton–Planck ratio | 10^95 to 10^96 |
| (ii) K = 0 at the short end, variant F | 0.5 to 0.7 at Λ = 1/ln q; 75 to 77 at the Newton–Planck ratio | 10^37.7 to 10^38.1 |
| (ii), variant S | excluded | — |
| (iii) fixed point | no value | — |

- At Λ = 1/ln q, about 9.6, the short end is longer than most Compton lengths, so the closed formula of section 5 does not apply. The values 7 and 0.5 to 0.7 count only the particles that are light enough there.
- **No Λ in the last column is on a page.** In variant F it is 10^14 to 10^16 times the Newton–Planck ratio, which is 10^22.4. So the short end would lie far below the Newton–Planck length. Each such Λ is **fitted** and is not a result.
- No condition gives the measured value at either of the two ratios of section 2.
- As a check of the running itself: variant S gives 1/alpha = 126.6 to 128.4 at the mass of Z. This is the known range. So the running is about right, and the trouble lies at the short end.

**Another start, arithmetic only** (added later, no new comparison). If one meeting takes light's way once round the circle, f = 1/(2π). Then 1/alpha at the short end is 4π/(3λ) = 40.1 in place of 2/(3λ) = 6.4, and every 1/alpha in row (i-a) rises by 33.8. Premise and source: `2027-01-02-huygens-spiral-and-bohr.md`, section 4.

## 7. Verdict

| Part of option R | Status |
|---|---|
| The book gives the ratio of the short end to the electron's length | **missing** |
| Running between two lengths | textbook, with measured masses as input |
| f = 1 at every length | **refuted** by the running itself, as long as charged matter still contributes |
| f = 1 at long distance | **refuted** by the measured value |
| f = 1 at the short end | open, needs an added premise **and** Λ. Every 1/alpha below the one at the short end is out of reach, every 1/alpha above it can be fitted |
| K = 0 at the short end | excluded with the full Standard Model (leading order, start above the weak scale); open for charged fermions alone, needs Λ |
| A fixed point | gives alpha = 0 only, to the orders treated |

**Option R does not give alpha.** It exchanges one missing number, f, for another, Λ. It becomes a prediction only if the book gets a page that fixes the spacing of its lattice in units of the electron's length.

**What is useful in it.** The two tests without a free number have both failed, so they need not be tried again: f = 1 at long distance, and a fixed point. And the premise "a meeting takes the light time of r" cannot stand in the book without a length, as long as charged matter still contributes.

## 8. Scope and checks

- Leading order only. Light quarks are not treated properly at leading order; the two values of S show how much this matters.
- Textbook, cited from memory and not opened: the one-loop coefficients of the Standard Model, and the sign of the next order for charged fermions.
- Only the three conditions of rule L3 were tried, and no condition, variant or charge content was changed after the comparison. c = 3/4 is used throughout and has its own premises.
- Lean: `QOU/Electromagnetism/StrengthAtALength.lean`, four exact steps, no `sorry`, no logarithm and no measured value.
- The numbers of section 6 come from the formulas of section 5 in a throwaway script that is not in the repository.
