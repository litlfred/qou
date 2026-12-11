# Preregistration (addendum): the tensor force as a four-strand Hecke element

Date: 2026-12-04. Issue #11216. Committed alone, before the computation. Prompted by the owner's
question in the thread: "from where? tetraplectic? suq2? what can we derive?"

## Setting

Two nucleon strands (1, 2) carry the U_q(sl₂) spin-½ label. A spatial direction is represented by
the spin-1 of two auxiliary strands (3, 4) (READING R3: space = spin-1 of two extra strands; at
q = 1, a unit direction's quadrupole n n − 1/3 is a rank-2 tensor of a spin-1). Hecke generator on
V⊗V: eigenvalue q on the symmetric (spin-1) channel, −q⁻¹ on the singlet. e_i = q − σ_i.

## Construction (fixed in advance)

P = (1 − e₁/[2])(1 − e₃/[2]) (spin 1 on pair 12 and on pair 34). Π_J (J = 0, 1, 2) = central
idempotents of H₄(q) from the full twist (s₁s₂s₃)⁴. On P·V⊗⁴ each J occurs once. The tensor element
X_q = Σ_J c_J Π_J P is fixed (up to scale) by two quantum-trace orthogonality conditions:
tr_q(X_q) = 0 (no rank-0 part) and tr_q(X_q · P s₂ P) = 0 (no rank-1 part), with weight [2J+1] on
sector J.

## Predictions

- P6 (Derived): X_q exists and is unique up to scale for generic q, is an element of the
  Temperley–Lieb quotient of H₄(q), and X_q e₁ = e₁ X_q = 0 (it does nothing on the 12 singlet).
- P7 (Derived): at q = 1 the coefficients are proportional to (c₀, c₁, c₂) = (2, −1, 1/5), the
  classical rank-2 coupling of two spin-1's (the 6j values for S₁₂).
- P8 (Derived): any operator supported on strands 1, 2 only (the bond letters) has zero X_q component
  under the quantum trace.
- P9 (Measured, reported either way): the X_q component of the elementary four-strand words s₂^k
  (k = ±1, ±2, ±3), the photon vertex s₂s₃⁻¹ placed on strands 2, 3, and (s₁s₂s₃)². No prediction on
  which are nonzero.

The identification of strands 3, 4 with space stays a Reading. No measured value enters; nothing is
fitted.
