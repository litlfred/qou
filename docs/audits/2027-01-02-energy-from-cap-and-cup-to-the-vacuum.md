# Energy from cap and cup to the vacuum: does it pay for a nuclear bond?

**Thread:** Find what pays for a nuclear bond. **Date:** 2027-01-02. Carl, 2027-01-02, on the missing step from a turn to an energy: "enervy from cap / cup to vaccuum". **Before this:** `2027-01-02-gears-on-the-colour-tubes.md`. Notes and Lean only: no page, number or named choice changes.

## 1. Plan (written before the work)

**Reading.** A cup makes strands from the vacuum and a cap returns them. The vacuum has energy zero. An open strand has an energy above it. Nucleons bind when together they can close to the vacuum and apart they cannot. The gain is the energy of the parts minus the energy of the whole.

**What the paper gives.**

- *The vacuum has no time.* `prop:categorical-interaction-calculus`, item 5: a strand joined by a cup to its dual has no meeting time left, because the cup comes out of the vacuum and the clock is natural. So the zero is not a choice. The meeting of the two strands undoes exactly their two turns.
- *The turn of a strand* is the time operator T. Its exponent gives the amount. A cap on a turned tube reads that exponent (times the loop value).
- *The loop value* of a strand that is opened and closed is `[2]` for rank two.
- *Which groups close.* `closes-only-on-zero-weight`, a recorded choice: four nucleons in the four states close, under Wigner's SU(4), and no smaller number does. The page adds that under spin alone two protons close. By the same argument a proton and a neutron close under isospin alone; this is our remark and not on the page.
- *In the q-ILP* a pair that returned to the vacuum is inactive and costs nothing. An active pair costs one, after the crossings.

**Energy.** c(x) is the exponent of the full turn of a piece with label x, in the scale in which the closed piece has turn 1. A piece gains Σ c(parts) − c(whole).

**Readings, none chosen by the result.**

- *V2.* The isospin strand closes, in twos.
- *V4.* The four-state strand closes, in fours (the recorded choice).
- *V2 with spin* by the inverse crossing (N77).
- General degree d, for all of them at once.

**Questions.** (1) Is the zero, the sign, the ratio between nuclei fixed with no new choice? (2) Deuteron against two neutrons? (3) Tritium against the deuteron, helium-4 against two deuterons? (4) Does growth stop, and where? (5) How many free numbers and choices are left?

Exclusion: nucleons of one piece share one space state (E2 of the exclusion note), so a piece is antisymmetric in the four states. Also reported without it.

**What I expect.** V2 repeats R₀. In V4 growth stops at four, and the deuteron ties with two neutrons.

## 2. Results in short

1. **The turn is fixed, and its zero is not a choice.** If energy is read as the turn, with the sign of section 6, the gain of a joined piece is minus the exponent of the meetings of its parts. The paper's calculus of time fixes this number once the closing is a map to the vacuum.
2. **Growth stops, for a reason.** Strands of degree d close to the vacuum in groups of d. After d strands the next one gains nothing. For d = 4 this is helium-4. For d = 2 it is the deuteron.
3. **In the pattern of gains one thing is missing: deuteron against two neutrons.** With the four-state strand they gain the same. With the isospin strand they differ, but then growth stops at two. With spin turning against isospin the turn has both signs: two neutrons lie above the vacuum, the deuteron below it, and one nucleon and helium-4 at it. So that turn is not an energy above the vacuum.
4. **That energy is the turn, its unit, its sign and the strand are still choices** (section 6). So this does not yet derive a bond energy.

## 3. What is fixed

Let a piece with label x be built from parts x₁, x₂. By `prop:categorical-time-calculus`, item 3, the time of the pair is the time of the two parts and of their meetings. So with c the exponent of a full turn,

> c(x) = c(x₁) + c(x₂) + m, where m is the exponent of their meetings,

and the gain c(x₁) + c(x₂) − c(x) is −m. Three things follow.

