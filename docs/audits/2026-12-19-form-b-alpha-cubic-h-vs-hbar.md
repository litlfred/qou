# Form-B α cubic: two solvers, two cubics (h² vs ħ_q²)

Date: 2026-12-19. Bean `qou-rlqb` (found while fixing the reference-literal gate). Read-only diagnosis; no number is changed here.

## Finding

The corpus has two Form-B Bring-Schwinger solvers. They disagree at about 1 ppb in 1/α:

| solver | 1/α at the proton q₀ |
|---|---|
| `tetrahedral_3d_simplicial_binding.solve_form_b_alpha` (Arb, certified) | 137.03599912695091242 |
| `probes/inner_gamma_w_radiative_box_beta_probe._solve_real_cubic_closed_form` (Cardano) | 137.03599927134113412 |
| CODATA 2022 (comparison only) | 137.035999177(21) |

The gap is 1.44e-7 in 1/α, i.e. 1.05e-9 relative.

## Cause

It is **not** precision, the root bracket, or the Markov convention (C vs D). Neither cubic contains the Markov parameter. Both solvers are correct for the cubic they solve. The two cubics are different:

- tetrahedral solver: −H·**h²**·α³ + H·α² + T·α − 1 = 0, with h = q − q⁻¹;
- inner-gamma probe: −H·**ħ_q²**·α³ + H·α² + T·α − 1 = 0, with ħ_q = 1 − q⁻¹.

T = q[9]_q[10]_q + 2/(3π) and H = [2]_q/(8π) are the same in both. At q₀, h² = 0.0437062 and ħ_q² = 0.0098172. I re-solved both cubics with `mp.findroot` at 50 dps from the same T and H, and that reproduces the two values above to 20 digits. The tetrahedral solver's own output also matches its cubic.

## What the corpus says

- `observations/fine-structure-observation.md` (eq. at line 29) writes the factor as (1 − h²α) with h = q − q⁻¹, "the Hecke structure constant".
- `braids-and-knots/alpha-em-habiro-bar-involution.md` defines the Habiro element H(q) = [2]_q(1 − h²α). It proves the element is bar-invariant, which holds because h² is invariant under q ↦ q⁻¹.
- `knots-particles-confinement/electroweak-higgs-torus-link-triplet-table1-data.md` (row "1-loop Schwinger fixed point") writes (1 − ħ_q²α). The same form appears in `predicted-spectra/weak-kms-passivity-and-neutron-lifetime.md`.

ħ_q² = (1 − q⁻¹)² is **not** bar-invariant, so the ħ_q² form does not fit the proved Habiro element. That is a structural reason to prefer h². It is my judgement and not a ruling. The accuracy against CODATA plays no part in it: h² misses by −0.36 ppb and ħ_q² by +0.69 ppb, and a residual is not a selection criterion.

## Blast radius (measured by grep, 2026-12-19)

- 66 Python files call `solve_form_b_alpha` (the h² form).
- 18 files build the cubic coefficient as `(hbar_q0 ** 2) * h_hab` (the ħ_q² form). They include the inner-gamma witness, which feeds the weak / τ_n heldout chain (`weak_one_b_heldout`).
- 2 content blocks state the ħ_q² form, and at least 2 state the h² form.

## Status

The question is open and needs an owner decision on which coefficient is canonical. Nothing changes until then.

## Ruling (2026-12-19 11:43Z)

The owner chose **"Use h² everywhere"** on the decision card. The card asked about the α_EM cubic. All 18 Python sites that solved that cubic with ħ_q² now use h² = (1/(1−ħ_q) − (1−ħ_q))², which equals (q − q⁻¹)² exactly. Their producers were re-run. The EM column of `tbl:electroweak-higgs-torus-link-triplet-table1-data` now reads (1 − h²α).

**Not covered by the card:** the electroweak cubic for α_v = 1/N_v also carries ħ_q² (same table, second column; `predicted-spectra/weak-kms-passivity-and-neutron-lifetime.md`; the `t_ew` solves in the same probes). It is unchanged and is put to the owner separately.

## Ruling, electroweak cubic (2026-12-19)

Owner card tap 11:53:13Z, option *"Switch EW to h squared"*. The EW α_v cubic now uses h² at every remaining site (it had been ruled on 2026-12-18 for the vev fixed point, but 20 producers and several residual checks still used ħ_q²). One further EM site, `sm8w_neutrino_unknot_sweedler_lift_probe.py::solve_alpha_em`, was missed by the first sweep because it calls `schwinger_branch` with `hbar_sq`; it is switched too. At q₀, N_v moves from 262.418168819 to 262.418168859 (1.5e-10 relative). Comparison sweeps that tabulate both coefficients on purpose (`ew_vev_gaps_probe.py`, `mtower/f8h_vweak_bar_probe.py`) are left as they are.
