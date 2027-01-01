---
# qou-gle4
$schema: bean/1.0.0
title: 'Bohr model: Bohr frequency rule from the photon word'
status: todo
type: task
created_at: 2026-12-15T13:37:08Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-afb0
targets:
    - 'conj:bohr-model-closure'
---

Gap (iv) of conj:bohr-model-closure. Show that the photon 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹ exchanged between Bohr levels m, n carries the energy E_m − E_n, so that rydberg_formula_cleared (QOU.Observations.BohrModel) becomes the Rydberg spectrum.


## 2026-12-23 — thread "Close mass, binding and spectra gaps"
Lean QOU/Observations/BohrFrequencyRule.lean (sorry-free, not on main yet). Given conservation of the total energy and additivity of the photon energy, w = E_m - E_n wherever the amplitude is non-zero, and Rydberg's formula follows. Limit on this bean's plan: if the level is read by the full twist, which is central, no element of the braid algebra on the atom's strands joins two levels (central_no_transition), the photon word included. STILL OPEN: an emission operator with strands of its own, and the two premises.
Note and copies: /mnt/project-files/coulomb-gaps-2026-12-23/.

## 2026-12-23 — same thread, third result
QOU/Observations/BohrTwistTransfer.lean (sorry-free, not on main yet). With strands of its own for the photon, a central reading of atom and photon is conserved without a premise and transfers m^2 - n^2. But 4->1 and 8->7 both transfer 15, so over a domain of characteristic zero no function of m^2 - n^2 is the Rydberg energy (no_energy_from_twist). STILL OPEN: energy conservation and additivity, and a further photon label.
Copy: /mnt/project-files/coulomb-gaps-2026-12-23/. BohrFrequencyRule.lean is in PR #18409.

2026-12-23 22:40Z: PR #18409 merged. The third-round Lean files are in PR #18553 (issue #18552), handed to the merge steward, who judges it against the accuracy limit.
