# σ from the little q-Jacobi hard edge: A is sharper than a ball, B matches for the wrong reason

**Date:** 2026-12-11 · **Owner map choice:** "try A, keep others as fallback" (16:06 ET) ·
**Preregistration:** `computations/probes/qjacobi_hard_edge_sigma/PREREGISTRATION.md` (commit e65318995a5, before any code) ·
**Probe:** `qjacobi_hard_edge_sigma_probe.py`, witness `qjacobi-hard-edge-sigma.witness.json`. Closed forms only; nothing wired.

| map | κ₄ = ⟨r⁴⟩/⟨r²⟩² | continuum (Q → 1) | Helm σ at A = 40 |
|---|---|---|---|
| A, r³ = R³x | 1.18857 | 25/21 = 1.19048 (ball) | none: κ₄ below the ball |
| B, r² = R²x | 1.32855 | 4/3 | 0.932 × law H (≈ 0.77 fm) |

The A shape factor is f = 0.465038, just above the ball's 0.464758 and far below q-Hankel's 0.520011.

- **J1 failed (A).** With the volume-fraction map, the n = 0 state is a lattice-discretised
  uniform ball. The hard-edge lattice puts more weight near the edge than the ball does,
  so κ₄ is below the ball value. No Helm surface fits, because the density is sharper
  than sharp.
- **J2 failed, as known before the run.** s does not depend on A, so any σ from this
  construction grows like A^{1/3}. Law H's surface is A-independent.
- **J4 (fallback B)** gives σ within 7 % of law H at A = 40. It is not a derivation. The
  continuum limit of B already has κ₄ = 4/3: a constant density in x = (r/R)² is a 1/r
  profile in volume, peaked at the centre. Helm matching reads that interior shape as a
  surface width, and the lattice moves κ₄ only slightly. The near-match comes from the
  interior profile, not from the hard edge, and at A = 208 it becomes 1.61 × law H.

## Verdict

The little q-Jacobi hard edge, at n = 0 with the Jackson measure, does not produce a
nuclear surface. Under the volume map it is a sharp ball, under the area map an interior
cusp. σ stays anchored. A surface would need a state whose density falls off near
x = 1 (n > 0 with an edge zero, or a weight vanishing at the edge, b ≠ 1). That brings
in the Jacobi parameters, a new choice, which is not proposed here.
