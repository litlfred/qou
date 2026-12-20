# Electroweak selection and enumeration from one genus budget (2026-12-13)

Thread "Settle weak carrier and EM exponent", bean qou-odi6, issue #14097.

## Question

The triplet block `electroweak-higgs-torus-link-triplet` rests on two named premises about which links are carriers.

- **C1 (selection):** carriers have genus `0 < g < 4`.
- **C2 (enumeration):** the carriers are exactly `k ∈ {2, 3, 4}`. The forward inclusion is proved; the reverse inclusion (all three genera are carriers) is the conjectural part.

Can either be derived, or can the two be reduced to fewer premises?

## Literature and corpus

- `Core/NamedChoiceWave2Closures.lean` (`n12_yukawa_higgs_doublet_and_bring_subsaturating_window`) runs the other way. It assumes the window `g < 4` and three strictly increasing genera, and proves that the sum is `1 + 2 + 3 = 6 = -χ(Σ₄)`.
- `ElectroweakConditionalDischarge.lean` (`ewSeifertSum`) records `6 = -χ` as a fact about the chosen triplet.
- No source we hold derives a set of carrier genera from an Euler-characteristic budget. This is a modelling premise, not a cited result.

## Result

`QOU/StandardModel/EWEulerBudget.lean` is sorry-free. Axioms: `propext`, `Classical.choice`, `Quot.sound`. It takes the corpus identity in the converse direction. Assume one premise, the **genus budget**: the carrier genera are an initial segment `{1, …, m}` whose total is `-χ(Σ₄) = 6`. From it:

- `segSum_eq_six_iff`: `m = 3` is the only solution.
- `window_of_budget`: every carrier has `0 < g < 4`. This is C1's window, and the upper bound `g < 4` is now derived rather than assumed.
- `enumeration_of_budget`: carriers are exactly `k ∈ {2, 3, 4}`, with **both** inclusions. This includes C2's reverse inclusion.
- `other_genus_sets_total_six`: `{2,4}`, `{1,5}` and `{6}` also total 6. So the initial-segment condition is needed.
- `window_and_total_force_triplet`: the strict window plus the total also forces `{1, 2, 3}`, without assuming that there are three carriers.

## Status

This is a reduction, not a derivation. C1 and C2 together become one named premise, the genus budget, so the selection lattice goes from two primary/dependent premises to one. The budget is not Derived. It is a choice that ties the carrier genera to Bring's Euler characteristic. The block already uses this identity for the zero-mode shift, but there it is used in the forward direction.

Not changed: the triplet block and its Lean classes. Rewiring `EWSelectionPrinciple` to carry the budget is a math content change and waits on the owner. Also still open: C_sector, and the W/Z charged-slot label. The ruled EM trace form does not settle the slot label. The Cartan factor `q^{a Q₁Q₂}` depends on the component charges, not on the twist `k`, so it gives the same answer on `σ₁⁴` and `σ₃⁶`. This is a scope-(a) negative: that tool cannot select the neutral slot.

## W/Z charged slot from Weinberg mixing (added 2026-12-13 17:15Z)

Literature: Weinberg 1967 and the tree relation `m_W = m_Z cos θ_W`, which follows from a single Higgs doublet (ρ = 1).

`QOU/StandardModel/WZSlotFromMixing.lean` (sorry-free) proves three things.

- `charged_lighter_of_mixing` and `charged_lighter_tree`: if `sin²θ_W > 0`, the charged boson is strictly lighter. At the ruled tree value 3/8 this is `8 m_W² = 5 m_Z²`.
- `twoP_strictMono_step`: the block's trace polynomials `2P_m(h)` increase strictly in `m` for `h ≠ 0`. So the block's mass map increases with twist.
- `charged_slot_forced` and `mirror_excluded`: with exactly one charged slot, a mass map increasing in crossings, and the charged boson lighter, the charged slot is `σ₁⁴`.

So the free label of `which_slot_is_W_free` is no longer free once the block's mass map is accepted. The remaining premise is that this mass map, increasing with twist, is the physical mass. The block already uses that map for `m_Z/m_W`, so it is the same choice rather than a new one. `which_slot_is_W_free` remains true as stated, because it uses no mass data.

## The budget as a q-ILP (added 2026-12-13, at the owner's prompt "use vertex operator, quantum pressure/q-ILP?")

Literature: Barvinok (2008), on the ILP optimum as the leading term of `Σ q^{-c·x}`, and Chapoton (arXiv:1301.1844). The corpus framing is `2026-12-04-q-ilp-partition-function.md`, where the owner's ruling A of 2026-12-04 makes the ILP pick the ground state.

The equality premise "the genera total exactly −χ, as an initial segment" is replaced by an integer program:

- **Capacity constraint (an inequality):** the distinct positive carrier genera satisfy `Σ g ≤ −χ(Σ₄) = 6`.
- **Objective:** maximise the number of carriers.

Lean (`EWEulerBudget.lean`, sorry-free):

- `ilp_optimum`: at most 3 carriers fit, and 3 is reached only by `{1, 2, 3}`. The initial-segment condition is therefore derived, not assumed.
- `ilp_optimal_level_unique`: the optimal level holds exactly one set. Its q-ILP weight is the single monomial `q^{-6}`, so this pick has no spread, unlike the reading-3 ILP of 2026-12-04.
- `capacity_alone_not_enough`: without maximality, `{6}`, `{2,4}` and `{1,2}` are also feasible.

The remaining premise is "the carrier set is the ILP ground state under the Bring capacity". This is one premise, and it is the same selection rule the corpus already uses for the reading-3 ILP.

Not used, with reasons:

- **Vertex operators.** No corpus object maps a vertex operator to carrier genus, so I found nothing to test there.
- **Quantum pressure.** It could supply a cost that increases with genus. The ILP above only needs the count objective, so it does not need pressure.
