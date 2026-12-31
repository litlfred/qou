# Generic-Dimension `A_d^*` Lattice Isotropy, Exterior-Form Hodge Self-Duality, & Exact `d = 4` Spacetime Uniqueness Lock

**Date:** 2026-12-30  
**Lean Verification File:** [GenericDimensionAdStarIsotropyAndD4UniquenessBridge.lean](file:///home/antigravity/worktrees/w10-generic-dim-adstar-d4/folio/quantum-observable-universe/lean/QOU/StandardModel/GenericDimensionAdStarIsotropyAndD4UniquenessBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`)  
**Dual-Engine Witness Probe:** [generic_dim_adstar_isotropy_d4_probe.py](file:///home/antigravity/worktrees/w10-generic-dim-adstar-d4/computations/standard_model/generic_dim_adstar_isotropy_d4_probe.py)  
**Witness Artifact:** `computations/standard_model/generic-dim-adstar-isotropy-d4-uniqueness.witness.json`  
**Audit Posture:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`. Neither `ACCURACY.md` nor `folio/meqou-foundations/introduction/intro-named-choices.md` is modified.

---

## Executive Summary

Extending QOU's generic pullback series (`#21999` gauge rank `(r_V, r_W)`, `#22014` Weinberg angle / unification / baryon hyper-stability / Witten parity) to **arbitrary spacetime dimension `d ≥ 2`**, this Wave-3 audit proves in pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Lean `v4.35.0`:

1. **§1 Generic `A_d^*` Equiangular Simplex Frame & `S_{d+1}` Tensor Isotropy (`d ≥ 2`):**
   - Formalizes the cleared `(d + 1)`-scaled simplex frame `eTilde d a j = (d + 1) δ_{aj} - 1` on `Fin (d + 1)` and proves zero-sum membership `∑_j eTilde d a j = 0`, exact cleared Gram matrix `∑_k eTilde d a k * eTilde d b k = (d + 1) * ((d + 1) δ_{ab} - 1)` (`G_{ab} = δ_{ab} - 1/(d+1)`), exact shell norms `‖e_a‖^2 = d/(d+1)` and `‖e_a + e_b‖^2 = 2(d - 1)/(d + 1)` (`a ≠ b`), and coordination/shell counts `|S_1(A_d^*)| = 2(d+1)`, `|S_2(A_d^*)| = Z(A_d) = d(d+1)`, `|S_1| + |S_2| = (d+1)(d+2)`.
   - Proves exact 2nd-rank isotropy on the zero-sum hyperplane `∑ u_j = 0` (`∑_a (û_a · u)^2 = ((d+1)/d) ‖u‖^2`, `∑_{S_1} (v · u)^2 = 2 ‖u‖^2`, `∑_{S_2} (v · u)^2 = 2(d - 1) ‖u‖^2`) and the exact arbitrary-dimension 4th-rank anisotropy decomposition:
     - `∑_{S_1} (v · u)^4 = 2 S_4(u)`, `∑_{S_2} (v · u)^4 = 6 ‖u‖^4 + 2(d - 7) S_4(u)`,
     - Unique isotropic combination `(7 - d) S_1 + S_2 = 6 ‖u‖^4` with universal `C_2 = 12, C_4 = 2, c_s^2 = 1/6` (recovering `#21836`'s `3 S_1 + 1 S_2` at `d = 4`, pure-`S_2` isotropy at `d = 7`, and positive-weight obstruction for `d ≥ 8`),
     - Exact single-simplex quartic anisotropy defect `(d + 1)(d + 2)(d^4 + d) - 3 d (d(d + 1))^2 = d(d + 1)^3(d - 1)(d - 2)` (vanishing at `d = 2` and positive for all `d ≥ 3`).
2. **§2 Fivefold `d = 4` Spacetime Uniqueness Lock:**
   - **Hodge 2-form self-duality:** `d - 2 = 2 ↔ d = 4`, and electric/magnetic component equality `C(d - 1, 1) = C(d - 1, 2) ↔ d = 4` (`d ≥ 2`).
   - **Yang–Mills marginality / scale invariance:** `[g_YM^2] = 4 - d = 0 ↔ d = 4`.
   - **Weyl gravitational curvature existence:** `12 dim(Weyl(d)) = d(d + 1)(d + 2)(d - 3) > 0 ↔ d ≥ 4` (`dim(Weyl(4)) = 10 = |S_1(A_4^*)|`).
   - **Ehrenfest Kepler/Bohr orbital stability:** circular-orbit second derivative sign factor `(d - 3)(5 - d) > 0 ↔ d = 4` — locking `d = 4` UNIQUELY as the sole spacetime dimension with both nontrivial gravitational Weyl curvature (`d ≥ 4`) and stable inverse-power orbits (`d ≤ 4`), as well as self-dual 2-forms and dimensionless Yang–Mills coupling.
3. **§3 Generic `A_d` / `A_d^*` Determinant Duality & Comparative Benchmark Table (`d ∈ {2, 3, 4, 5, 6, 8}`):**
   - Proves `det(A_d) = d + 1`, `det(A_d^*) = 1/(d + 1)`, `det(A_d) det(A_d^*) = 1`, and certifies all lattice and spacetime invariants simultaneously across `d ∈ {2, 3, 4, 5, 6, 8}` with zero global instances and `fake_retirements = 0`.

---

## Literature

Prior local corpus index (`library/INDEX.md`) and primary references consulted before formalization:

1. **QOU Lattice Isotropy & Generic Pullback Series:**
   - PR `#21836` (`A4StarFluidIsotropyAndEnsembleNSViscosityBridge.lean`) — `A_4^*` `3 S_1 + 1 S_2 = 6 ‖u‖^4` (`C_2 = 12, C_4 = 2, c_s^2 = 1/6`) 4th-rank isotropy.
   - `AdStarGenericAndSmallTWindowBridge.lean` — generic `A_d^*` closed-walk homology, unitary axis-pair bound `‖T_d‖ ≤ d + 1`, and planar rhombus eigenvalue law.
   - PR `#21999` & PR `#22014` — Waves 1–2 of the Generic QOU Pullback (`(r_V, r_W, r_D)` coupled Koszul, Chebyshev confinement, Weinberg angle, unification triangle, baryon hyper-stability, Witten parity).
2. **Root Lattices `A_d` and Dual Lattices `A_d^*`:**
   - J. H. Conway & N. J. A. Sloane, *Sphere Packings, Lattices and Groups*, 3rd ed. (Springer, 1999), Ch. 4 §6 (`det(A_d) = d + 1`, `det(A_d^*) = 1/(d + 1)`, kissing numbers `d(d+1)` and `2(d+1)`, Voronoi shells).
   - U. Frisch, B. Hasslacher, Y. Pomeau, *Lattice-Gas Automata for the Navier–Stokes Equation*, Phys. Rev. Lett. 56 (1986) 1505–1508 (4th-rank tensor isotropy for discrete hydrodynamics).
3. **Spacetime Dimensionality, Hodge Duality, Weyl Curvature & Ehrenfest Stability:**
   - P. Ehrenfest, *In what way does it become manifest in the fundamental laws of physics that space has three dimensions?*, Proc. K. Ned. Akad. Wet. 20 (1917) 200–209 (orbital stability in `d - 1` spatial dimensions).
   - F. R. Tangherlini, *Schwarzschild problem in `n` dimensions and the dimensionality of space problem*, Nuovo Cim. 27 (1963) 636–651.
   - M. Tegmark, *On the dimensionality of spacetime*, Class. Quantum Grav. 14 (1997) L69–L75 (Weyl curvature, Maxwell/YM self-duality, and orbital stability).

---

## Dual-Engine `120 / 115 / 85`-dps Comparative Table (`d ∈ {2, 3, 4, 5, 6, 8}`)

Verified simultaneously in `120`-dps `python-flint` (`arb`) and `115`-dps `mpmath` (`maxRelDiff = 2.88690883995e-115`, `maxFlintRelRad = 1.84409138802e-121`, `10/10` exact SymPy zero-defect identities, `0` numerical quadrature calls, `0` raw JSON floats):

| `d` | `det(A_d)` | `det(A_d^*)` | `Z(A_d)` | `\|S_1(A_d^*)\|` | `\|S_1\|+\|S_2\|` | `w_1 = 7 - d` | `Δ_4(d)` | `dim(Weyl)` | Ehrenfest `(d-3)(5-d)` | Hodge 2-Form SD |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `2` | `3` | `1/3` | `6` | `6` | `12` | `+5` | `0` | `0` | `-3` | No |
| `3` | `4` | `1/4` | `12` | `8` | `20` | `+4` | `2/15` | `0` | `0` | No |
| **`4`** | **`5`** | **`1/5`** | **`20`** | **`10`** | **`30`** | **`+3`** | **`1/4`** | **`10`** | **`+1` (> 0)** | **Yes (Unique!)** |
| `5` | `6` | `1/6` | `30` | `12` | `42` | `+2` | `12/35` | `35` | `0` | No |
| `6` | `7` | `1/7` | `42` | `14` | `56` | `+1` | `5/12` | `84` | `-3` | No |
| `8` | `9` | `1/9` | `72` | `18` | `90` | `-1` (< 0) | `21/40` | `300` | `-15` | No |
