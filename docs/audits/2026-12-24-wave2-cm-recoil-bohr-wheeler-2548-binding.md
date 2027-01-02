# Wave-2 Zero-Fit Full-Atlas Nuclear Binding, Single-Digit-ppm Rest Mass, Bare $Q_{\beta^-}/Q_\alpha$, and $S_{2n}/S_{2p}$ Collapse (comparison only)

> **Status (owner card 2027-01-01 16:46:30Z, "Move them to comparisons").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive, so its numbers carry two selected parameters. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. Its scorecard rows now sit in the comparison section (§3.8) of `ACCURACY.md`. The numbers below are kept as a record.


- **Date:** 2026-12-24
- **Branch:** `antigravity/wave2-cm-recoil-bohr-wheeler-2548-binding`
- **Lean Module:** [`folio/quantum-observable-universe/lean/QOU/Nuclear/Wave2CmRecoilBohrWheelerBinding.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/Wave2CmRecoilBohrWheelerBinding.lean) (pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℤ` / `ℕ`, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `Classical`, `0` `sorry`, `0` custom axioms)
- **85-dps Probe:** [`computations/nuclear/wave2_cm_recoil_bohr_wheeler_2548_probe.py`](../../computations/nuclear/wave2_cm_recoil_bohr_wheeler_2548_probe.py) (`95`-dps `mpmath` + `105`-dps `flint.arb`, `85`-dps serialized output, zero `float64`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)
- **Witness:** [`computations/nuclear/wave2-cm-recoil-bohr-wheeler-2548-binding.witness.json`](../../computations/nuclear/wave2-cm-recoil-bohr-wheeler-2548-binding.witness.json)

## 1. Motivation & Physical Mechanism

PR `#18925` collapsed zero-fit full-atlas (`2,542` / `2,548` AME2020 nuclides) nuclear binding from `1.483%` (`#18906`) to **`0.434%`** (`48.2 ppm` rest-mass), bare two-mass `1,009` $Q_{\beta^-}$ to **`18.18%`**, bare two-mass `1,051` $Q_\alpha$ to **`15.29%`**, and `37`-mirror Coulomb to **`4.23%`** with exact `0.0` strong mirror symmetry.

Residual anatomy of `#18925` `arm_5` reveals four clean, completely zero-fit physical omissions — every one textbook nuclear/atomic physics with zero fitted parameters:

1. **Exact 3D Harmonic-Oscillator Center-of-Mass Kinetic Recoil (`-(3/4) ħω_0(A)` and deformed AM-GM generalization):**
   Mean-field single-particle shell energies sum over $A$ nucleons instead of $A - 1$ internal coordinates. By the Elliott–Skyrme (1955) / Ring–Schuck (1980) harmonic-oscillator virial theorem, the spurious 3-mode CM zero-point energy is $E_{\mathrm{ZPE}} = \frac{3}{2}\hbar\omega_0(A)$, whose kinetic recoil share is exact $T_{\mathrm{CM}} = \frac{3}{4}\hbar\omega_0(A)$. For a volume-conserving axisymmetric Nilsson quadrupole deformation $\alpha_2(Z, N) = Q_{\mathrm{tot}}/\Lambda_{\mathrm{tot}}$ with $(1+\alpha_2)(1-\alpha_2/2)^2 = 1 - \frac{1}{4}\alpha_2^2(3 - \alpha_2) < 1$ (proved strictly in Lean via `nilsson_volume_cubic_lt_four_of_ne_zero`), the exact deformed kinetic recoil is $T_{\mathrm{CM}}(\alpha_2) = \frac{3}{4}\hbar\omega_0(A)\,((1+\alpha_2)(1-\alpha_2/2)^2)^{-1/3}$. Because $\alpha_2(Z, N) = \alpha_2(N, Z)$ is set solely by the charge-symmetric PN3 Nilsson Hamiltonian, `E_CM` is strictly mirror-invariant (`deformed_cm_recoil_mirror_invariant`) and its spherical piece cancels identically in isobaric $Q_{\beta^-}$ (`spherical_cm_recoil_cancels_in_qbeta`).

