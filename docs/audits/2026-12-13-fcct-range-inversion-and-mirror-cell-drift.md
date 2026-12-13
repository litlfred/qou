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
