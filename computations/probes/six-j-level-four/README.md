# Level-4 6j-symbols (integer spins), generator for `HeckeTemperleyLieb/SixJLevelFour.lean`

Run from this folder, in order:

1. `python3 gen.py 4 0,2,4`: exact (sympy) Kirillov–Reshetikhin 6j at `q = e^{iπ/6}` in the square-root-free
   vertex gauge `φ(x,y;z) = Δ(x,y,z)√[z+1]`; checks the pentagon (222 nontrivial instances, 0 failures). Writes `F4.pkl`.
2. `python3 rig.py`: linearised pentagon (245 nonzero rows, rank 41) and gauge map (11 vertices, rank 8); checks `L·G = 0`.
3. `python3 cert.py`: left inverse `R` of the gauge map and certificate `M` with `M·L_S = I − G·R`.
4. `python3 genlean.py && python3 assemble.py`: writes the Lean file.

`cmp.py` checks the gauge relation to the unitary q-6j of the colour engine (`../mtower/m3_fusion/fusion_engine.py`,
PR 11620) at generic `q = 1.3`: max deviation ~6e-30 over 127 admissible entries.

## Full SU(2)_4 (half-integer spins), `HeckeTemperleyLieb/SixJLevelFourFull.lean`

1. `python3 gen.py 4 0,1,2,3,4`: 329 admissible entries, values in Q(√3); pentagon 3278 nontrivial instances, 0 failures.
2. `python3 sqrt3gauge.py`: no vertex gauge of the form √3^n makes all entries rational (GF(2) system inconsistent).
3. `python3 full_rig.py && python3 full_rank_g.py` (~2 min): exact sparse elimination over Q(√3). Linearised
   pentagon rank 299 = 329 − 30, gauge rank 30 (35 vertices − 5 simples). So H³_DY = 0 for the full SU(2)_4
   (computed; the Lean certificate exists only for the integer-spin part).
4. `python3 genfull_lean.py`: writes the Lean pentagon file (about 3 min and 5 GB peak to compile; 25 kernel decides).

## All levels `k` (round 5): `levelk.py`, `levelk_modp.py`

Level-generic exact arithmetic over `K = ℚ(d)`, `d = 2cos(π/(k+2))` (degree `φ(2(k+2))/2`;
`k = 5`: `x³ − x² − 2x + 1`, `k = 6`: `x⁴ − 4x² + 2`). In the gauge `Δ(x,y,z)√[z+1]` every
F-symbol lies in `K` (the quantum integers are polynomials in `d`), so no further square roots.

- `python3 levelk.py k`: F-symbols, pentagon at every admissible outer configuration (0 failures for
  `k = 4..10`), and exact ranks over `K` of the linearised pentagon `L` and the gauge map `G` (slow past `k = 5`).
- `python3 levelk_modp.py k`: same F-symbols, then ranks mod a prime `p ≡ 1 (mod 2(k+2))` with `d ↦ ζ + ζ⁻¹`.
  Rigorous: reduction can only lower ranks, and `L·G = 0` gives `rank_K L + rank_K G ≤ N`; so
  `rank_p L + rank_p G = N` forces `ker L = im G` over `K`, i.e. `H³_DY = 0`.

| k | entries N | rank L | vertices | rank G | H³_DY |
|---|---|---|---|---|---|
| 4 | 329 | 299 | 35 | 30 | 0 |
| 5 | 784 | 734 | 56 | 50 | 0 |
| 6 | 1680 | 1603 | 84 | 77 | 0 |
| 7 | 3312 | 3200 | 120 | 112 | 0 |
| 8 | 6105 | 5949 | 165 | 156 | 0 |
| 9 | 10648 | 10438 | 220 | 210 | 0 |

In every case `rank G = #vertices − (k + 1)`: one scalar per simple object acts trivially.