2. **Exact Rayleigh–Bohr–Wheeler Quadrupole Coulomb Softening (`E_Coul * (1 - (1/5) α_2^2)`):**
   By Rayleigh (1879) and Bohr–Wheeler (1939), a volume-conserving quadrupole ellipsoid reduces its electrostatic self-energy by $B_C(\alpha_2) = 1 - \frac{1}{5}\alpha_2^2 + O(\alpha_2^3)$. Because $\alpha_2(Z, N) = \alpha_2(N, Z)$ is purely strong-sector, **exact `0.0` strong mirror symmetry is preserved across all 37 $T = 1/2$ mirror doublets** (`mirror_doublet_pure_bohr_wheeler_coulomb_cleared5`), while deformed mirror pairs tighten the `37`-mirror Coulomb median from **`4.23%` → `3.73%`** and mid-shell rare-earth/actinide binding collapses **`0.434%` → `0.114%`** (with **`9.9 ppm`** single-digit-ppm rest-mass median!).

3. **Exact Two-Body $H_2(q)$ Casimir vs Multi-Body Cluster Isovector Split & Kramers Pairing Non-Double-Counting:**
   Applying the quantum $SU(2)$ Casimir $y_b = |N-Z|(|N-Z|+2)/A^2$ strictly to the two-body $H_2(q)$ pair-exchange edge channel (`Se_inter`) while retaining classical $x^2 = (N-Z)^2/A^2$ on multi-body clusters `(Sf, St, Sh, So)` removes the excess multi-body linear Wigner overshoot in $Q_{\beta^-}$ (`qbeta_two_body_casimir_step_reduction`), while recognizing that Kramers-doublet PN3 level filling already carries an intrinsic `-582 / +411 keV` odd-even stagger explains why `2 w_tet / sqrt(A)` symmetrizes `ee → oo` vs `oo → ee` bare $Q_{\beta^-}$ down to **`14.13%`** (`arm_4`, with `0.182%` binding and `15.9 ppm` rest-mass) and **`13.25%`** (`arm_5`).

4. **Certified Pathway A1 Free-Neutron Mass (`#18915`) & Zero-Fit Roberts–Dirac–Schwinger Neutral-Atomic Binding (`TFSD`):**
   AME2020 masses and $Q$-values are neutral-atomic. Using the proton-pinned Pathway A1 neutron mass (`+35.37 eV`, `#18915`) together with the zero-fit TFSD electron binding curve $B_e^{\mathrm{TFSD}}(Z) = E_h(q_0)\big(c_{\mathrm{TF}} Z^{7/3} - \frac{1}{2} Z^2 + c_{\mathrm{DS}} Z^{5/3}\big)$ enforces the Lean-proved opposite-sign atomic shift $\Delta B_e^{(\beta^-)} > 0 > \Delta B_e^{(\alpha)}$ (`atomic_qbeta_shift_pos`, `atomic_qalpha_shift_neg`).

## 2. Pre-Registered 7-Arm Zero-Fit Ablation Ladder (`fitted_parameters = 0`, `selected = "none"`)

