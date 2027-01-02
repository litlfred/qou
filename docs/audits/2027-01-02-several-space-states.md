# Several space states and the energy of motion

**Thread:** Find what pays for a nuclear bond. **Date:** 2027-01-02. **Before this:** `2027-01-02-whole-nucleon-exclusion.md`. Notes only: no page, number or named choice changes.

## 1. Plan (written before the run)

*Correction after the run:* in the model below, the program uses 12 minus the hops to **free** neighbours. "Free or full" was a slip. It also keeps one nucleon fixed at the origin, so only total momentum zero is computed.

**Question.** The rotational term gives each touching pair an energy (premise R), and exclusion on separate places does not limit spin and isospin. What changes when nucleons can also move? Does a nucleus then stop growing, and how many free numbers are left?

**What the paper already gives, and is reused.**

| Piece | Where | What it gives | What it does not give |
|---|---|---|---|
| Places | N47, N48 | the face-centred network, neighbours at distance `d = 3/2` pion lengths | |
| One nucleon on each place | `fixed-occupation-no-hopping`, a premise | no first-order motion when all places are full; here there are empty places | |
| Motion of a nucleon | `2026-12-27-nucleon-motion-from-n64`, conditional | `E₀ + p²/(2M)` for slow motion | the form at short distance |
| Hop on these places | `PackedNoFermiLadder` | the hop t with the same slow motion, `t = ħ²/(4 M d²)` | the unit ħ_q of the rotational term in the same unit |
| Translational term of `def:q-energy` | `p² ħ_q / (2 [n])` for n strands | a motion energy in the unit ħ_q | its p is the writhe of a braid, not motion in space |
| Shell levels | N43, and the note on one-nucleon operators | shells of an oscillator | the energy unit, the shell step and the spin-orbit strength |

Shell levels need three numbers that are not fixed, so they are not used. The hop on the network needs one.

**Model.** Nucleons are antisymmetric in place, spin and isospin together. At most one sits on a place. `H = t Σ (12 − hops to free or full neighbours) + Σ (exchange of isospin − ½)`, the second sum over linked pairs, in units of ħ_q. So a nucleon at rest has energy 0, and a nucleon held at one place costs 12 t. Full neighbours cannot be entered.

**Choices, none decided by the result.**

- *Linked pairs.* R: neighbours. R₀: nucleons in the same connected piece. Both are computed.
- *Sharing a place.* C1: forbidden. C2: allowed at no cost. C2 only for two nucleons.
- *Strength.* `g = ħ_q / t`. G1: free, results as a function of g. G2: a reading, in which p in the translational term is the phase per step between neighbouring places and n = 3. Then `t = ħ_q/(4[3])` and g = 4[3], near 12. G3: `t = ħ²/(4 M d²)` with ħ_q in a physical unit, which the paper does not fix, so again free.
- *Near q = 1 only.*

**What is computed.** Two nucleons exactly on the infinite network. Three, four and five nucleons numerically on finite periodic networks, for a list of g from 4 to 48, with at least two sizes where possible. For each: the energy against the cheapest separation into parts.

**What is asked.** (1) Do neutrons alone ever bind? (2) From which g on do the deuteron, tritium, helium-4 bind? (3) Does helium-4 bind more than two deuterons, tritium more than one? (4) Does a fifth nucleon join? (5) Does growth stop for many nucleons? (6) How many free numbers are left?

No measured binding is used, and g is not chosen by the answers.

## 2. Results in short

1. **Neutrons alone never bind** near q = 1, for any strength, with R or R₀.
2. **Motion makes a threshold.** Two nucleons bind only for g > 5.20 if a place holds one nucleon, and g > 3.87 if two can share it.
3. **One number is left, g, and the unit ħ_q.** The form of the answer depends on g, so motion alone does not derive the light nuclei.
4. **Under R growth does not stop at four.** For g above about 36 large flat pieces beat every set of pieces of up to four nucleons. By the computed energies this starts already near g = 11.
5. **At g = 12 (reading G2) only the deuteron is established.** Helium-4 shows no binding beyond two deuterons, tritium is undecided, and a large flat piece lies lower than all of them. So G2 does not give the light nuclei.

## 3. Two nucleons on the infinite network

With energy zero for a nucleon at rest, the deuteron (T = 0, −3/2 for touching) is a bound state of a walk on the face-centred network. With Watson's return number W = 1.34466 the thresholds are exact, and the table is a numerical solution:

- C1, places not shared: bound for g > (4/3) W/(W − 1) = 5.202.
- C2, places shared at no cost: bound for g > (4/3)/(W − 1) = 3.869.

Two neutrons touch at a cost of ½, and motion costs at least nothing. So they never bind.

| g | 6 | 8 | 10 | 12 | 16 | 20 | 24 | 32 | 48 |
|---|---|---|---|---|---|---|---|---|---|
| deuteron (C1), binding in ħ_q | 0.026 | 0.179 | 0.338 | 0.473 | 0.673 | 0.811 | 0.911 | 1.044 | 1.186 |

*Any number of neutrons.* A piece of n neutrons has isospin n/2, and its isospin energy is n(n − 1)/4 above its parts (R₀), or ½ for each touching pair (R). Both are at least zero, and so is the energy of motion. So no state of neutrons lies below the same neutrons at rest and apart (Lean `MovingNeutrons`: `contact_cost`, `energy_nonneg`).

## 4. Three, four and five nucleons, numerical

