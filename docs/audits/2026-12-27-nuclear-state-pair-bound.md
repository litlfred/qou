# The nuclear state cannot raise the helium-4 pair binding (bean qou-djv9, item 3)

Date 2026-12-27. Item 3 ("the state of the nucleus") of `docs/audits/2026-12-26-bond-to-energy.md`. Follows PR 20574. Scope (a).
Preregistered before the probe was written: `computations/probes/nuclear_state_pair_bound/PREREGISTRATION.md` (commit 683d09472e).

## Literature
Wigner 1937: the supermultiplet classification. The totally antisymmetric spin-isospin state of four nucleons is the SU(4) singlet,
which is the textbook helium-4 ground-state configuration. The sector decomposition below is [22]⊗[22] = [4] + [1111] + [22] for S₄.
It is standard, not new.

## Result (exact rational arithmetic, `probe.py`)
The spin-0, isospin-0 states of four nucleons form a 4-dimensional space. Each column below gives the expectations of ΣP₁₀ and
ΣP₀₁ over the six pairs.

| Spin-isospin symmetry | dim | n₁₀ | n₀₁ | B₄/B₂ |
|---|---|---|---|---|
| [1111] (partner of a symmetric space state) | 1 | 3 | 3 | 5.208 |
| [22] (mixed) | 2 | 3/2 | 3/2 | 2.604 |
| [4] (partner of an antisymmetric space state) | 1 | 0 | 0 | 0 |

- **N1 held.** The forced state is unique, with counts 3 and 3.
- **N2 held, and more strongly than predicted.** The maximum over all S = T = 0 states is the forced state's 5.21, not just ≤ 6.
- **N3 held with a correction to the preregistration.** The [31] and [211] sectors do not occur at S = T = 0; only [22] does. It
  gives 2.60.

Lean `QOU/Nuclear/NuclearStatePairBound.lean` (no sorry, generic ordered ring) proves the consequence. Given counts ≤ 3 and
nonnegative weights, the binding is ≤ 3V₁₀ + 3V₀₁. With V₀₁ ≤ V₁₀ it is ≤ 6V₁₀.

## Reading
Item 3 is answered negatively within pair counting. Choosing a different nuclear state only lowers the binding; the state PR 20574
used is already the maximum. Combined with items 1 and 4, no pair rule can reach the measured 12.72 at A ≤ 4 (`all_pairs_touch`).
No spin assignment or state choice reaches it either. What remains is a non-pair term: kinetic energy, a radial or range
dependence, or a three-body term. Production's face, tetrahedron and octahedron weights are of that kind. Scope (a): this bounds
pair-channel energies; it does not exclude a non-pair term.
