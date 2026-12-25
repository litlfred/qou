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

## 3. Recheck of the other three probes
Convention check: the published table in `2026-12-04-coulomb-alpha-one-radius-and-quasispin-preformation.md` (c = 1: ³H/³He +24.2 %, ⁷Li/⁷Be +27.8 %, c_req 1.242 and 1.278) is reproduced exactly by `cell="one"` (0.9482 MeV at ³H/³He), and **not** by the default `q0sq` (0.7696 MeV). So every probe that divides by its own c needs `cell="one"`, and the committed witnesses of the three probes below had been regenerated with the wrong numerator (the default had become `q0sq`). The audit text was right; the committed witnesses were not.

| probe | committed witness (drifted) | after `cell="one"` | matches the original audit? |
|---|---|---|---|
| `one_radius_law_probe` (law H) | H 14.90 %, L2 12.52 %, H1 false | **H 4.848 %**, L2 7.784 %, H1 true | yes (4.85 %, 7.8 %) |
| `skin_probe` | L2 12.52 %, T1 7.45 %, T3 6.52 %, K1 true, K4 false | L2 7.784 %, T1 16.27 %, **T3 17.80 %**, K1 false, K4 true | yes (addendum 2: K1, K2, K3 fail, K4 holds) |
| `coulomb_alpha_one_radius_probe` | dEC_c1 0.7696, err +0.76 %, c_req 1.0076 (³H/³He) | dEC_c1 0.9482, c=1 err +24.15 %, c=q0² err +0.763 %, c_req 1.2415 | yes (+24.2 %, +0.76 %, 1.242) |

Conclusions. (a) The "T3 6.5 % beats L2" lead existed only in the drifted witness; the audit's recorded negative stands. No content block, bean or audit quotes the 6.5 % or the c_req 1.0076 (grep of `folio/`, `docs/`, `beans/`). (b) The α-WKB columns do not use the mirror numerator and did not move. (c) Headline numbers that change in the committed witnesses: law H 14.90 % to 4.848 %, skin T3 6.52 % to 17.80 %, ³H/³He c_req 1.0076 to 1.2415. No number in prose changes.

## 4. qou-cdrf: the other seven callers, and a guard
Every `mirror_displacement_mev` call under `computations/` now names `cell=`; `scripts/mirror-cell-explicit-guard.py` fails on any that does not (0 now).

| caller | intent | action |
|---|---|---|
| `coulomb_error_attack_probe` (3 sites) | c = 1 analysis (`r_eff(c=1)`, rebuilt formula) | `cell="one"`; E1 check was FAIL, now PASS; witness regenerated (dEC_main 0.7696 to 0.9482, model/cmp 1.0076 to 1.2415) |
| `qbeta_nine_strand_stinespring_volume_probe` | c = 1 then divides by q0² | `cell="one"`; witness regenerated. The committed `cell_q0sq` row had divided the q0² value by q0² again (ΔE 0.6246); the correct q0² cell is 0.7696 MeV, Q_β(³H) 0.01198 MeV (−35.6 %). The row labelled "production" is c = 1 (0.9482 MeV, Q_β −0.1666 MeV). |
| `mirror_nuclei_coulomb_systematics`, `two_term_qed_isotope_and_nucleon_compute`, `coulomb_mirror_killswitch_probe`, `spin_orbit_magic_shell_and_yukawa_mirror_coulomb_probe`, `site_sum_all_mirror_probe` | production (q0²) | `cell="q0sq"` made explicit, no value change; a stale comment (+0.847 MeV, +10.95 %) in `two_term_…` corrected to +0.76 %. |

Not covered: `coulomb_energy_mev` has 77 callers without `cell=`; they use the production default and were not audited for a c = 1 assumption.

## 5. The 77 `coulomb_energy_mev` callers without `cell=`
Scanned for any call within three lines of a c = 1 / q0² / "/ c" / "× c" handling. Three needed a read: `one_density_probe.coulomb_ball` (multiplies the default by q0²/c, correct for the q0² default), `composite_beta_writhe_coulomb_accuracy_probe` (already names `cell="one"` for arms A/B and says why; the default `derived` step is the production cross-check), and `contact_dependent_budget_probe` / `excess_probe` / `swave_spread_probe` (use the default as the production value; no division by their own c). No caller found that assumes c = 1 with the default. The other ~70 use the production Coulomb as given, mostly as `pre = strong − E_C` in the contact-budget probes. Not verified: whether any of their *committed witnesses* were generated before the 2026-12-04 flip and never regenerated (that is staleness, not a wrong convention); a rerun of each would show it.
