# qou-fcct: why does the strand-pair fold land within 1 % of q0²? And a silent cell-default drift

**Date:** 2026-12-13 · **Bean:** `qou-fcct` · **Prereg:** `computations/probes/fcct_range_inversion/PREREGISTRATION.md` (committed before the probe). Nothing is wired.

## Literature
As in `2026-12-05-surface-width-from-strand-pair.md` (Krappe–Nix–Sierk 1979; Möller et al. 1995; Helm 1956). None gives a q-dependent Yukawa range; FRDM's a_den = 0.70 fm is a fit.

## 1. Range inversion (scope-(a) negative on the menu)
Solving c_eff(3; a) = q0² for the fold's range gives **a\* = 0.49190 λ̄_π** (1.62 % below the production 1/2).
Menu fixed in advance (1/2, 1/(1+q0), 1/(2q0), 1/(1+q0²), q0/(1+q0²)); hit window 0.3 %.
Offsets of a\*: −1.62 %, +3.79 %, +9.20 %, +9.79 %, −1.08 %. **No hit** (expected under the null: 0.095). R0 held, R1 held.
R2 failed (information only): with a\* the mirror median is 3.58 %, worse than 3.09 % at a = 1/2.
Reading: the +0.83 % at a = 1/2 is not explained by a closed form on this menu; it stays an unexplained near-coincidence. The anchor c(3) = q0² and the strand-pair fold remain two separate Conditional routes. This does not exclude other forms outside the menu.

## 2. Found on the way: the mirror numerator changed under the probes (precision/drift, not a model result)
`coulomb_energy.mirror_displacement_mev` now defaults to `cell="q0sq"` (production c = q0²). Four probes divide its output by their own c_eff, and say in comments they expect **c = 1**: `surface_width_from_strands`, `coulomb_alpha_one_radius`, `skin`, and (by the same pattern) `one_radius_law`. On current main, `surface_width_probe.py` therefore prints a k = 2 mirror median of **16.32 %**, and its committed witness records 16.32 %, not the 3.09 % in the bean and PR #11829. Passing `cell="one"` reproduces **3.094 %** and P3/P4 hold again.
* Fixed here: `surface_width_probe.py` (and its witness), plus the new probe.
* **Not changed here** (listed for the owner of each): `coulomb_alpha_one_radius_probe.py:75`, `skin_probe.py:35`, `one_radius_law_probe.py:103,120`. Their recorded medians (law H 4.85 %) should be re-checked; I did not rerun them.
* Cause (which commit flipped the default) not isolated: `git log -S` shows only the latest commit touching the file.

## 3. Recheck of the other three probes (coordinator request)
| probe | old committed witness | after `cell="one"` | verdict |
|---|---|---|---|
| `one_radius_law_probe` (law H) | H 14.90 %, L2 12.52 %, H1 false | **H 4.848 %**, L2 7.784 %, H1 true | drift in the witness only; the bean's 4.85 % was right and is reproduced |
| `skin_probe` | L2 12.52 %, T1 7.45 %, T3 6.52 %, K1 true, K4 false | L2 7.784 %, T1 16.27 %, T3 17.80 %, **K1 false, K4 true** | the recorded skin result flips: T3 is worse than L2, so the FCC-core + skin lead fails on the mirror median |
| `coulomb_alpha_one_radius_probe` | dEC_c1 0.7696, err +0.76 %, c_req 1.0076 | not changed | **unresolved**: `cell="one"` now gives 0.9482 there, so the old "c = 1" number matches today's `q0sq` cell, not `one`. The probe's meaning of "production c = 1" needs the owner; I left its code and witness as committed. |
Fixed here: law H and skin (code + witnesses). The c_req = 1.0076 and the α-touching claims built on that witness are unverified until the third is settled.
