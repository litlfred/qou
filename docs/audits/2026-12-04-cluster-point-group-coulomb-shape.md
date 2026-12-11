# Coulomb shape for A ≥ 5 from maximal-symmetry cluster shapes (Michel)

**Date:** 2026-12-04 · **Issue:** #11208 · **Bean:** `qou-usft` · follows #11197 (Michel's theorem).
**Preregistration:** [`preregistration.md`](../../computations/probes/cluster_point_group_coulomb/preregistration.md), committed alone first (`35d94d2c5`).
**Probe:** [`cluster_point_group_coulomb_probe.py`](../../computations/probes/cluster_point_group_coulomb/cluster_point_group_coulomb_probe.py) → `.out.txt`, `cluster-point-group-coulomb.result.json`. mpmath 40 dps, sympy for the exact symmetry check, proton pin.
**Lean:** [`QOU/Nuclear/MichelInvariantCritical.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/MichelInvariantCritical.lean).
No measured value enters f. Nothing is wired; no ACCURACY row moves.

## 0. Literature first

- **Michel's theorem** (Michel 1971; review Gaeta–Morando, arXiv:math-ph/0207002): if a point's orbit
  is isolated in its stratum, it is critical for every smooth invariant function. It gives critical
  points, never minima.
- **Alpha-cluster shapes.** Hafstad & Teller (1938) placed alpha particles at the vertices of
  regular figures: ⁸Be dumbbell, ¹²C triangle, ¹⁶O tetrahedron, ²⁰Ne trigonal bipyramid. Brink's
  alpha-cluster model (1966) and the algebraic cluster model of Bijker & Iachello carry the same
  point groups as spectroscopic symmetries: D3h for ¹²C, Td for ¹⁶O (PRL 112 (2014) 152501), D3h for
  ²⁰Ne (Nucl. Phys. A 1006 (2021), arXiv:2011.01976); review arXiv:1903.04076. Evidence is firm for
  A ≤ 20 and thin above.
- In that literature the point group is read from rotational bands; the cluster separation is fitted
  to spectra or radii. Nobody derives it from symmetry, and section 2 shows why it cannot be.

## 1. What symmetry fixes (Derived)

The cluster centres live in the centroid-zero configuration space (ℝ³)ᵏ. For each candidate the
probe finds a finite group H ⊂ O(3) × Sₖ fixing it and computes dim Fix(H) exactly (sympy rank;
a subgroup can only over-count, so dim 1 found on a subgroup is dim 1 for the full stabiliser).

| k | A | shape | dim Fix | Michel-critical on shape space |
|---|---|---|---|---|
| 2 | 8 | dumbbell, D∞h | 1 | yes |
| 3 | 12 | equilateral triangle, D3h | 1 | yes |
| 4 | 16 | tetrahedron, Td | 1 | yes |
| 4 | 16 | square, D4h | 1 | yes |
| 4 | 16 | centred triangle, D3h | 1 | yes |
| 5 | 20 | regular pentagon, D5h | 1 | yes |
| 5 | 20 | tetrahedron + centre, Td | 1 | yes |
| 5 | 20 | trigonal bipyramid, D3h (the literature ²⁰Ne shape) | **2** | **no**: apex height is free |
| 6 | 24 | octahedron, Oh | 1 | yes |
| 8 | 32 | cube, Oh | 1 | yes |

dim Fix = 1 means symmetry fixes everything but the overall scale. The Lean file proves that such a
point is critical for every H-invariant, scale-invariant differentiable function
(`fderiv_eq_zero_of_fixed_scale_only`). The shape factor f = E·r_rms/Q² is scale-invariant
(`CoulombShellShapeFactor.shapeFactorSq_dilate`), so each dim-1 shape is a critical point of f on
shape space. **The ²⁰Ne bipyramid is not:** its apex height needs the energy.

## 2. What symmetry does not fix: the cluster size

Each cluster carries the derived s-shell q-Hankel density (f₀ = 0.520011). The ratio
x = R_c/b (centre rms over cluster rms) is invariant under every symmetry, so Michel says nothing
about it. The probe evaluates the Coulomb energy exactly: self-energies plus the shell-by-shell
interaction of two lattice densities at each centre distance (overlap included, no point charges).

Reading (the one non-symmetry input): split the production radius r_rms(A) = √(3/5)·λ̄_π·A^{1/3}
into cluster and centre parts with b = r_rms(4), so x = √((A/4)^{2/3} − 1). Results:

| nucleus | shape | x | f (production split) | f band, x = 0.5 … 3 | ball | derived p-shell f(Z) |
|---|---|---|---|---|---|---|
| ⁸Be | dumbbell | 0.766 | 0.52071 | 0.507 … 0.954 | 0.46476 | 0.51175 |
| ¹²C | triangle | 1.039 | 0.50983 | 0.496 … 0.751 | 0.46476 | 0.50971 |
| ¹⁶O | tetrahedron | 1.233 | 0.49833 | 0.492 … 0.653 | 0.46476 | 0.50882 |
| ¹⁶O | square | 1.233 | 0.50699 | 0.493 … 0.663 | | |
| ¹⁶O | centred triangle | 1.233 | 0.51911 | 0.495 … 0.681 | | |
| ²⁰Ne | pentagon | 1.387 | 0.50760 | 0.492 … 0.619 | 0.46476 | none (Z > 8) |
| ²⁰Ne | tetrahedron + centre | 1.387 | 0.50612 | 0.491 … 0.618 | | |
| ²⁰Ne | bipyramid, h = 0.5 … 1.5 | 1.387 | 0.49388 … 0.51431 | | | |
| ²⁴Mg | octahedron | 1.517 | 0.48767 | 0.486 … 0.566 | 0.46476 | none |
| ³²S | cube | 1.732 | 0.48368 | 0.481 … 0.531 | 0.46476 | none |

Effect on E_C where production uses the ball (same radius): ²⁰Ne (bipyramid h = 1) 20.26 → 21.71 MeV
(+7.2 %), ²⁴Mg 27.96 → 29.34 MeV (+4.9 %), ³²S 46.20 → 48.08 MeV (+4.1 %). Against the bindings
(160.6, 198.3, 271.8 MeV, comparison only) that is 0.9 %, 0.7 %, 0.7 %.

## 3. Preregistered predictions

- P1 held: every production-split f lies in [0.48, 0.58] and above the ball.
- P2 missed: the ¹²C triangle exceeds the p-shell f only in the fourth digit (0.50983 vs 0.50971);
  the ¹⁶O tetrahedron is below it (0.49833 vs 0.50882).
- P3 held: Td has the lowest f of the three k = 4 critical shapes (at x = 1 and at the production split).
- P4 missed: the bipyramid moves by 4.1 % over h ∈ [0.5, 1.5], with its Coulomb-only minimum near
  h = 0.75 (flattened), so the free apex height matters.
- P5 held: the ball → cluster change in E_C is under 15 % (4–7 %), under 1 % of the binding.

Not preregistered, recorded only: the ¹²C triangle and the derived p-shell density agree to 2·10⁻⁴,
from two unrelated constructions. It may be a coincidence; it is not a result.

## 4. Reading it

1. **Derived:** the point-group skeletons above and their criticality (Michel, Lean + exact dim Fix).
2. **Needs the energy:** whether any candidate is a minimum, which of several critical shapes a
   nucleus takes (three for ¹⁶O, three for ²⁰Ne), the ²⁰Ne apex height, and the size ratio x. With
   Coulomb alone, Td beats the square and centred triangle for ¹⁶O; the strong energy is what decides.
3. **Effect on the Coulomb shape gap:** for alpha-conjugate nuclei up to ³²S the cluster shapes give
   f between 0.484 and 0.521, 4–12 % above the imported ball, falling toward it as k grows. They do
   not cover non-alpha-conjugate nuclei, A > 32, or any nucleus where clustering is not supported in
   the literature, so they do not close the gap; they replace the ball by a bracket of derived
   candidates for A = 20, 24, 32 only, and every one depends on the Reading for x.
4. **Scope against the binding error:** the shape moves E_C by 4–7 %, under 1 % of the binding. The
   binding error anatomy (2026-12-04) puts the mid-A shortfall at −21 % and in the strong part. The
   shape factor is not where the error is.

Scope (a) throughout. Labels: skeletons and criticality **Derived**; f values at the production
split **Reading** (they use the radius split); nothing **Conditional**, so no class and no row.
