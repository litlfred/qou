# Typed conjecture carriers, wave C6 (2026-12-15)

Owner card 2026-12-14 23:54Z, option *"Typed Prop + non-vacuity witness"* (row in
[`owner-rulings.md`](../coordination/owner-rulings.md)). Bean `qou-cj06`; issue #14535. Earlier
waves: [C1](2026-12-15-typed-carriers-wave-c1.md) … [C5](2026-12-15-typed-carriers-wave-c5.md).

**Outcome: no C6 carrier can yet be stated on corpus objects, and no Lean changes.** Three of
them rest on `opaque` constants. Two compare with a measured value. The rest quantify over a
caller's algebra or groupoid, where the corpus has no concrete object to put in.

## Literature

No new claim. The colour row's intended algebra is `su(3)` as the stabiliser of an imaginary
octonion unit (Dubois-Violette–Todorov 2018; Furey 2016), already cited in
`lean/QOU/StandardModel/ColourBridge.lean`.

## Carriers that cannot yet be stated on corpus objects

| block | carrier | what must exist first |
|---|---|---|
| `conj:qbeta-c-k-closed-forms` | `QBetaCKClosedForms`: each field `c_k` is free and its equation defines it, so the class is inhabited by the right-hand sides | the `q`-beta coefficients `c_k(q)` as definitions from the `q`-beta series, independent of the closed forms. The `c_7` guess is recorded in the file as +114% off at the empirical `q₀` |
| `conj:qbeta-trace-counit-convergence` | `QBetaTraceCounitConvergence q me` (caller `traceMassDiff`) | the trace mass difference as a definition; `me` is CAL-1 |
| `conj:weinberg-angle-categorical` | over a caller algebra with `EWHoefsmitData` and a caller `cotW` | the electroweak Hoefsmit data (`e_W`, `e_B`, `σ₁`, `σ₅`, `tr_M`) on a concrete Hecke algebra. `cot θ_W` is measured, so the identification itself stays a probe |
| `conj:n-v-bring-action` | `NVBringAction slice` | `tau_M_C_dim_q_EW` and `rescale_EW` are `opaque` |
| `conj:higgs-t28` | `HiggsAsT28` | its three sub-claims `T28GenusHolds`, `T28SpansAllThreeDivisorsHolds`, `T28UniquenessHolds` are `opaque` propositions |
| `conj:gauge-hecke-realization` | over a caller groupoid `S` and monoid `H` | the aether groupoid and the Hecke monoid the block means |
| `conj:sm-colour-stabilizer-action` | `ColourBridgeQ K g` over a caller Lie algebra; `gl₃` and `sl₃` satisfy it on main | the intended `g = su3 e ⊗ ℚ(i)`. `su3 e` exists as a `ℚ`-submodule of `Der 𝕆` (`QOU/Core/OctonionSU3Stabilizer.lean`), but it has no Lie-algebra structure and no base change to `ℚ(i)`. Over `ℚ` it is an anisotropic form, so it cannot contain the nilpotent `E₀₁`; the base change is required, not cosmetic |
| `conj:sm-hypercharge-invariant` | over a caller groupoid `S` with charge `Q` and writhe `w` | the particle groupoid with its charge and writhe as definitions |
| `conj:g-action-on-aether` | `GActionOnSubstrate`: real-valued q-dimensions and a Higgs value as free fields | the aether `A` as a concrete Frobenius–Hopf algebra in `Rep(SU_q(2))` with a `G`-action |

## Out of scope in this wave

- `conj:q-beta-radius-of-convergence-gate`, `conj:flavor-split-habiro-derivation`, `conj:n-v-leading-order-derivation`, `conj:n-v-tower-depth-ninety`: the `lean.ref` is a theorem.
- `qbeta-ck-truncation-canonical`: no block on main carries this label. The related block is `prop:q-beta-c-k-leading-bias-correction-identity`.
