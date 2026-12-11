# Exact spectra at tower level 0 (the Bring map {5,4})

Date: 2026-12-07. PR #12788, issue #12787. Exact integer and algebraic arithmetic only (sympy over ZZ/QQ); no floats, no measured values.

## What was computed

`level0.py` builds the map from darts: `S = (1 2 3 4)`, `A = (0 1)` in S5, vertices = cosets of `<S>` (30), faces = cosets of `<SA>` (24). It writes `level0-adjacency.json`.

| Operator | Characteristic polynomial | Spectrum |
|---|---|---|
| vertex Laplacian `L0 = 4I - Adj` (30x30) | `x (x-2)^11 (x-4)^5 (x-5)^4 (x-6)^5 (x-7)^4` | `{0, 2^11, 4^5, 5^4, 6^5, 7^4}` |
| face Laplacian `L2 = 5I - Adj*` (24x24) | `x (x-10) (x-4)^5 (x-6)^5 (x^2-10x+20)^6` | `{0, 4^5, 6^5, 10, (5-sqrt5)^6, (5+sqrt5)^6}` |

Power traces, k = 0..6: `tr L0^k = 30, 120, 600, 3360, 20040, 124080, 787560`; `tr L2^k = 24, 120, 720, 4800, 34560, 264000, 2117760`.

`isotypic.py` splits each eigenspace under S5 (characters on the seven classes):

- vertex: 0 trivial; 2 = [3,2] + [3,1,1]; 4 = [2,2,1]; 5 = std [4,1]; 6 = [2,2,1]; 7 = [2,1,1,1].
- face: 0 trivial; 4 = [3,2]; 6 = [2,2,1]; 10 = sign; 5 +- sqrt5 = [3,1,1] each.

## Relation to main (corpus check first)

- The vertex spectrum and its typed split were already proved on main: `graph_spectrum` in `QOU/BringsSurface/BringDiscreteSunset.lean` (block `bring-discrete-sunset`), with the reflection parities. This audit agrees and adds nothing new there.
- The face spectrum was stated in block `bring-tree-cotree` as an exact computation "not yet proved in Lean". It is now proved in `QOU/BringsSurface/BringDualLaplacianSpectrum.lean` on the face Laplacian `lap2 = d1 d1^T` of `BringAmpereWire.lean`: minimal polynomial, minimality, power traces k <= 4, and the linear solve that fixes the multiplicities.
- The S5 split of the face spectrum is a computation here, not yet in Lean.

## Reading

The golden pair `5 +- sqrt5 = 5(1 +- 1/sqrt5)` appears only on faces, on the 6-dimensional irrep [3,1,1] (the exterior square of the standard representation). The vertex spectrum is integral. This is level 0 of the tower; the cuts estimate (min-max upper, Cheeger lower) for higher levels is queued.
