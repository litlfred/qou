# Level-4 6j-symbols (integer spins), generator for `HeckeTemperleyLieb/SixJLevelFour.lean`

Run from this folder, in order:

1. `python3 gen.py 4 0,2,4`: exact (sympy) Kirillov–Reshetikhin 6j at `q = e^{iπ/6}` in the square-root-free
   vertex gauge `φ(x,y;z) = Δ(x,y,z)√[z+1]`; checks the pentagon (222 nontrivial instances, 0 failures). Writes `F4.pkl`.
2. `python3 rig.py`: linearised pentagon (245 nonzero rows, rank 41) and gauge map (11 vertices, rank 8); checks `L·G = 0`.
3. `python3 cert.py`: left inverse `R` of the gauge map and certificate `M` with `M·L_S = I − G·R`.
4. `python3 genlean.py && python3 assemble.py`: writes the Lean file.

`cmp.py` checks the gauge relation to the unitary q-6j of the colour engine (`../mtower/m3_fusion/fusion_engine.py`,
PR 11620) at generic `q = 1.3`: max deviation ~6e-30 over 127 admissible entries.