Lowest energies on periodic networks of L × L × L cells in the coordinates of the network, in double precision. L is the largest used. The size effect is seen from the smaller L.

| R | g = 12 | 24 | 48 |
|---|---|---|---|
| deuteron | −0.473 (infinite network) | −0.911 | −1.186 |
| tritium | −0.484 (L = 14; L = 10: −0.493) | −1.023 (L = 10) | −1.451 (L = 8) |
| helium-4 | −0.973 (L = 7; L = 5: −1.070) | −2.134 (L = 5) | −3.029 (L = 5) |
| one proton, three neutrons | −0.134 (L = 4) | −0.992 (L = 4) | −1.638 (L = 4) |
| five nucleons, two protons | −0.929 (L = 4) | −2.273 (L = 4) | −3.268 (L = 4, run stopped at 90 steps, so the true value is a little lower) |

- *Tritium against the deuteron.* At g = 24 it is lower by 0.11. At g = 12 the gap is 0.056, 0.032, 0.021, 0.015, 0.012 for L = 6, 8, 10, 12, 14. It falls roughly like 1/L², so at most about 0.01 is left and it may be zero. Undecided.
- *Helium-4 against two deuterons.* Lower by 0.31 at g = 24 and by 0.66 at g = 48. At g = 12, compared in the same box, the gap is 0.111, 0.066, 0.037, 0.024 for L = 4, 5, 6, 7. It falls like 1/L³, as it does for two deuterons that are not bound. So no binding is seen there.
- *One proton and three neutrons* are not below tritium and a free neutron at g = 12 and 24 in the one box used. At g = 48 they are, by 0.17 in the same box, which is undecided with one box size.
- *A fifth nucleon.* At g = 12 five nucleons lie above helium-4 in the same box, by 0.60 (L = 3) and 0.33 (L = 4). At g = 24 they lie below, by 0.26 (L = 3) and 0.13 (L = 4). The difference halves from L = 3 to 4, so the limit is open. At g = 48 they lie below by 0.71 (L = 3) and at least 0.24 (L = 4), also undecided.

With R₀ and g = 24 the gap of helium-4 to two deuterons in the same box is 0.048, 0.011, 0.005 for L = 4, 5, 6. So no clear gain is seen. Held still, helium-4 under R₀ equals two deuterons exactly.

## 5. Does growth stop?

This section is for R. Under R₀ a piece with isospin 0 has −¾ for each nucleon at any size, the same as a deuteron, so the argument gives nothing there and R₀ is not decided here.

Motion never lowers the energy below that of nucleons held still. So a set of pieces of up to four nucleons has at least −1 for each nucleon (two: −0.75, three: −0.67, four: −1). Nucleons held on a large square layer of the network have −1.339 each: this is the known energy of the square antiferromagnet with coupling 2. Holding a nucleon still costs 12/g. So for 12/g < 0.339, that is g > 35.4, a large layer lies below every set of pieces of up to four. A patch of 16 (−1.149 each, computed) already shows it for g > 81.

For smaller g, use the computed energies of the small pieces in place of −1:

| g | large layer, upper bound for each nucleon | best computed piece of up to four, for each nucleon |
|---|---|---|
| 12 | −0.339 | −0.243 (helium-4, L = 7), −0.236 (deuteron) |
| 16 | −0.589 | −0.362 (helium-4, L = 5) |
| 24 | −0.839 | −0.534 (helium-4, L = 5) |

The energies of the small pieces rise with the box, so the box does not change the order. The two lines cross near g = 11. So growth past four is proved for g > 35.4 and seen in the numbers from about 11 on. That a fifth nucleon is not bound to helium-4 at g = 12 does not stop it. Exclusion does not stop growth here, because each nucleon has its own place. This agrees with `2027-01-02-whole-nucleon-exclusion.md`: the stop at four needs one shared space state.

## 6. Free numbers and choices

- *Numbers.* g, and the unit ħ_q. G2 would fix g = 4[3], near 12. It reads the p of the translational term as the phase per step. That p is the writhe of a braid in `def:q-energy`, so G2 is a new premise and not a result. It was written down before the run.
- *Choices.* R or R₀. Spin is not in the energy. A place holds one nucleon. The network and its spacing (N47, N48), and hops to nearest neighbours only. Leading order near q = 1. In G2, n = 3.
- *Left out.* Electric charge, and states with total momentum other than zero.

So motion brings one number in and takes none away. What it adds is a reason for a threshold, and that neutrons alone do not bind once isospin pays.

## 7. Literature, Lean and scripts

- G. N. Watson, *Three triple integrals*, Quart. J. Math. 10 (1939) 266: the return number W of the face-centred network.
- The ground state energy of the square antiferromagnet, −0.6694 for each place at coupling 1: A. Sandvik, Phys. Rev. B 56 (1997) 11678. Cited from general knowledge.
- The model is a t–J model with isospin in place of spin, and with spin as a further label that does not enter the energy. That literature was not searched in depth.
- `2026-12-27-contact-between-nucleons.md` on main has the same threshold for two nucleons (7.80 = 1.5 × 5.20).

Lean: `QOU/Nuclear/MovingNeutrons.lean`. Scripts and output in the project folder `nuclear-bond-gain/space-states`: `two.py`, `few_d.c`, `runall.txt`, `runall2.txt`, `fixed.py`. They are floating point, so they stay out of the repository.

Reviewed once by an independent reader, who also ran the larger boxes (helium-4 at L = 6 and 7, tritium at L = 12 and 14) with the same program. Corrected, and not read again.
