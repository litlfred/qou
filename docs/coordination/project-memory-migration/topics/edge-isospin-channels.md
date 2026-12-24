---
name: edge-isospin-channels
description: 2026-12-03 per-edge braid algebra by pair isospin does not fix ΔB for 3H or 14C (PR #10965, issue #10958)
metadata:
  type: project
  modified: 2026-12-03T14:00:53.016Z
---

Splitting each edge (six strands, bond letter on σ₂) by pair isospin T ∈ {0, 1} does not fix ΔB.

- **Charge symmetry.** pp = nn = np(T=1) is forced by U_q(sl₂) equivariance (Schur).
- **³H.** The strong ³H–³He shift is exactly 0, so the whole ³H ΔB error is Coulomb (shape, and the selected cell radius c).
- **¹⁴C.** A T(T+1) term appears only on the complete graph. That graph is unruled and excluded by saturation. There the ruled V(2)³ bond gives κ = −0.0095 MeV: wrong sign, 0.8 % of κ* = 1.208 MeV. Other letters span −0.72 to +2.23 κ*; none was adopted (picking one would be a fit).
- **Lean.** QOU/Nuclear/EdgeIsospinChannelSymmetry.lean, sorry-free.

**Why:** a later thread should not redo this.
**How to apply:** any T(T+1) term needs the nucleus isospin state or graph (G5, see also PR #10954), plus a ruled bond letter with the physical sign.
