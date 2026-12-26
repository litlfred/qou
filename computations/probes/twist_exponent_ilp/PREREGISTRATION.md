# Preregistration: the reading-3 (γγ) ILP with a twist-exponent cost. Pushed before running.

Owner, 2026-12-14 (thread "Update the shape-of-a-drum work for the vacuum ring"): card *"Constraints plus twist cost"*, then *"Try twist exponent."* Scope (a), exploratory; no result here enters a proof. Mathematics only, no measured value; q is the corpus pin `q_parameter.Q_50_DIGIT_STR` only because the existing ILP is evaluated there, and every prediction below is also stated for all q in the window 1 < q ≤ 23/20 used by `prop:gamma-gamma-endpoint-selection`.

## Setup

The one-particle system of `rem:collision-lagrangian-height`: states V^k in H_3(q), V = σ₀σ₁⁻¹, k = 0..12; convention D weights y_λ (live blocks (3), (2,1); y_(1,1,1) = 0); reading-3 constraint χ_λ(V^k) ≥ 0 on every live block (tolerance 1e-30); mpmath at 40 digits.

The existing cost is the crossing count c(V^k) = 2k. It depends on the word. The replacements come from the ribbon twist: the full twist Δ₃² is central and acts on the block λ by q^{e_λ}, with e_λ = 2·(sum of the contents of λ), so e_(3) = 6, e_(2,1) = 0, e_(1,1,1) = −6.

Costs (all defined from the element, not the word):

- **E0** = |writhe|, the exponent of θ_V picked up at closure (framing).
- **E1** = Σ_λ y_λ χ_λ(x) e_λ / Σ_λ y_λ χ_λ(x): the Markov-trace mean of the twist exponent.
- **E2** = log_q( tr_M(Δ₃² x) / tr_M(x) ): the exponent of the mean twist.

## Control (run first; if it fails the run stops and nothing is reported)

χ_λ(Δ₃²) = dim(λ)·q^{e_λ} on (3) and (2,1), to 1e-30.

## Predictions

- **P1.** E0 = 0 for every V^k, so E0 selects nothing (all k tie).
- **P2.** The ILP "min E subject to χ_λ ≥ 0 on live blocks, k = 1..12" has the unique optimum k = 3, for E1 and for E2. This is the same optimum as the crossing-count ILP, without word length.
- **P3.** The local minima of E1 and of E2 on k = 0..12 (neighbours k ± 1) are exactly {0, 3, 6, 9, 12}, the same set as the corpus Lagrangian height L = c − μ*·χ, with no multiplier μ*.

Reason written before running: E1 and E2 are strictly decreasing in χ_(2,1)(V^k) = 2 cos kθ with cos θ = −(1 + h²)/2, and in the window 3θ is just past 2π, so cos kθ is largest at multiples of 3 and falls slowly along them.

## Outcome rule

SUPPORTED iff the control passes and P2 and P3 hold for both E1 and E2. REFUTED iff the control passes and P2 or P3 fails for either. P1 is reported either way. No accuracy target is used.

## Result (2026-12-14, after the preregistration was pushed)

**SUPPORTED** (`run.log`). The control passed. For E1 and E2, at the pin and at q = 1.01, 1.05, 1.1, 1.15, the ILP optimum over k = 1..12 is k = 3 alone (P2), and the local minima on k = 0..12 are exactly {0, 3, 6, 9, 12} (P3). P1: the writhe of every V^k is 0, so E0 selects nothing. At the pin, E1(V^{3j}) = 3.0324, 3.0368, 3.0499, 3.0720, 3.1033 for j = 0..4, against 7.9 to 19.2 on the unconfined powers.

Reading: on the one-particle system, the twist-exponent cost reproduces the crossing-count optimum and the Lagrangian height's minima, with no word length and no multiplier μ*. The two costs are strictly decreasing in χ_(2,1), so this is the reason stated in the preregistration and not a coincidence of the window. Scope (a): only the one-particle system was tested; the bonded two- and three-particle systems were not.

## Part 2 preregistration: the bonded two-particle system (pushed before running)

Owner, 2026-12-14, asked what this would do to binding. Binding uses the bonded systems, so this is the run that would show a change. System of `rem:collision-lagrangian-height` "Two bonded particles" (`collision_two_particle_probe.py`): states (k₀, k₁; m) with k_i ∈ 1..6 and m ∈ 1..3. The group word is V^{k₀} on window 0, V^{k₁} on window 1, and the bond to the power m, in H₆. Reading 3 applies on the bonded group (H₆ live blocks) and on each particle alone (H₃). Moves change one coordinate by ±1.

The cost is E1 of the group word in H₆: Σ_λ y_λ χ_λ(w) e_λ / Σ_λ y_λ χ_λ(w), with e_λ = 2·(sum of contents) over the H₆ live blocks. The control is χ_λ(Δ₆²) = dim(λ)·q^{e_λ} on every H₆ live block, to 1e-30. E2 is not run here.

- **P4.** The ILP "min E1 subject to all reading-3 constraints" has the unique optimum (3, 3; 1), the same as the crossing count.
- **P5.** The confined states that are local minima of E1 under ±1 moves are exactly (3,3;1), (3,6;1), (6,3;1) and (6,6;1), the corpus's metastable set under the Lagrangian height.

I expect P4 with moderate confidence and P5 with low confidence: the bond word mixes the H₆ blocks, and I have no argument written in advance for the ordering among them. Each prediction is reported separately as SUPPORTED or REFUTED. No accuracy target is used.

## Part 2 result (2026-12-14, after the part-2 preregistration was pushed)

**P4 REFUTED, P5 REFUTED** (`run-two-particle.log`). The control passed on the H₆ live blocks (6), (5,1), (4,2), (3,3). The particle selection is unchanged: the confined states are the same twelve, with k_i ∈ {3, 6}. The bond power is not. E1 selects (3, 3; 2), with E1 = 15.098, over (3, 3; 1) at 21.569 and (3, 3; 3) at 24.778. Its confined local minima are (3,3;2), (3,6;2), (6,3;2) and (6,6;2): the corpus's metastable set with m = 1 replaced by m = 2.

Reading: the twist-exponent cost agrees with the crossing count on which particles are confined. It disagrees on the bond: it prefers the doubled bond m = 2, where the crossing count prefers m = 1 (and the Lagrangian height sends m = 2, 3 down to m = 1 at zero energy). So adopting this cost would change the bond selection in the bonded systems, and through it any binding value built on m = 1. Nothing has been changed; this is scope (a).

## Why the bond power is two (2026-12-14, owner card "Find why first, no binding run")

Exploratory, run after the part-2 result (`why_bond_power_two.py`, `why-bond-power-two.log`). At q = 1 the words become permutations: V = σ₀σ₁⁻¹ has order 3 in S₃, and the bond word has order 2 in S₆. The mean twist exponent E1 is smallest at the identity (k = 0 in part 1). Near q = 1 it is next smallest on the powers that return a factor close to the identity, so V³ for a particle and B² for a bond. The block characters of (3,3;m) show it: χ_(5,1) = 4.99, 0.96, 5.16, 0.60, 5.71 for m = 0..4, the even bond powers sitting next to the identity's 5.

The crossing count agrees on particles only because reading 3 already forces k = 3 there. For the bond, reading 3 allows m = 1, so word length picks m = 1, while the twist cost asks every factor to close up to its classical order. The two costs are two readings, and neither is an error in the other. No binding run was made (owner card).
