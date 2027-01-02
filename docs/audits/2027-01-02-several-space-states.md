# Several space states and the energy of motion

**Thread:** Find what pays for a nuclear bond. **Date:** 2027-01-02. **Before this:** `2027-01-02-whole-nucleon-exclusion.md`. Notes only: no page, number or named choice changes.

## 1. Plan (written before the run)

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
