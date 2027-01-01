# Preregistration 3: orbital matching for the pn cup (written before any run)

Date 2026-12-29. Owner card (19:15Z): "Yes, preregister and test it". Follows
[PREREGISTRATION_PN.md](PREREGISTRATION_PN.md): the isospin cup (D1, `w = 1/2`) predicts
`r/Δ = 0.992`; measured medians are 0.38, 0.33, 0.25, 0.22 of that (A<40, 40-100, 100-150, ≥150).

**Declared before testing: an after-the-fact observation.** Those four ratios times `A^{1/3}` at
typical band A (30, 70, 125, 200) are 1.18, 1.36, 1.25, 1.29. I saw this before writing this file. It is
NOT a test and no reading below uses `A^{1/3}` or the number 1.27.

## Rule

The odd p and odd n strands close in the isospin-singlet cup only when their orbital labels match.
Labels are the spatial orbitals of the harmonic-oscillator major shell (closures 2, 8, 20, 40, 70, 112,
168, 240; shell `N` holds `Ω_N = (N+1)(N+2)/2` spatial orbitals). The odd nucleon's shell is the one
containing its Z-th (or N-th) nucleon. The weight becomes `w = ½ f`, and per nucleus
`r/Δ = 2w − (1 − w)c₁` (Lean `oddodd_residual_weighted`).

- **O1** (same major shell): `f = 1` if the odd p and the odd n are in the same major shell, else 0.
- **O3** (same orbital label, Markov-uniform over the shell): `f = 1/Ω_N` if same shell, else 0.

## Test T7

For each reading, compare the band median of predicted `r/Δ` with the measured band median.
Pass if `|pred − meas| ≤ 0.1` in all four bands. **Predict: O1 FAIL** (heavy nuclei mostly have p and n
in different oscillator shells, so it predicts near 0 where 0.22 is measured, and 0.99 where light N≈Z
nuclei measure 0.38). **Predict: O3 FAIL** (falls far too fast: `1/Ω` is 1/6 at N = 2, 1/21 at N = 5).
Also reported, not tested: the share of nuclei with p and n in the same shell, per band.

Nothing is selected or wired. 0 fitted parameters. Scope (a).
