# Preregistration: hydrogen Balmer colour check (bean qou-zf1a)

Committed 2026-12-11 before any comparison value was read into a script. Owner's go: decision card in the project thread
"Plan zero-fit molecular benchmarks", Carl, 2026-12-11 18:57Z ("Yes, preregister and run Balmer"). Milestone qou-zfm0.

## Route (one route, fixed now)

1. Ladder. E_n = -R_H / n^2 from prop:rydberg-scale-balance and prop:rydberg-content-ladder. Status: derived from the two
   inputs that block names (degree -2 vs -1 balance; coefficient tau(L^2 + M^2 + 1)). Not Conditional on alpha.
2. Scale. R_inf h c = (1/2) m_e c^2 alpha^2 with alpha from Form C (conj:alpha-em-two-loop-bloch-schwinger, Conditional), value
   taken from the production witness computations/master-atlas-80dps.witness.json, key observables/rydberg_form_c_eV, at the
   proton pin q0^(p). m_e is CAL-1.
3. Reduced mass. R_H = R_inf / (1 + m_e/m_p) with m_p/m_e the CAL-2 pin value in the same witness (observables/m_p_MeV over
   anchors/m_e_MeV). Nuclear mass, no fine structure, no Lamb shift, no hyperfine.
4. Unit conversion. hc from the exact SI constants (h, c, e exact), lambda_vac = hc / (E_upper - E_lower).

No other route is run. Form B and the Seifert route are not compared. Nothing is chosen by its miss.

## Observables

- O1 (dimensionless, no scale): wavenumber ratios r_k = sigma(H_k)/sigma(H-alpha) for H-beta, H-gamma, H-delta.
  Prediction: (1/4 - 1/n^2)/(5/36) exactly: 27/20, 189/125, 32/25 for n = 4, 5, 6.
- O2 (dimensionless with the Conditional scale): sigma(H_k) / R_inf_QOU vs sigma_obs(H_k) / R_inf_CODATA is NOT used;
  instead O2 = lambda_vac,pred(H_k) / lambda_vac,obs(H_k) - 1 for H-alpha..H-delta.
- O3 (colour, ordinal): the CIE band each predicted vacuum line falls in: red 620-750 nm, cyan 485-500 nm, violet 380-450 nm.

## Comparison target

NIST Atomic Spectra Database, H I, vacuum wavelengths of the Balmer lines n = 3..6 -> 2. Where ASD lists fine-structure
components, the target is the intensity-weighted centroid of the components ASD lists, computed from ASD's own relative
intensities; if ASD gives one unresolved line, that line. Values are cited (NIST SRD 78, Kramida et al.), used only as
comparison targets, never in Lean or proofs. Dataset version and access date recorded in the result file.

## Pass tests (fixed now)

- O1, O2: |relative residual| <= alpha^2 (about 5.3e-5), the size of the fine structure the route leaves out. A residual
  above this means the route is wrong at gross-structure level.
- O3: all four lines in the named bands (H-alpha red, H-beta cyan, H-gamma and H-delta violet).
- Reported in every case: the signed residuals, so the size of the missing fine structure is visible.

## What a pass does not show

It does not test fine structure, Lamb shift or line strengths (bean qou-zf1b), nor the colour of a discharge, which depends
on plasma conditions.
