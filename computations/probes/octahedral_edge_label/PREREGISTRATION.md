# Preregistration: the edge label of a bonded octahedron (bean qou-h1e0)

Written 2026-12-18 and committed before `edge_label_probe.py` first runs.

## Question
`2026-12-05-octahedral-turaev-viro-weight.md` (PR #11853) gives n_eff = 1.7–3.0 tetrahedron weights
for an SU_q(2) Turaev–Viro octahedron with every edge labelled j = 1, 2, 3, but no label is derived.
What label does a bonded edge carry?

## Derivation (stated before the run)
Owner ruling 2026-12-07: the bond is the cup–cap e = q − σ, with e² = [2]e. Owner ruling
2026-12-07 (N11 into N35/N36, Lean `BondWordFermiChannel`): e = [2]·P₀, where P₀ is the projector
onto the q-antisymmetric (j = 0) channel of two spin-½ strands, and 1 − e/[2] = P₁. So in the
channel basis a bond weighs [2] on j = 0 and 0 on j = 1. An edge carrying a bond is therefore
labelled j = 0 with amplitude [2]; no other label survives.

Consequence. With all 12 edges at j = 0, admissibility forces the diagonal label to k = 0, and every
symmetric 6j with all labels 0 equals 1. So Z_oct(bonded) = [2]^12 · d₀ · 1 = [2]^12. In energy
(ln Z), the octahedron carries exactly its 12 bonds, 12·ln[2]_q, and **zero** cell energy beyond them.
The same holds for a bonded tetrahedron ([2]^6) and a bonded face. So a Turaev–Viro state sum whose
edge labels come from the ruled bond carries no cell term at all; the production face and
tetrahedron weights (b·ρ, b·ρ²) and any octahedral term cannot come from it.

## Predictions (checked by exact evaluation with #11853's 6j code at q₀, 60 dps)
- E1: P₀ and P₁ = 1 − e/[2] are orthogonal idempotents in TL₂ at δ = [2]_{q₀}; e = [2]P₀. (exact)
- E2: Z_oct with all edges j = 0 equals 1 (bond amplitudes stripped), so ln Z_oct = 0.
- E3: Z_tet with all edges j = 0 equals 1.
- E4: Z_oct with all edges j = 1 (the non-bond channel) reproduces #11853's n_eff = 2.26.
- E5 (mixed): an octahedron whose 12 edges carry the bond projector, expanded over both channels with
  weights ([2], 0), equals [2]^12 exactly.

## What this would mean
If E1–E5 hold, the octahedral and tetrahedral cell energies are not Turaev–Viro under the cup–cap
ruling; an instance of `OctahedralCellTerm` must come from elsewhere (the non-bond j = 1 channel is
the only label that gives a nonzero cell energy, and it is the channel the bond projects out).
Nothing is wired; no measured value is used.