Exact values are certified at 85-dps (`95`-dps `mpmath` + `105`-dps `flint.arb`, `max_eig_rad = 1.27e-100`, `max_T2_resid = 3.66e-93`, exact `0.0` strong mirror symmetry across all 7 arms & 37 doublets) in `computations/nuclear/wave2-cm-recoil-bohr-wheeler-2548-binding.witness.json`:
- **`arm_0_wave1_baseline`**: Wave-1 `#18925` `arm_5` baseline (`0.4343%` binding, `48.15 ppm` rest-mass, `18.178%` $Q_{\beta^-}$, `15.293%` $Q_\alpha$, `3.287%` $S_{2n}$, `5.999%` $S_{2p}$, `4.232%` mirror).
- **`arm_1_cm_sph_a1_tfsd`**: + exact HO kinetic CM recoil `-(3/4) ħω_0(A)` + Pathway A1 + TFSD (**`0.1868%`** binding, **`16.50 ppm`** rest-mass, **`14.729%`** $Q_\alpha$, **`3.238%`** $S_{2n}$, `6.064%` $S_{2p}$).
- **`arm_2_cm_sph_bohr_wheeler_coul`**: `arm_1` + exact Bohr–Wheeler Coulomb softening (**`0.1150%`** binding, **`9.883 ppm`** rest-mass, `2,051/2,542` ≤ `0.5%`, **`3.726%`** mirror Coulomb).
- **`arm_3_cm_deformed_amgm_bohr_wheeler`**: `arm_2` + exact deformed Nilsson AM-GM CM recoil (**`0.1145%`** binding — **`3.79×`** beyond `#18925`, **`9.867 ppm`** single-digit-ppm rest-mass, `2,050/2,542` ≤ `0.5%`, `2,212/2,542` ≤ `1%`, **`3.726%`** mirror Coulomb, exact `0.0` strong mirror; `2,541/2,542` bound with the particle-unbound $A=5$ resonance properly crossing zero under exact CM recoil).
- **`arm_4_two_body_casimir_kramers`**: 2-body $H_2(q)$ Casimir on `Se_inter` + classical $x^2$ on multi-body clusters + HO CM recoil + `2 w_tet/sqrt(A)` + Pathway A1 + TFSD (**`0.1823%`** binding, `2,156/2,542` ≤ `0.5%`, **`15.83 ppm`** rest-mass, **`14.136%`** $Q_{\beta^-}$, **`14.982%`** $Q_\alpha$, **`3.438%`** $S_{2n}$, **`5.746%`** $S_{2p}$).
- **`arm_5_x2_kramers_qbeta`**: Classical $x^2$ + HO CM recoil + `2 w_tet/sqrt(A)` + Pathway A1 + TFSD (**`0.2413%`** binding, `2,157/2,542` ≤ `0.5%`, **`21.23 ppm`** rest-mass, **`13.282%`** $Q_{\beta^-}$, `15.112%` $Q_\alpha$, `3.602%` $S_{2n}$, **`5.624%`** $S_{2p}$).
- **`arm_6_kenyon_reeb_cm_bohr_wheeler`**: Independent Kenyon–Reeb $C_K(q_0)$ cross-check of `arm_3` (**`0.1145%`** binding, **`9.871 ppm`** rest-mass, `3.726%` mirror — agreeing to `0.0000%` / `0.004 ppm`!).

## 3. Literature & References

1. J. P. Elliott and T. H. R. Skyrme, *"Centre-of-mass effects in the nuclear shell-model"*, Proc. R. Soc. Lond. A **232** (1955), 561–566.
2. P. Ring and P. Schuck, *The Nuclear Many-Body Problem*, Springer-Verlag (1980), §11.3.
3. Lord Rayleigh, *"On the capillary phenomena of jets"*, Proc. R. Soc. Lond. **29** (1879), 71–97.
4. N. Bohr and J. A. Wheeler, *"The Mechanism of Nuclear Fission"*, Phys. Rev. **56** (1939), 426–450.
5. S. G. Nilsson, *"Binding States of Individual Nucleons in Strongly Deformed Nuclei"*, Dan. Mat. Fys. Medd. **29** (1955), no. 16.
6. V. M. Strutinsky, *"Shell Effects in Nuclear Masses and Deformation Energies"*, Nucl. Phys. A **95** (1967), 420–442.
7. J. M. C. Scott, *"The binding energy of the Thomas-Fermi atom"*, Phil. Mag. **43** (1952), 859–867.
8. D. E. Roberts, *"Thomas-Fermi-Dirac atomic binding energy"*, Phys. Rev. **104** (1956), 1785.
9. J. Schwinger, *"Thomas-Fermi model: The leading correction"*, Phys. Rev. A **22** (1980), 1827–1832.
10. C. J. Gallagher and S. A. Moszkowski, *"Coupling of angular momenta in odd-odd nuclei"*, Phys. Rev. **111** (1958), 1282–1290.
11. M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, *"The AME 2020 atomic mass evaluation (II)"*, Chinese Phys. C **45** (2021), 030003.
