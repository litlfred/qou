# Triangles, spin and motion: why two predictions failed (2026-12-27)

Exploratory; no measured value used. Bond candidates B1 to B4 and the predictions are in PREREGISTRATION_2_spin_motion.md; each candidate is a choice. Outputs: fixed_sites.out.txt, run_motion.out.txt, run_big.out.txt, five.out.txt, run_last.out.txt. motion.py was corrected once after its first run, because rounding let states of the wrong exchange symmetry grow in; the first run's values for A = 3, S = 3/2 and A = 4, S = 1 were wrong and were replaced.

## Cause of the failures
Minus the isospin-only bond on fixed sites is the Heisenberg antiferromagnet. On all 312 connected FCC contact graphs with 2 to 7 nucleons:
- balanced two-colour graphs (32): the lowest isospin always wins, as the Lieb-Mattis theorem says;
- unbalanced two-colour graphs (9): it always fails, and the isospin is |n1 - n2|/2, again the theorem;
- graphs with a triangle (270): it fails on 11. The code's sites for A = 6 are of this kind;
- one graph with an odd cycle and no triangle: it wins.
So triangles allow a failure but do not force one, and a graph without triangles can fail too.

## Scores
| | Result |
|---|---|
| F1 | held |
| F2 | held: under B3 all 6 contacts of the tetrahedron are bonded, S = T = 0 at A = 4 and 8 |
| F3 | held, checked to A = 10: under B4 each step into an even A is larger than its neighbours |
| F4 | FAILED for A = 3 at V/K = 30 and for A = 4 from V/K about 20 up, where the largest spin wins under B2. Held for V/K <= 17 (A = 4, boxes n = 4, 5) and <= 20 (A = 3, n = 6) |
| F5 | probably held: at V/K = 7 a pair is not bound (threshold 7.80) and four have E/K = -7.6, -4.8, -3.6 in boxes n = 4, 5, 6. Not extrapolated |
| F6 | UNDECIDED: under B2 the energy of four below two pairs is still shrinking with the box (V/K = 10: 0.95, 0.67, 0.50 K for n = 4, 5, 6) |
| F7 | held in the box n = 4 only: E5 - E4 = +6.4, +4.4, +1.4, -1.3, -4.5 K at V/K = 7, 8, 9, 10, 12 |

By hand: on fixed sites B2 gives exactly the numbers of B1 (equality with all spins parallel), so spin of this kind alone repairs nothing.

## Reading
- B4 does best on what was tested: regular steps on fixed sites and a full tetrahedron up to the factor (1 + r)/2. A neutron pair needs V/K > 7.80/0.736 = 10.6, so for V/K between 7.8 and 10.6 a deuteron binds and two neutrons do not.
- B4 is NOT the ruled bond. The ruled e is zero on two neutrons; B4 adds a second, weaker channel with r = 0.736 taken from today's code weights.
- With B3 or B4 two like nucleons do attract. B3 is wrong as it stands: two neutrons would bind whenever a deuteron does.
- Five moving nucleons were run for B3 only. B4 was run moving only for A = 3 (n = 6) and A = 4 (n = 4).
- Missing: g, K, the Coulomb energy, more than 5 moving nucleons, any orbital spin force.

# Part 2: five moving nucleons, and neutrons (16:00 to 16:45 UTC)

Programs five_b4.c, five_b4.py; outputs five_b4.out.txt (checks), run_five.out.txt, run_big5.out.txt. The first version was wrong whenever r was not 1 (it left out how often each filling of states occurs). Its output is kept as five_b4.first-run-wrong.txt and is not used. The corrected version reproduces five earlier results to 4 decimals.
**B5** is the alpha-beta thread's version: V on isospin 0 and rV on isospin 1, any spin, r = 2/3.

## Fifth nucleon: E5 - E4 in units of K, same box
| | 64 sites | 80 sites | 100 sites |
|---|---|---|---|
| B4, V/K = 8 | +6.45 | +3.60 | +3.60 |
| B4, V/K = 9 | +4.81 | +2.40 | +2.17 |
| B4, V/K = 10 | +2.52 | | |
| B5, V/K = 8 | +2.40 | | |
| B5, V/K = 9 | -0.35 | -1.56 | |
| ruled bond (B2), V/K = 9 | +8.62 | | |
Under B4 the difference stays positive in every box run, as for a nucleon that is free of the other four. It falls from 64 to 80 sites and hardly changes from 80 to 100 (the boxes also differ in shape). This is not a proof: the boxes are small and not extrapolated. The 100-site run stopped at its step limit (error a few 0.001 to 0.01).

Four under B4 lie well below two pairs in the same box of 216 sites: -3.55 against -1.29 (V/K = 8) and -5.90 against -1.73 (V/K = 9).

## Neutrons
- Two neutrons bind for rV > 7.80 K (exact, infinite lattice): V/K > 10.60 for B4 and 11.70 for B5. A deuteron binds for V/K > 7.80.
- Three and four neutrons under B4 at V/K = 9, 10: positive energy, falling as the box grows, so no sign of binding.
- MANY neutrons (by hand, an upper bound on the energy): B5 binds a large block of neutrons for V/K > 2/r = 3, so always when the deuteron binds. B4 does for V/K > 6/r = 8.15. So "deuteron bound, no neutrons bound" leaves at most 7.80 < V/K < 8.15 for B4 and nothing for B5. Under the ruled bond neutrons never bind.

## Scores
F8 held (V/K = 8, 9, 10, 64 sites; also 80 and 100 where run). F9 held, and more strongly at 80 sites. F10 held.
