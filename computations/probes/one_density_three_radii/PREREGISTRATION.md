# Preregistration: one nuclear density for all three radius-reading terms (2026-12-07)

Written and committed alone before the probe is run. Scope (a): a Conditional comparison only. Nothing is wired, no
production number moves; any move goes to the owner on a card. Not blind: the units report, Law H, the
surface-width audit and the ladder scores below were all known when this was written.

Thread "Resolve the three-radii units issue". Coordination: the Coulomb thread owns the Coulomb radius and the
site-sum wiring (PR 12624); the symmetry-energy thread owns the ladder scale (Law H local density, PR 12599). This
probe owns the third term (the folded-Yukawa shell term, which reads c = 1) and the question "what does every scored
row do when all three terms read one density".

## The finding to resolve (units report, 2026-12-07, qou main 01742ce3d)
One production binding row reads three radius coefficients in R = c·λ̄_π·A^(1/3), λ̄_π = ħc/m_π (CAL-3):
- Coulomb `coulomb_energy.coulomb_energy_mev`: c = q0² (k = 1 in m_π: E_C ∝ α m_π / c);
- shell term `nuclear_shell_term.ShellTerm`: c = 1, in three places (well radius, Fermi depth density, ħω);
- Pauli ladder (Conditional row) `pauli_ladder_conditional`: c = c_fcc = (3/(4π√2))^(1/3)·(3/2) = 0.829003 (k = 2).
Read as pion masses that is 113.3 / 139.6 / 168.4 MeV. One nucleus has one volume, so this is a convention defect.
Also: `coulomb_isospin_channel.r_rms_cal3_conditional` docstring says coefficient 1 but returns q0² (stale; fixed
in this PR as a docstring-only change).

## Corpus and literature read first
- `docs/audits/2026-12-05-one-radius-law-two-moments.md` (Law H; Helm 1956, Friedrich–Voegler 1982, Myers 1973):
  one density, several moments. The α/half-density radius is the core c_fcc; the Coulomb radius is a larger
  rms-equivalent moment of the same density.
- `docs/audits/2026-12-05-surface-width-from-strand-pair.md` (Krappe–Nix–Sierk 1979; FRDM, Möller et al. 1995):
  the FCC core folded with the unit Yukawa kernel of range a = λ̄_π/2 (the owner-ruled strand-pair bond range,
  `StrandPairBondRange.lean`) predicts the Coulomb cell c_eff(3) = 1.2423, 0.83 % from q0², with no anchor. FRDM's
  empirical r0 = 1.16 fm and a_den = 0.70 fm sit beside the corpus 1.172 fm and 0.707 fm (comparison only).
- The production shell well (`nuclear_shell_term.py`) is ALREADY a uniform ball folded with the same Yukawa range
  λ̄_π/2. Only its ball radius (c = 1) differs from that density.
- Local-density kinetic symmetry energy (Myers–Swiatecki droplet model): a_eff = a_kin(ρ_core)·g(A),
  g(A) = (1/A)∫ρ(ρ/ρ_core)^(2/3) d³r. Law H version is the symmetry thread's (prereg in `../ladder_scale_law_h/`).

## The one density (no free parameter)
D_A = uniform FCC core of radius R0 = c_fcc·λ̄_π·A^(1/3) folded with the unit Yukawa kernel of range a = λ̄_π/2.
Each term reads one moment or functional of D_A, and the per-term difference is this structure, not a separate c:
- Coulomb: the exact self-energy of D_A (closed form `selfenergy_ball_yukawa`, surface-width probe), times Z(Z−1)αħc,
  α derived from q0 as in production. One shape at every A (the derived light-A shapes are not used in this variant).
- Shell term: well profile = D_A/ρ_core (core radius c_fcc instead of 1); depth E_F(ρ_core) + B_pre/A; ħω at c_fcc.
- Ladder: a_eff(A) = 11.6732·g_Y(A), g_Y from D_A by the local-density integral above.

## Variants scored (all computed from the same rows; B_strong = B_pred − B_shell + E_C read from the production witness)
- V0 production (q0² / 1 / c_fcc). Recomputed; must reproduce the witness B_pred to 1e-5 MeV (sanity S1).
- V1 one c = c_fcc for all three (ball Coulomb with production shapes, shell at c_fcc, ladder 11.67).
- V2 one c = 1 for all three (ladder 8.02).
- V3 one c = q0² for all three (ladder 11.67·c_fcc²/q0⁴).
- V4 the one density D_A (above).
Sanity S2 (units): in V1–V3 the Coulomb energy scales exactly as 1/c and a_kin as 1/c² (checked to 1e-40).

Scored rows (comparison side only, AME2020/NUBASE2020): (R1) production binding |B−B_AME|/B_AME, 2542 nuclides,
mean and median, by band; (R2) Pauli-ladder Conditional binding row, same set; (R3) composite Q_β⁻, 1009
transitions, production and ladder rows, median; (R4) Coulomb displacement on every measured T = 1/2 mirror pair
(A odd, Z_hi = Z_lo + 1, N_lo = Z_hi), median |ΔE_C/split − 1|.

## Predictions
- P1: V1 worsens R1 mean by more than 2 points against V0 (Coulomb rises by q0²/c_fcc = 1.486 on an already
  under-bound heavy table).
- P2: V4 R4 median is below V0's and below 6 %.
- P3: V4 R1 mean is within 2 points of V0 (the one density moves heavy Coulomb by under ~15 %, not 49 %).
- P4: V4 R3 ladder-row median is below V0's ladder-row median (a_eff falls from 11.67 toward the 8.0 optimum).
- P5: 0.6 < g_Y(A) < 1 on every row, increasing with A.
- P6: the shell term changes by less than 5 MeV r.m.s. between c = 1 and c = c_fcc (it is a fluctuation term).
Each failure is reported. Nothing is wired; the owner decides any move on a card.

## Addendum (2026-12-07, committed alone before V5 is computed; V0–V4 were already running, none had finished)
Added on the Coulomb thread's result (PR 12624: site sum at d = (3/2)λ̄_π, 1.8 % median on 35 mirror pairs).
- V5 one density, site-sum reading: as V4, but Coulomb = Z(Z−1)·S(A)/(A(A−1)), S(A) the Yukawa-smeared
  (a = λ̄_π/2) pair sum over the first A sites of the site-centred FCC ball at NN spacing (3/2)λ̄_π (the same core
  density as c_fcc). Imported from `../coulomb_lattice_strand_sum/lattice_strand_sum_probe.py` (not copied).
  Same core, same Yukawa; the only difference from V4 is that the charge sits on sites (no self-term).
- P7: V5 mirror median is below V4's, and V5 binding R1 mean is within 3 points of V0.
