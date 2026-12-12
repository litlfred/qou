# Preregistration: dn2m stage 6''''' (qou-dn2m), finite-size proton Coulomb potential

Written and committed BEFORE the probe `dn2m_stage6fifth_finite_size_coulomb_probe.py` first runs.
Coordinator go: option 1 of the stage 6'''' report (diagnostic only; the Coulomb radius ruling c = q0^2 is NOT changed; nothing wired; production stays arm_4).

## Question
Stage 6'''' showed that the Coulomb potential SHAPE inside the nucleus (uniform ball, sharp edge) accounts for the proton l^2 excess D_F (P0 vs P1 shape part 0.0095-0.0152), while the radius mismatch (R_C 8.6-10.8 fm vs well 5.8-7.3 fm) does not. Does a finite-size (diffuse) proton charge distribution, built only from corpus lengths, bring the proton D_F into the chamber 0.020137-0.025560 for all four test nuclides?

## Literature first
Finite-size/diffuse charge Coulomb in a Woods-Saxon-type shell model is standard (e.g. Dudek et al. Woods-Saxon code; Bohr-Mottelson vol. I sec. 2-3 on the Coulomb potential of a diffuse proton density; Cherry/Satchler for the folded form). Not re-derived here; the check is whether the corpus's own fold shape (the one already used for the strong well) is enough. No empirical radius, diffuseness or screening length enters.

## Variants (the only ones; all lengths from the corpus)
Charge density is rho(r) proportional to the corpus fold shape `nst.fold_shape(r, R, nst.RANGE)` (the same folded step that defines the strong well, range from the corpus), normalised to total charge (Z-1) alpha hbar c as in P0; the potential is the exact Poisson solution of the spherically symmetric density; exterior is exactly zq/r.
- F0: fold radius R = R_C = q0^2 lambda_bar A^(1/3) (the ruled Coulomb radius, kept; only the sharp edge becomes the corpus diffuse edge).
- F2: fold radius R = r0_fcc A^(1/3) (the well radius), same diffuse edge.
Depth re-derived as in stage 6'''': ef_t + bpa + V_C(0), V_C(0) taken from the computed profile.
Reference variants P0 (uniform ball), P1 (no Coulomb) are taken from stage 6'''' unchanged (same probe code; not re-run).

## Excluded, with reason (recorded now, not tried)
Yukawa/exponential screening: the corpus has no screening length for the proton Coulomb field, and an exponentially screened tail has no Coulomb asymptote, so the Coulomb-function matching of the phase-shift code does not apply. Any choice of length would be a free parameter.

## Method (fixed)
Same as stage 6'''': D_F = l^2 strength from the Beth-Uhlenbeck/phase-shift decomposition, TEST = (50,70),(70,100),(82,126),(92,146), proton channel, neutron reference N reproduced as a check (must equal stage 6''' to 1e-4, else the run is void).
Convergence/plateau: grid NGRID_PER_FM unchanged; additionally the Poisson profile grid is run at two resolutions (dr = 0.01 fm and 0.005 fm) and V_C(0) and D_F must agree to 1e-4 relative (otherwise the variant is reported unconverged, not scored). Checkpoint after each nuclide/variant; heavy jobs under `flock /tmp/heavy.lock`.

## Decision rule (fixed in advance)
- PASS (positive diagnostic): all four nuclides defined and inside the chamber 0.020137-0.025560.
- PARTIAL: at least three of four inside.
- NEGATIVE (scope (a)): otherwise, or any D_F undefined (virtual level).
A PASS does not select a model or change the ruling: `selected = "none"`. It would only be a recommendation to put a diffuse-edge Coulomb choice to the owner on a card.
Nothing here reads an AME value or fits a parameter.
