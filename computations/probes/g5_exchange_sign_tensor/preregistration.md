# Preregistration: can the model force the s-wave exchange sign for G5?

Date: 2026-12-04. Issue #11216. Committed alone, before any Lean or probe is written.

## Question

In a relative s-wave, Pauli leaves two pair channels, (S,T) = (1,0) and (0,1). G5 needs the (1,0)
channel to lie lower (class `SpinReadingPShellPair`, PR #11199, no instance). Can that sign be derived
from the structure, without a fitted or measured input?

## Literature (read before this file)

- Wigner 1937 (Phys. Rev. 51, 106): in an s-wave, (1,0) and (0,1) are the same SU(4) multiplet
  (the antisymmetric 6). Any SU(4)-invariant force leaves them degenerate.
- Exchange operators: in an s-wave, P_M = +1 and P_σ P_τ = −1. Wigner and Majorana (hence Serber,
  (1+P_M)/2) terms are equal on both channels. Only Bartlett (P_σ) and Heisenberg (P_τ = −P_σ)
  terms split them; their sign is a phenomenological input.
- One-pion exchange: central part ∝ (σ₁·σ₂)(τ₁·τ₂) equals −3 on both s-wave channels. The tensor
  part ∝ (τ₁·τ₂) S₁₂ annihilates S = 0 and couples ³S₁ to ³D₁ only.
- Large N_c (Kaplan–Savage hep-ph/9509371, Kaplan–Manohar nucl-th/9612021): at leading order the
  potential is central + (σσ)(ττ) + tensor (ττ)S₁₂; the s-wave channels are split at leading order
  only through the tensor. Calle Cordón–Ruiz Arriola (0904.0421): Serber symmetry from large N_c.
- Pionless EFT (Mehen–Stewart–Wise hep-ph/9902370): SU(4) emerges in the unitary limit; the
  SU(4)-breaking contact C_T has its sign set by data, not derived.
- Corpus: `TensorCouplingCannotUnbindSinglet.lean` already proves S₁₂(n)|s⟩ = 0 for unit n, and that
  a nonzero off-diagonal coupling strictly lowers the lower eigenvalue.

## Readings

- R0 (swap-symmetric): the interaction is invariant under the spin ↔ isospin swap.
- R1 (tensor): there is a nonzero coupling of the S = 1 pair to a spatial partner state (L = 2) above
  it, of the form of S₁₂; isospin has no spatial partner.
- R2 (label alphabet): the bond letter is a word in H₂(q) acting on one two-state label per strand,
  tensored with the identity on the spatial state.

## Predictions

- P1 (Derived, Lean): under R0 the two channels are exactly degenerate. No sign is forced.
- P2 (Derived, Lean): under R1 the (1,0) channel is lowered strictly, for every nonzero coupling g of
  either sign and every unit direction; (0,1) is unchanged. The sign is forced; the size is not.
- P3 (Derived, Lean + exact check): under R2 the letter has zero matrix element between orthogonal
  spatial states, so the current alphabet contains no R1 term.
- P4 (Conditional): a Lean class `SpinSpaceTensorCoupling` (no sign in its fields) gives an instance
  of `SpinReadingPShellPair` when the letter itself is swap-symmetric or read on spin. Under the
  ruled flavour reading the letter's own split is opposite, and the tensor wins only if its lowering
  exceeds E₀(w_{T=1} − w_{T=0}): a size condition the model does not supply.
- P5 (Reading): whether the model contains an R1 term at all stays open.

No measured value enters any Lean statement. Nothing is fitted or wired.
