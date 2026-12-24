# Mirror-odd spin-orbit candidates on the shell-closure test (written before the run; scope a)
Literature first and prior results: PR 12145, 12343, 12376 (audits 2026-12-05/06 spin-orbit-*): window C/D 2.18..22.7, only the l.s/l.sigma convention and D underived. Not repeated: the (C,D) grid and the q-1 candidates. This adds only the bar-odd candidates of audit 2026-12-06-framing-twist-chiral-tower-one-grading.
Convention and scorer: imported from spin_orbit_ratio_window_probe (e = n+3/2 - C l.s - D(l(l+1)-n(n+3)/2); hits = top-7 gaps matching 2,8,20,28,50,82,126).
Frozen candidates (bar-odd under q->1/q): C in {t=tanh(lambda/2), s=(q-q^-1)/4, 2t, 2s} (2x = l.sigma convention). D in {0, C/2, C/4, C/8} (ratio C/D = inf, 2, 4, 8; inside the known window except 0 and 2). 16 pairs.
Predictions: P1 no pair reaches 7/7 (chance rate in grid is 31/2501). P2 at most 1 of the 16 reaches >=6 hits (expected by chance ~3). P3 D=0 never reaches 4. Reading, not derived, whatever happens: D is an underived radial choice, and bar-odd D has no source here.
Nothing wired. AME not used.

## Results (probe run after this file; result.json)
- P1 FAILED: C=2t, D=C/4 and C=2s, D=C/4 both give 7/7 (2,8,20,28,50,82,126). C = 2 tanh(lambda/2) = 0.10425, D = tanh(lambda/2)/2 = 0.02606, ratio 4; the grid best was (0.105, 0.0255).
- P2 FAILED nominally (2 pairs at >=6), but t and s differ by 0.3 percent, so these are one independent hit among 8 distinct pairs; chance of a 7/7 per grid point is 31/2501 = 1.2 percent, so about 10 percent look-elsewhere over 8. Weak evidence; D=C/4 is a chosen radial coefficient, not derived.
- P3 held: D=0 gives 3 hits for all four C.
- Lean: QOU/Nuclear/MirrorOddSpinOrbit.lean (generic field, oddness of tanh(lambda/2) and (q-q^-1)/4 proved; class MirrorOddSpinOrbit, no instance). lean-direct exit 0.
- qou_substrate import fixed by pip install python-flint (and PYTHONPATH, not python -I).
