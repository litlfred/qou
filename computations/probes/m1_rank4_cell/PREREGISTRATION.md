# M1: candidates for a rank-4 (four-nucleon) cell beyond bonds and Brunnian letters (preregistration)

Written and committed **before any number is computed**. Date 2026-12-11. Scope (a): probes and an exact identity. Nothing is
wired. No candidate is chosen by its distance from AME2020.

## Context (inputs, not targets)
- The Möbius cell expansion of the ruled cup–cap trace under port rule P1 (PR 13472, PR 13520 `QOU/Core/CellExpansion.lean`)
  gives the four-nucleon cell term −0.42 to −0.46 MeV. The comparison value implied by AME2020 is about 9.7 MeV. It is
  reported, never used to choose.
- M1's Brunnian four-body letter is bounded at u₄ ≤ 1.97 MeV (audit `2026-12-04-m1-centre-chart-fusion-loss.md`).
- Energy unit (the one used by PR 13472): a cell term is E₀ times a natural log of a trace ratio, with 1 ln[2]_q unit =
  2.953 MeV at q₀. Nothing else enters.

## Candidates and the parameter-free test of each

**C1. Tetrahedral q-6j (Racah–Wigner) symbol of the four nucleons.** Nucleons sit at the vertices, and the six bonds are
the edges of the tetrahedron. The Turaev–Viro per-tetrahedron factor is the Racah–Wigner normalised symbol
{j j j; j j j}_q, where j is the colour each bond edge carries. The ruled bond word e = q − σ is [2] times the projector
onto the −q⁻¹ channel (owner ruling 2026-12-07). For two spin-½ strands that is the spin-0 channel, so j = 0.
- Prediction (exact): at j = 0 the symbol is 1, so the cell term is 0.
- Reported alongside, not chosen: the other Hecke channel (eigenvalue q, spin 1, j = 1). Its cell term is
  E₀·ln|{1 1 1; 1 1 1}_{q₀}|, with sign reported. Classical check at q = 1: 1/6.

**C2. Wigner SU(4) quartet Casimir.** The total quadratic Casimir of A nucleons is
C(total) = Σᵢ C(i) + 2 Σ_{i<j} Xᵢ·Xⱼ. This is a sum of one- and two-body terms only.
- Prediction (exact, Lean): its Möbius cell terms of rank ≥ 3 vanish identically, so its four-nucleon cell term is 0 for
  any coefficient.
- Not covered: a q-deformed Casimir, which is not two-body. It is listed as open and not run here.

**C3. Closed tetrahedral web in TL / SU(2)_q.** This is the K4 web of the cup–cap trace with spin-½ nucleon idempotents,
which PR 13472 / 13520 already evaluate exactly. It is not recomputed here. The value is cited: −0.42 to −0.46 MeV.

**C4. Octahedral cavity.** Owned by the strong-binding thread (qou-h1e0, PR 11745 / 13458). Under the corpus Wigner
colouring the weight is zero, and the Turaev–Viro route gives no additive octahedron weight. It is cited, not rerun. It
does not enter ⁴He, which has no octahedron.

## Bar
A candidate "supplies the rank-4 cell" only if its parameter-free value is positive and of the size of the comparison
value. None is tuned, and no unit other than E₀ is introduced.
