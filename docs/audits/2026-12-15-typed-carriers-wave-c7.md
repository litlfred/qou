# Typed conjecture carriers, wave C7 (2026-12-15)

Owner card 2026-12-14 23:54Z, option *"Typed Prop + non-vacuity witness"* (row in
[`owner-rulings.md`](../coordination/owner-rulings.md)). Bean `qou-cj07`; issue #14543. Earlier
waves: [C1](2026-12-15-typed-carriers-wave-c1.md) … [C6](2026-12-15-typed-carriers-wave-c6.md).

**Outcome: no C7 carrier can yet be stated on corpus objects, and no Lean changes.** Each
carrier compares objects that the corpus takes from the caller or leaves `opaque`. Two of them,
the Hartree energy and the H₂S angle, also compare against a measured value.

## Literature

No new claim. The fluid rows restate the Aubin–Lions compactness setting and the
Caffarelli–Kohn–Nirenberg bound (1982) that the blocks cite; the Borel row is the Borel
transform's factorial moments.

## Carriers that cannot yet be stated on corpus objects

| block | carrier | what must exist first |
|---|---|---|
| `conj:e-hartree-categorical-derivation` | `EHartreeCategoricalDerivation`: every factor (`m_e`, `c_q²`, `α²`, `c₂`, `E_h`) is a free field of `R_q`, and the identity defines `E_h` | the categorical `c₂`, `c_q` and `α` as definitions in `ℤ[q^{±1/2}, (q − q⁻¹)⁻¹]`. `m_e` is CAL-1 and `E_h` is measured, so their comparison stays a probe |
| `conj:schwinger-measure-computational-time` | `BorelProperTimeIdentification ς N` (caller `ς`, `N`) | the proper-time normaliser sequence `N` and the constant `ς` as definitions |
| `conj:h2s-angle-s3-braid-holonomy` | over a caller `H2SChiralData` (two reals) | the `S³` braid holonomy on the `(2,1)` cell as a definition. The angle is measured |
| `conj:palindromicity-orbital-type` | `PalindromicityOrbitalType Z` (caller `histogram`); `IsPalindromic` and `h3_histogram` are defined | the normal-form histogram of atom `Z` for every `Z` (`h3_histogram` covers `H₃` only) |
| `conj:shell-closure-nf-term-count` | `ShellClosureNFTermCount` (caller `nf_term_count`) | the normal-form term count of atom `Z` as a definition |
| `conj:shell-space-is-self-square` | `ShellSpaceIsSelfSquare q qi shellDim` (caller `shellDim`) | the shell object `𝒪_n` and its quantum dimension |
| `conj:q-aubin-lions` | `QAubinLions` over caller sequences and reals | the `q`-Navier–Stokes solutions, their convergence gap, energies and singular set as definitions |
| `conj:critical-exponent` | `CriticalExponent` (caller `enstrophy`, exponent) | the enstrophy of the `q`-flow as a function of `q` |
| `conj:quantum-computational-universality` | `QuantumComputationalUniversality` | its four sub-claims (`QuadraticLevelHolds`, …) are `opaque` propositions |
| `conj:q-harmonic-flow` | `QHarmonicFlow V` (caller `q`, `dq`, `Δq`) | the `q`-Laplacian on the corpus's local-`q` space |
| `conj:wigner-axiom` | `WignerAxiom k Obs H realise euler` (caller spaces and maps) | the observable space, its realisation map and the Euler class as corpus objects on Bring's surface |

## Out of scope in this wave

- `conj:bohr-radius-categorical`, `conj:hydrogen-shell-writhe`: the `lean.ref` is a theorem.
- `conj:dispersion-suppression-scale`: the `lean.ref` is a `def … : Prop`, already a typed statement.
