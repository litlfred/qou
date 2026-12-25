# Preregistration: which readout the muon relation needs (2026-12-13)

Written before the Lean file below was compiled. Owner, 2026-12-13 (relayed): pursue the premises
behind the mass rows, including `MuonLeptonRelation`, until Derived, or report each one that cannot be
derived as a named choice.

## Question

The corpus already proves or computes every step of the chain behind
`m_μ/m_e = Vol(4₁)/ħ_q²` except the readout. The two candidate readouts of a log-amplitude `L(ħ)`
are the standard thermodynamic ones, with ħ in the role of temperature (Euclidean path integral):

- **R1, Gibbs–Helmholtz energy:** `U = ħ² · dL/dħ`.
- **R2, the corpus readout** (`hbarReading`, `HbarCarrier/Defs.lean`): `−dL/dħ`.

## Predictions

- **P1.** A sorry-free Lean file proves `hbarReading L ħ = −U/ħ²` for every differentiable `L` and
  `ħ ≠ 0`. This is the Gibbs–Helmholtz identity `∂_T(F/T) = −U/T²`, with `L = −F/T`.
- **P2.** On the stripped amplitude `L = V/ħ + c`, R1 gives `U = −V`, independent of ħ. So R1 can
  equal `V/ħ²` at two different ħ only when `V = 0`. The relation therefore needs R2, not R1.
- **P3.** With the prefactor `−(3/2) log ħ` kept, R1 gives `U = −V − (3/2) ħ`, again not `V/ħ²`.

## What would count against

A failure of P1 or P2 in Lean. A proof that R1 and R2 coincide would remove the choice.

## What this does not test

It does not derive why a mass ratio is a readout of the connector's log-amplitude at all. It does
not touch the 2.1 × 10⁻⁷ residual at the proton pin.
