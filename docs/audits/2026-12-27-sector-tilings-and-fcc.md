# Sector tilings, special values of q, and FCC (2026-12-27)

**Scope:** notes only. No paper text, number or named choice changes, and no measured value enters. **Lean:** `QOU.BraidsAndKnots.ThreeStrandRings`. **Scripts:** `computations/probes/sector_tilings_fcc/`. Tags: **[Lean]**, **[C]** computed, **[H]** by hand, **[L]** literature.

## Verdict

1. **FCC is not derived.** At real q nothing found here selects it.
2. **One formula joins the special values of q to real q**, but no lattice carries over: at real q near 1 the group of the three strands is not discrete.
3. **Hopping between nucleons cannot choose FCC**, at any order, if each contact carries one and the same amplitude.
4. **N48 is equivalent to a plainer statement:** all nucleons have the same contact directions. In the hexagonal packing neighbouring layers are turned. The paper has no term that sees such a turn.

## 1. Tilings of the sectors

| Sector | Word | Tiling |
|---|---|---|
| Nucleon | V³, Borromean rings | two regular ideal octahedra, ring Z[i] **[L]** |
| Higgs mass mechanism | V², figure-eight | two regular ideal tetrahedra, ring Z[ω] **[L]** |
| Muon, W | T(2,4) | volume 0; plane orbifold (2,∞,∞), commensurable with the Farey tiling **[H]** |
| Tau, Z | T(2,6) | volume 0; plane orbifold (3,∞,∞), commensurable with the Farey tiling **[H]** |
| Higgs boson | T(2,8) | volume 0; plane orbifold (4,∞,∞), field Q(√2), not commensurable with it **[H]** |
| Electron, neutrino | Hopf link, unknot | none |
| Gluon | not a braid word | none can be derived |

Most of these words are named choices (N5, N12). V = σ₀σ₁⁻¹ is the photon letter, not the four-term photon.

- V closed up together with the braid axis has volume 4 regular ideal tetrahedra; filling the axis with cone angle 360/n gives V^n divided by n **[C]**.
- The norm of a + bu + cw, with u² = -1, w² = w - 1 and pair value s, is a² + b² + c² + ac + sbc (`norm_form`). For s = 1 it is FCC (`fcc_norm`, `fcc_unique`, `fcc_even`) **[Lean]**. In the Hurwitz quaternions s = ±1 always **[C]**. That one quaternion ring should hold the nucleon and the Higgs mechanism has no reason in the paper.
- FCC's cells per nucleon, two tetrahedra and one octahedron, as regular ideal cells leave 60 degrees open at each of the 12 contacts. The same cells close smoothly only on five edges, giving the manifold s913 **[C]**, **[L]** (arXiv 2407.01708).
- The tilings {3,5,3}, {5,3,4}, {5,3,5} have no cusps, so they match no link. {5,3,6} has cusps, but no sector has it.
- The integral octonions have a symmetry group of order 12096 **[L]**, not divisible by 5, so Bring's five-fold symmetry cannot act on them.

## 2. Two special values of q

In the two-dimensional block of three strands the electron word x = σ₀σ₁σ₀ and the step y = σ₀σ₁ satisfy x² = 1 and y² + y + 1 = 0 at every q (`electron_sq`, `HeckeH3Model.Block.coxeter`). Their norm form is a² - b² + c² + ac - hbc (`strand_norm`), h = q - 1/q. It is the FCC form exactly when q⁴ - q² + 1 = 0 (`fcc_value_iff`), and no ordered ring has such a q (`no_ordered_fcc`) **[Lean]**. This is the value where the photon letter is a quarter turn, already singled out in `kenyon-angle-divided-powers`.

