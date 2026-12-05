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
