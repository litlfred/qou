---
# qou-cdrf
$schema: bean/1.0.0
title: 'Audit probes for the coulomb_energy cell-default drift (c = q0sq vs c = 1)'
status: completed
type: task
priority: high
tags:
    - coulomb
    - drift
created_at: 2026-12-13T03:30:00Z
updated_at: 2026-12-13T03:30:00Z
parent: qou-fcct
---

`coulomb_energy.mirror_displacement_mev` defaults to `cell="q0sq"` (production c = q0^2). Probes that divide its output by their own c assume c = 1 and must pass `cell="one"`. Four had not, so their committed witnesses were wrong (PR 13991, audit docs/audits/2026-12-13-fcct-range-inversion-and-mirror-cell-drift.md).

Numbers that changed in the witnesses: law H mirror median 14.90 % to 4.848 % (the bean/audit 4.85 % was right); skin T3 6.52 % to 17.80 % (K1 false, K4 true, as the 2026-12-04 audit said); 3H/3He c_req 1.0076 to 1.2415. No prose number changes; no paper block quotes the drifted values.

Fixed in PR 13991: surface_width_from_strands, one_radius_law, skin, coulomb_alpha_one_radius probes.

Open: audit every other caller of mirror_displacement_mev / coulomb_energy_mev that divides by or compares to a c (grep without cell=): mirror_nuclei_coulomb_systematics.py, two_term_qed_isotope_and_nucleon_compute.py, coulomb_mirror_killswitch_probe.py, spin_orbit_magic_shell_and_yukawa_mirror_coulomb_probe.py, coulomb_error_attack_probe.py, site_sum_all_mirror_probe.py, qbeta_nine_strand_stinespring_volume_probe.py (its comment says "cell c = 1 (main)"). Add a guard: probes must name cell= explicitly.

## 2026-12-15 — completed (round 3 slice 01, thread "Probe lattice stiffness and anisotropy")
Re-measured on main 13a638a0c2. All seven callers listed under Open now name cell= (mirror_nuclei_coulomb_systematics, two_term_qed, coulomb_mirror_killswitch, spin_orbit_magic_shell, coulomb_error_attack and qbeta_nine_strand pass cell="one" where they divide by their own c; site_sum_all_mirror passes q0sq). The requested guard exists: scripts/mirror-cell-explicit-guard.py (4c794e61c5, 2026-12-13) reports "0 call(s) without an explicit cell=". Remaining default coulomb_energy_mev(Z, A) callers use the production cell on purpose (e.g. one_density_probe rescales by q0^2/c).