- *No choice of clock enters.* By item 6 two clocks for the same braiding differ by an amount that is the same for every strand, here g for each nucleon. It drops out (Lean `gain_offset`). So the gain needs only the meetings. The closing map also fixes the clock itself: d g must be trivial.
- *The scale of a crossing is fixed by the closing.* Rescaling the braiding would add an amount for each pair, and this does not drop out. But the vacuum takes no meeting time (item 2). If d strands have a map to the vacuum that is part of the category, their meetings with every other strand must be trivial, and this leaves one scale, up to a root of unity. In that scale, and with that clock, the closed piece has c = 0.
- *The size.* k strands of degree d, antisymmetric in their d states, have c = k(d − k)(d + 1)/d. Every open column is above the vacuum, and the closed piece has energy zero (Lean `vacuum_zero`, `above_vacuum`). The gain of k strands in one piece is k(k − 1)(d + 1)/d: the same amount for every pair (`gain_is_pairs`).

**What a cap is here.** For d = 2 the strand is its own dual, and one cap joins two strands. For d = 4 a cap joins a strand with its dual, and the dual is a piece of three strands. So a cap closes one nucleon with a tritium or a helium-3. Two nucleons cannot be closed by it. Two pairs can: the piece of two strands is its own dual, so a deuteron closes with a deuteron, and two neutrons with two protons. Four strands close by the determinant.

## 4. Two to five nucleons

Gains, in the unit of one full turn. One piece, with exclusion.

| | Isospin strand, d = 2 | Four-state strand, d = 4 | Isospin against spin (N77) |
|---|---|---|---|
| one nucleon, energy above the vacuum | 3/2 | 15/4 | 0 |
| deuteron (T = 0, S = 1) | 3 | 5/2 | 4 |
| two neutrons (T = 1, S = 0) | −1 | 5/2 | −4 |
| tritium | 3 | 15/2 | 0 |
| helium-4 | 6 | 15 | 0 |
| a fifth nucleon adds | 0 | 0 | 0 |

- **Isospin strand.** This is twice R₀ of the earlier notes, now with a reason for its zero. Only the deuteron and things made of deuterons close: helium-4 gains what two deuterons gain, and tritium what one deuteron gains.
- **Four-state strand.** This is the grouping of `closes-only-on-zero-weight`, a recorded choice. That a nucleon also crosses as this strand is a further premise (section 6). The gains are 1 : 3 : 6, the number of pairs. Tritium holds more than the deuteron, and helium-4 more than two deuterons. Helium-4 closes, so a fifth nucleon gains nothing, and two helium-4 do not hold each other. Two neutrons gain as much as the deuteron. This is exact for every q, because a pair in one piece is a single irreducible label of the four-state strand.
- **Isospin against spin.** This is the turn a nucleon has when spin crosses by the inverse of isospin. One nucleon and helium-4 both have turn zero (Lean `inverse_spin`), so nothing is gained by closing. The deuteron lies below the vacuum. So this turn is not an energy above the vacuum. Helium-4 is not the best state of four nucleons here: two deuterons gain 8. The last row means only that a fifth nucleon added to helium-4 gains nothing.

**Exclusion is not needed for the stop.** In the first two columns, take all labels that n strands can have and not only antisymmetric ones. The least energy is still the one of n mod d strands in one column, and it is zero exactly for closed labels. This is the classical fact that the smallest weights of a class have the least Casimir number. For separate columns of any number of strands it is proved in Lean (`best_energy`, `next_gains_nothing`). For all labels it was checked for d = 2, 3, 4 and up to nine strands.

## 5. Two strands together

A nucleon has both a four-state strand and a turn of its own isospin and spin, so one can add them with weights a and b. Take a > 0. This is an added choice, and the paper fixes no ratio b : a. It is listed to show what a derivation would have to give.

- *Four-state and isospin.* All of these hold together when b ≥ 5a/2: the deuteron binds and two neutrons do not (at the end of the range they gain exactly zero), tritium gains more than the deuteron, helium-4 more than two deuterons, and growth stops at four. Both parts reach their best value at helium-4. Mass formulas of this kind, with the four-state number and a separate isospin term, are known in the literature on Wigner's symmetry.
- *Four-state and isospin against spin.* Two neutrons do not bind when b ≥ 5a/8. But then 2m nucleons with isospin zero and all spins aligned gain at least a m²/4, so growth does not stop without exclusion (Lean `aligned_grows`). With exclusion in one space state a piece has at most four nucleons. Then the same list holds for 5a/8 ≤ b < 5a/4.

