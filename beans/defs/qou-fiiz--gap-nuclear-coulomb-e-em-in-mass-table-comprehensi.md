---
# qou-fiiz
$schema: bean/1.0.0
title: 'GAP: nuclear Coulomb E_EM in mass_table_comprehensive is conditional — r_rms coefficient on ħc/m_π and A^(1/3) law not derived'
status: todo
type: task
created_at: 2026-11-28T22:20:59Z
updated_at: 2026-11-28T22:20:59Z
parent: qou-myts
blocking:
    - qou-cd2y
---

**Found 2026-11-28 by the precision-gates drain.** Blocks the β-stability witness regeneration (qou-cd2y).

`computations/mass_table_comprehensive.py` (~l.733) wires
`E_EM = em_energy_mev(Z, A, r_rms_cal3_conditional(A))` for Z ≥ 2 into `m_ruled_em_MeV`.

## Provenance verdict: NOT canonical (conditional), nothing fitted

- `r_rms_cal3_conditional(A)` = √(3/5)·`nuclear_radius_fm(A)` in `computations/coulomb_isospin_channel.py`, self-labelled "CONDITIONAL … coefficient 1 on ħc/m_π selected, A^{1/3} assumed. Not derived".
- `computations/coulomb_energy.py`: R0 = λ̄_π = ħc/139.57039 MeV (CAL-3, allowed), but the **coefficient 1** on λ̄_π is marked "THE UNDERIVED STEP" and the **A^{1/3}** law a "WEAK STEP" (density saturation assumed; qou-usft shows it fails for A ≤ 4).
- α is `_alpha_em_inv_derived(Q_MP)`, which rests on the CS Gram-ratio identification (qou-wkgp), not yet proved.
- Inputs beyond CAL-1/2/3: none numerically, but two modelling choices (coefficient, power law) are selected, not derived.

Related, not duplicated: qou-usft (derive the Coulomb radius and density shape; light-nucleus regime), qou-bn8e (intra-nucleon EM self-energy — a different quantity: per-nucleon, not inter-proton Coulomb), qou-nxvg (Coulomb/asymmetry q-integer assignment).

## Done when

Either (a) the nuclear Coulomb radius r_rms(A) used by `mass_table_comprehensive.py` is replaced by a derived expression (coefficient and A-dependence both derived, e.g. via qou-usft), with the `CONDITIONAL` label removed from `r_rms_cal3_conditional` and the producer's witness regenerated; or (b) the owner records a ruling that the conditional E_EM is acceptable as a canonical input to the mass table, and that ruling is linked here. Then qou-cd2y can proceed.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). r_rms_cal3_conditional still used by mass_table_comprehensive.py on main. The site-sum Coulomb (branch claude/coulomb-site-sum-radii-2026-12-14, no PR yet) makes c an output and is the live route to (a). Grouped under Theme C (Coulomb radius and shape).


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Precision/witness-hygiene group: card "Drain the mechanical precision beans now as non-math PRs?" posted in the thread (rec. A; ep6t, fiiz, cd2y stay owner-gated).
