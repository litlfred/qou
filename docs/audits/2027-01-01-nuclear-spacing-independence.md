# The nuclear spacing 3/2 cannot be derived from the other premises

**Date:** 2027-01-01. **Named choice:** N47. **Beans:** qou-nq47, qou-djv9.
**Lean:** `QOU/Nuclear/NuclearSpacingIndependence.lean` (any ordered commutative ring), `QOU/Transcendental/Nuclear/SiteRepulsionStrictAnti.lean` (real numbers). No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`.
No measured value is used in a proof, nothing is fitted, and no production value, definition or scorecard row changes.

## What 3/2 is

N47 has two clauses, in the unit `ℓ = λ̄_π`.

1. A bond has two strands of range `ℓ`, so the range of the bond is `a = ℓ/2`.
2. The distance of neighbouring sites is the mean separation of `e^{-r/a}` in three dimensions, `d = 3a = (3/2)ℓ`.

The number 3/2 is clause 2. This note keeps clause 1 and asks about clause 2.

## Do the axioms force it? No.

The axioms of the quantum observable universe and S0–S2 name no length. The premises that do speak of the nuclear lattice are the decay law of one strand, clause 1, the face-centred cubic sites (N48), and contacts between nearest sites. `exists_model` gives a model of all of them at every `d > 0`, with the same strand law, unit, range and contacts. `no_spacing_rule`: no rule computes `d` from those data. `two_models` shows `d = (3/2)ℓ` beside `d = ℓ`.

Earlier results compared two readings of one density (`SpacingRatioFree`) or used a list of lengths without the lattice (`T2NuclearLengthStrandPair.ratio_independent`). The new models contain the sites and the contacts.

## Do the results depend on it? The strong part does not; Coulomb and kinetic energies do.

* `strong_same`: everything computed from the contacts is equal in all models.
* `pairSum_determines_spacing` with `siteRepulsion_strictAnti`: the Coulomb energy of charges on the sites decreases strictly with `d` at fixed `a`, so one value of it fixes `d`. The choice cannot be removed from a row with such a term.
* `fermi_determines_spacing`: the same for a kinetic energy proportional to `1/d²`.

Size (from `coulomb_energy.py`): raising `d` by 1 % lowers the Coulomb energy by 0.73 % at `A = 5` and 0.94 % at `A = 208`. The mode `d = ℓ` raises it by 29 % and 44 %.

### The 27 rows counted under this choice

Only 20 use 3/2. The entry "nuclear length" in the count also covers other lengths.

| Length used | Rows | Which |
|---|---:|---|
| `d = (3/2)ℓ`, in Coulomb or the Fermi energy | 20 | `mirror_coulomb` (A ≥ 5), `mirror_coulomb_site_sum`, packed-site mirror Coulomb, `coulomb_3h_3he_fcc_poisson`, `rank_two_fermi_hop_qbeta`, `binding_one_density` (4 versions), `binding_pauli_ladder`, `binding_pauli_ladder_edge_share`, `q_beta_pauli_ladder`, `q_beta_pauli_pairing`, production binding with ladder and pairing, the four quartet rows, `tetrahedral_3d_simplicial`, `nuclear_rest_mass_3d` |
| `d_Bor = 8 G_q ħc/m_p` | 4 | `coulomb_3h_3he_watson_fcc`, `mirror_coulomb_watson_fcc`, `dd_mirror_split_watson_fcc`, `sylvester_blob_qbeta_qalpha` |
| lattice step `ℓ`, so `d = √2 ℓ`, with Coulomb radius `ℓ A^{1/3}` | 2 | the two `λ̄_π` comparison rows of the β table |
| none: the headline subtracts the **measured** ³He–³H splitting | 1 | `q_beta_tritium_15_strand` (its registry entry says "derived Coulomb") |

The row list was read from the code and the registry. The rows were not recomputed.

## Does another choice imply it? No.

* **Coulomb cell or shell radius with one density.** A ball of radius `cℓA^{1/3}` at the density of the sites has `d³ = (4√2π/3)c³ℓ³`. The shell radius `c = 1` gives `d = 1.809 ℓ`, the Coulomb cell `c = q₀²` gives `2.229 ℓ`. Neither is 3/2 for any `q ≥ 1` (`OneDensityOneLength.not_cell_of_one_le`), so these choices conflict with N47 on one density.
* **Strand counts.** `spacing_iff_strand_counts`: two strands over `d` decay as much as `k` strands over `ℓ` iff `2d = kℓ`. So 3/2 says that a two-strand bond across one spacing decays like three strands across one pion length. With `k` the number of colours this is a reading, not a consequence. The mean separation gives 3 for a different reason, the dimension of space, and with both equal to 3 the model cannot tell the two readings apart.
* **Equilibrium, volume, entropy, touching-bag and Planck-step rules** failed or are circular in the earlier notes ([principles](2026-12-19-spacing-principles.md), [two-Yukawa](2026-12-24-n47-two-yukawa-fcc-equilibrium-attack.md), [length from q₀](2026-12-07-nuclear-length-from-q0.md)). They were not repeated.

## Limits

The independence is relative to the premises listed. A new premise could fix `d`. N47 stays a named choice.
