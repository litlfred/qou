<!-- claude-projects-attribution: {"github_login":"litlfred/qou"} -->
# Noble-gas ionization peaks, ordinal test: preregistration (bean qou-zf2c)

Scope (a). Written and committed before any ionization energy is read from the NIST table already fetched for zf2b (`computations/data/nist-ground-levels/neutral-ground-levels.tsv`, fetched for PR 15849; the first ionization energies are in it and not looked at before this file is pushed).

## Rule (no fitted parameter)
Hydrogenic scaling with core screening only: for an element of atomic number Z whose valence electrons sit in principal shell n, IE_pred = Z_eff^2 / (2 n^2) in Hartree with Z_eff = Z minus the number of electrons in shells with principal quantum number below n (complete inner shells screen fully; electrons in the same shell do not screen). Shells are filled in the Madelung order of the zf2b preregistration, so for Z = 1..36 the valence shell n is the period (the 3d electrons of Sc..Zn count as shell 3 for screening of nothing and as valence at n = 3, so Sc..Zn are given n = 4 with the 3d electrons treated as same-shell, the standard period convention). Only the order of the predictions is scored, never their size (the model is known to overshoot).

## Predictions
O1: IE_pred ranks the noble gases as He > Ne > Ar > Kr > Xe > Rn. (Z_eff = 2, 8, 8, 18, 18, 32 gives IE_pred = 2.00, 0.125, 0.0556? the numbers are computed by the probe; the order is the claim.) O1 fails if the computed order is not the observed order. O2: within each period of Z = 1..36 (He, Ne, Ar, Kr closing periods 1 to 4) the noble gas has the largest IE_pred. O3: Spearman correlation of IE_pred with the observed first IE over Z = 1..36 is at least 0.6.
Criteria: O1 and O2 are exact ordinal statements; O3 passes at rho >= 0.6. The observed values are read only after this file is pushed. Failure is reported with the numbers; the threshold 0.6 is fixed now, not tuned.
