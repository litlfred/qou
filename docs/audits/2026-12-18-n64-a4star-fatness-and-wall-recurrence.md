# N64 on Bring's A₄* lattice: N67 fatness carries over, N65 wall recurrence doubles

Thread: "Find what is tractable in the N table" (Dec 18 2026). Owner card: "Open a PR with the Lean
file only" (no register row changes). Owner, 2026-12-18 14:18Z: "if it lands, then switch".

Lean: `folio/quantum-observable-universe/lean/QOU/Units/A4StarDelaunayFat.lean` (commutative ring,
division-free, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` only; built with
lean-direct against the restored olean tree; not in `QOU.lean`, like its sibling
`FatKuhnLattice`).

## Question

N64 adopts the hypercubic ℤ⁴ reading. PR 15361 proved that on Bring's zero-sum hyperplane W₄ the
S₅ action forces an isotropic quadratic symbol with no per-axis reflection premise, so the A₄*
reading would drop that clause. Two downstream rows were proved on ℤ⁴: N67 (uniform fatness,
`FatKuhnLattice`) and N65 (transfer pole `q = e^{a/ξ}`, `LatticeGreensPoleAndCorrelationLengthN65`).
Do they survive on A₄*?

## Findings

1. **N67 carries over.** The Delaunay cells of the permutohedral lattice are projections of Kuhn
   simplices (Conway–Sloane ch. 21; Adams–Baek–Davis 2010). For a projected face with block
   lengths m (∑ m ≤ 4), the diagonal's residual after the orthogonal edge blocks is the complement
   block, of squared length 5 − ∑ m (`diag_decomp`, `complement_orthogonal`, `complement_self`), so
   5·Gram = ∏ m · (5 − ∑ m) ≥ 1 (`a4star_face_fat`). Cleared squared distances are t(5 − t) ≤ 6
   (`proj_dist_cleared`, `proj_dist_le_six`). One fatness constant, 5^{k−1}/6^k, for every face.
   Numerically checked for all faces (Gram formula exact).
2. **N65 does not carry over as stated.** The ten neighbours ±pᵢ, pᵢ = eᵢ − 𝟙/5. Across a wall
   orthogonal to the root e₀ − e₁ only ±p₀, ±p₁ move the height (`root_height`), so the wall
   operator is 2(2Gₙ − Gₙ₊₁ − Gₙ₋₁) (`wall_reduction`), twice the ℤ⁴ axis operator. The pole sits at
   q⁻¹ exactly when m² = 2(q + q⁻¹ − 2) (`pole_iff_doubled_mass`), against m² = (q − 1)²/q on ℤ⁴
   (`z4_pole`).

## Consequence

Switching N64 to A₄* removes the reflection premise but needs one restatement: either the mass
clause doubles per wall pair, or `a` becomes the root-wall layer spacing (1/√2 against neighbour
length 2/√5). That choice is the owner's. No production compute reads the lattice; no scored number
moves.
