# Preregistration: dn2m stage 6″, a bound test that admits barrier-held levels (`qou-dn2m`)

- **Date (UTC):** 2026-12-11, committed before the run.
- **Requested by:** Carl's own tap "Fix the quasi-bound test first" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMQ7KeMxUUQBEeiMytqm41zW).
- **Base:** stage 6′ wells, unchanged: species-resolved E_F, corpus Coulomb for protons, one radius r0_fcc, the same test nuclides.
- **Why:** stage 6′'s W1 ("top level < 0 MeV") cannot tell a level held behind the Coulomb or centrifugal barrier from a discretised continuum (box) state.

## W1″ (replaces W1; W1 is still reported as written)

A Fermi-shell level (n_r, l) of species τ is **held** when both of these hold:
1. **Below its barrier:** E < B_l. Here `B_l = max_{r ≥ r*} V_eff,l(r)`, with `V_eff,l = V_nuc + V_C + ħ²l(l+1)/(2m r²)`, and `r*` the position of V_eff,l's minimum. For a neutron with l = 0 and no Coulomb, B_0 = 0.
2. **Box-stable:** the level moves by less than 0.05 MeV when the box grows from R + 8λ̄_π to R + 16λ̄_π. A continuum state scales with the box; a held level does not.

W1″ passes for a nuclide and species when every level of its Fermi shell is held. W2 (D_F in the chamber) is unchanged. For each shell, the outcome rule of stage 6 applies with W1″ in place of W1. Nothing else changes, and no AME value is read.