We do not choose a ratio, since it would be chosen by the pattern of binding.

## 6. Where a choice enters

1. *Energy is the turn.* That the energy is proportional to the exponent of the full turn is a premise. The paper has energy in `def:categorical-hamiltonian` as a function of a clock momentum Π. The page evaluates it at Π = 2a₂, as a convention, and the axioms do not fix Π (`2026-12-29-nucleus-clock-momentum-criterion.md`). The one premise recorded there, not adopted, puts isospin 1 below isospin 0, which is the opposite of the isospin column here.
2. *The sign.* More turn is more energy. The paper says that the vacuum has no time. It does not say that the vacuum is lowest. With the other sign the isospin strand binds two neutrons and not the deuteron. In the four-state column, with exclusion, nothing binds.
3. *The unit.* One number. The mass of a nucleon cannot supply it. If a nucleon's whole mass were its energy above the vacuum, helium-4 would have mass zero. The closed piece is a vacuum for the labels of the strand and not in every sense: it still holds four nucleons.
4. *The strand.* Isospin alone turns and spin does not, or the four states turn together. Both are premises. `closes-only-on-zero-weight` records only the group SU(4) under which a cell closes. That a nucleon crosses as the rank-four strand of its quantum version, at the same q, is new. The q-ILP labels a quark strand by colour, isospin and spin separately, with spin inverse, and this is not the four-state strand.

Colour adds nothing: a nucleon is already closed in colour, so its colour part is at the vacuum before and after.

**Is this the clock rate of a nucleus?** In part. The clock of a joined piece does follow from the clocks of its parts and their meeting time, by item 3, and this is the gain used here. What is missing is premise 1: one tick for the whole and for the parts, with energy proportional to the turn. The four-state or isospin strand then gives the same amounts as in section 4.

## 7. The q-ILP

- A pair that returned to the vacuum is *inactive* and costs nothing, and an *active* pair costs one. So the q-ILP already counts open pairs above the vacuum. But it counts pairs of a strand and an antistrand that were added, not the strands of the nucleons. For nucleons with no added pairs the count is zero, joined or apart, and no energy comes from it.
- It compares crossings first. Strands that join need crossings, so the joined state loses before any energy is compared. The order is a recorded choice.
- The full-trace action has no division by loops. For the nucleons' own strands its projector selects the colour singlet only. Isospin and spin are summed over all their labels, so it does not select the closed one.

So none of the three costs is the energy of this note. To use it, one would add it as a new term, with the label of each piece selected, and replace the order of comparison by a sum with prices. That changes a definition and is not proposed here.

## 8. Literature

- E. Wigner, *On the consequences of the symmetry of the nuclear Hamiltonian on the spectroscopy of nuclei*, Phys. Rev. 51 (1937) 106: the four-state symmetry. Deuteron and two neutrons are in one multiplet there, as here.
- P. Franzini and L. A. Radicati, Phys. Lett. 6 (1963) 322: a mass relation from Wigner's symmetry. Whether its isospin term has a weight of its own was not checked.
- V. Turaev, *Quantum invariants of knots and 3-manifolds* (1994): the twist, duality and the time of a pair.

Cited from general knowledge, not read for this note. What is used from them is standard. Nothing here is claimed as new physics: the gains in the four-state column are Wigner's numbers, read as a distance from the vacuum.

## 9. Lean and scripts

`QOU/Nuclear/ClosingToTheVacuum.lean`, standard axioms only. The formula for c is the definition there. Its link to the braiding is the standard one and is not proved in Lean. Scripts, exact fractions, in the project folder `nuclear-bond-gain/vacuum`: `two_strands.py` (sections 4 and 5) and `least_label.py` (all labels, up to nine strands). `QOU/Nuclear/MovingNeutrons.lean` on this branch belongs to the note on several space states.

Reviewed once by an independent reader. Sixteen points were corrected, and the corrected text was not read again.
