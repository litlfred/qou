---
name: bring-genus-four-lean
description: 2026-11-20 PR #8365 merged — Lean genus-4 chain for Bring (RH cellular, A5 no 6-dim irrep); remaining gaps are geometric, beaned
metadata:
  type: project
  modified: 2026-11-21T01:01:10.291Z
---
PR litlfred/qou#8365 (Bring foundations) was merged by the owner on 2026-11-20.

Lean, sorry-free, in QOU/BringsSurface/:
- IrreducibleH1ForcesGenusFour.lean: Riemann–Hurwitz arithmetic.
- RiemannHurwitzCellular.lean: Riemann–Hurwitz from orbit–stabilizer.
- CharacterBound.lean: χ(g⁻¹) = conj χ(g); (dim V)² ≤ |G|.
- A5NoSixDim.lean: A₅ has no 6-dim irreducible (kernel decide). Capstone `genus_eq_four_of_A5_irreducible`.

Also QOU/RiemannSurface/TangentJetRigidity.lean (M1).

Still open, all geometric:
- M3, equivariant triangulation, bean qou-m3tr (for agy);
- M1b/M2, analytic germs → cyclic stabilisers, bean qou-m1bg (for agy);
- G2, lift A₅ from the fibre to the base curve;
- G3, irreducibility of H¹.

The parent bean is qou-qhcr. Never close it.

**Why:** owner asked to settle the Bring foundations; genus 4 is now a theorem modulo named geometric hypotheses.

**How to apply:** do not re-derive the representation theory. Next work is G2/G3 or the agy beans. Composing the capstone with the cellular RH is mechanical and not yet done.
