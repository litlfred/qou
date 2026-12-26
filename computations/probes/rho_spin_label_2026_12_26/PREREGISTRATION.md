# Can a spin label that separates the ρ from the pion be derived? (preregistration)

Date 2026-12-26. Follows `docs/audits/2026-12-26-rho-mass-not-derived.md` (PR #19899). Committed before
the probe exists. No measured mass is read by the probe, and no candidate is ranked by how close it comes
to a measured mass.

## What main says before the test

- The meson word is `σ₀²` with strand labels colour ⊠ weak (`def:categorical-meson`,
  `def:labelled-mass-trace`). The weak factor `V` of a quark strand carries `T₃ = ±1/2` (up, down); an
  antiquark strand carries the dual weight. No strand label is called spin.
- `prop:cottingham-charge-sq-and-jucys-murphy-hyperfine`, item 4, calls the gap `q² − q⁻²` between the two
  channels of `V ⊗ V` the "vector-minus-pseudoscalar" gap. Its mass premise
  (`HeavyMesonJucysMurphyHyperfine4CPremise`) has no instance.
- `docs/audits/2026-09-04-pauli-lock-rests-on-an-unexamined-su2-identification.md`: spin and isospin are two
  different SU(2)s on main, and nothing identifies their projector scalars.

## Candidates

| | Candidate label | Source on main |
|---|---|---|
| L1 | channel `V₁` or `V₀` of the weak pair `V ⊗ V` | JM gap, item 4 |
| L2 | ribbon twist of that channel | `θ_j` ladder |
| L3 | chirality or orientation of the word | `σ₀²` against `σ₀⁻²` |
| L4 | the parts `A₊`, `A₋` of the spin involution on the two-strand Hecke algebra | `def:spin-involution` |
| L5 | an extra kink on a strand | framing |
| L6 | a second tensor factor `S` of rank two on each strand, with crossing (a) flip, (b) identity, (c) the Hecke crossing at its own parameter `p` | product SU(2) x SU(2) |

## Tests

A candidate counts as derived only if it passes D1, D2 and D3.

- **D1 separates.** It takes different values on ρ⁺ and π⁺, which have the same strands `(u, d̄)`.
- **D2 forced.** It is a function of data already on main, with no new factor and no free choice.
- **D3 mass.** The mass on main reads it without a new premise.
- **D4 (external check).** With leading-order GMOR `m_π² = B m` and KSRF `m_ρ² = 2 G f`, where `B, G, f` do not
  depend on the quark mass `m`, can the label act as one fixed factor `m_ρ² = Λ m_π²`? D4 uses external
  physics, so it can only limit the use of a label. It cannot make one derived.

## Expectations

- E1: L1 and L2 fail D1 for the charged pair: `u d̄` has weight `T₃ = 1`, which exists only in `V₁`.
- E2: L3 fails D2: the mirror word is already the antiparticle.
- E3: L4 fails D1: the only trace-invariant involution fixes `σ₀`, so `A₋ = 0`.
- E4: L5 fails D2: the number of kinks is free.
- E5: L6 (a) and (b) fail D1 on a pure braid, since the flip squares to 1. L6 (c) passes D1 and fails D2,
  because `p` is free.
- E6: D4 is impossible for two different quark masses.

## Stop rule

If no candidate passes D1, D2 and D3, record that and stop. Do not pick a value of `p`, a number of kinks or
a normalisation by comparing masses.
