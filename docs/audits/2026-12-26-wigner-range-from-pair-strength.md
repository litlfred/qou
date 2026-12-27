# The range of the N ≈ Z Wigner term (2026-12-26)

**Question.** The open part of the nuclear topic was the damping range of a Wigner term that acts only near `N = Z`.

**Literature.** In the mass-model literature the range is fitted: Chamel, Goriely and Pearson (arXiv:0911.3346, eq. 13) use `V_W exp(-λ ((N-Z)/A)²) + V'_W |N-Z| exp(-(A/A_0)²)` and call it purely phenomenological. Satuła, Dean, Gary, Mizutori and Nazarewicz (Phys. Lett. B 407 (1997) 103, arXiv:nucl-th/9702054) trace the term to isospin-0 neutron-proton pairs, largely in identical orbitals.

**Setting.** Protons and neutrons fill the same ordered orbitals, two of each per orbital. Orbital `i` gives each of its four neutron-proton pairs the strength `v_i`.

**Proved** (`WignerRangeFromPairStrength.lean`, over a commutative ring, no measured value):
1. One double-beta step along an isobar changes the energy by `4 v_z`, the strength at the proton Fermi level.
2. If all orbitals have equal strength, the term is linear in `|N-Z|` with no range.
3. The term is constant for `|N-Z| ≥ 4r` exactly when only the last `r` orbitals below the `N = Z` Fermi level are active. The range is the width of the active orbitals, not a further number.
4. One mass-independent strength cannot be localised at every mass unless it is zero.
5. A strength that does not increase with the orbital makes the step largest far from `N = Z`, the opposite of localisation.

**Still open.** Which orbitals are active. Taking the open shell would fix the range with no parameter, but that closed shells are inert is a physical premise and is not derived.

**No score was computed.** Without that premise there is no derived range to test, and choosing one by its error would be a fit.
