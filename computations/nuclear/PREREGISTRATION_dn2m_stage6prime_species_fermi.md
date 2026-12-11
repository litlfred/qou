# Preregistration: dn2m stage 6′, species-resolved Fermi energies (`qou-dn2m`)

- **Date (UTC):** 2026-12-11, committed before the run.
- **Requested by:** Carl's own tap "Species-resolved Fermi energies" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMJxDzSd5QgoAdU69qwXDWAL).
- **Base:** stage 6 (`PREREGISTRATION_dn2m_stage6_well_depth.md`): the one-radius well at `R = r0_fcc A^{1/3}`, fold range λ̄_π/2, and the same test nuclides. Checks W1–W4 and the outcome rule are unchanged.

## The change

Each species τ fills its own Fermi sea in the common volume:
- `ρ_τ = (N_τ/A)·3/(4π r0_fcc³)`;
- `k_τ = (3π²ρ_τ)^{1/3}`;
- `E_F,τ = (ħc)²k_τ²/(2m_p)`.

For Z = N this is stage 6's E_F exactly. Both species' Fermi levels sit at −B_pre/A, the corpus separation rule, now applied per species:
- **Neutrons:** `V_n = E_F,n + B_pre/A`.
- **Protons:** the well is `−V_p·f(r) + V_C(r)`. `V_C` is the potential of a uniform ball of charge (Z − 1)e at the corpus Coulomb radius (`coulomb_energy.nuclear_radius_fm(A, "q0sq")`, α from `alpha_em_hbar_c_mev_fm()`; Carl's ruling c = q₀², Z(Z−1)). The Fermi level condition gives `V_p = E_F,p + B_pre/A + V_C(0)`, with the Fermi sea measured from the well bottom at r = 0.

Nothing else changes. No AME value is read, and nothing is chosen by its miss. The l² projection at the Fermi shell, and W1/W2, are as in stage 6, now per species with its own well. Stage 6's symmetric numbers are reprinted beside the new ones.