Sizes of the group made by the two crossings, scaled to determinant 1 **[C]**: 12 at q = 1, 48 at exp(iπ/4), 24 at exp(iπ/6) (Hurwitz units, FCC), 120 at exp(iπ/10) (icosians, whose A₅ is Bring's).

What the words become, up to sign and exactly **[C]**:

| Word | FCC value | Bring value (order up to scalars) |
|---|---|---|
| Photon letter V | quarter turn | 5 |
| Higgs mechanism V² | -1 | 5 |
| Nucleon V³ | -V | 5 |
| Electron | order 2 | 2 |
| Muon σ₀⁴σ₁⁻¹ | iV, order 2 | 3 |
| Tau σ₀⁶σ₁⁻¹ | -σ₁⁻¹, one crossing | 5 |
| W, Z, Higgs boson σ₀⁴, σ₀⁶, σ₀⁸ | order 3, -1, order 3 | 5, 5, 5 |

So at the FCC value the nucleon cannot be told from the photon letter, nor the Higgs mechanism and Z from a sign. That speaks against reading this value as the place where nucleons live. These are matrices of open words, not invariants of the links.

## 3. The bridge to real q

The electron word is a mirror. It and its two turns by y are three mirrors, and they bound an equilateral triangle with angle θ, where

2 cos θ = 1 + h², and tanh(side/2) = h.

The first is the trace of the photon letter up to sign (`photon_letter`); the second follows by `side_of_angle` **[Lean]** for the algebra, **[H]** for the geometry.

| q | h² | Triangles round a point |
|---|---|---|
| exp(iπ/4) | -2 | 3, tetrahedron |
| exp(iπ/6), FCC value | -1 | 4, octahedron |
| exp(iπ/10), Bring value | -0.382 | 5, icosahedron |
| 1 | 0 | 6, flat triangular layer |
| real, between 1 and the golden ratio | 0 to 1 | more than 6, hyperbolic |
| golden ratio | 1 | corners at infinity |

- So the special values and real q are one family: curved like a sphere, flat, curved the other way.
- A number cannot be carried across: no ordered ring has h² = -1.
- **No lattice near q = 1.** If the group is discrete, its smallest region has area at least π/42 (the (2,3,7) triangle) and at most a third of the triangle's π - 3θ. So it is not discrete for 0 < h² < 2cos(13π/42) - 1, about 0.1266 **[H]**. The paper's real q has h near 0.209, inside this range. The known classification (Scherich, arXiv 1801.08203) agrees: between the golden-ratio points only triangle groups are discrete.
- The side formula gives a size to the regular cells of section 1 without a further choice, if their faces are taken to be this triangle. That identification is not derived. The hexagonal packing has the same cells and the same gaps.

## 4. Why contacts would come in opposite pairs

- **If all nucleons have the same contact directions, opposite pairs follow** (`same_directions`) **[Lean]**: if x touches x + d, then x + d touches x, so -d is a direction too. With `prop:straight-contacts-force-fcc` (#21018) this gives FCC. Conversely FCC has this property.
- In the hexagonal packing only 6 of the 12 contacts have an opposite one, and neighbouring layers are turned **[C]**.
- **Hopping does not decide it.** For one amplitude per contact, at fixed momentum along the layers the step from layer to layer is g or its complex conjugate. A change of phase layer by layer removes the difference, so every stacking has the same closed walks from every site, at every length **[H]**. Known for close-packed metals: arXiv 2405.15865. Checked: 12, 48, 540, 4320, 42240, 403200, 4038300 closed walks of length 2 to 8 on both packings **[C]**.
- So a reason must come from a term that sees how one nucleon is turned against the next. The ruled bond does not see it.

## Literature

Champanerkar–Kofman–Purcell, arXiv 1802.05343 (tetrahedra and octahedra over the plane); mixed-platonic manifolds, arXiv 2407.01708; Scherich, arXiv 1801.08203; Maclachlan–Waterman–Wielenberg, Trans. AMS 312 (1989) (quaternionic modular groups). The searches were short. I did not find the triangle of section 3 or the FCC statement of section 2 stated there; either may be known. These papers were read through summaries, not line by line.
