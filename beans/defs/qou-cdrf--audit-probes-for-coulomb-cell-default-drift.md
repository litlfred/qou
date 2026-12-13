---
# qou-cdrf
$schema: bean/1.0.0
title: 'Audit probes for the coulomb_energy cell-default drift (c = q0sq vs c = 1)'
status: todo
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
