# Preregistration: contact-dependent bond budget (route A, owner card 2026-12-05 09:41Z)

Written before any AME comparison is run. Beans qou-h1e0, qou-brng, qou-jn4w.

## Question
Production gives each bond of a degree-d nucleon the share min(1, 3/d), so every nucleon with d ≥ 3, surface
or bulk, hands out total share 3 and the pair part has no surface term. Route A: the share depends on the
contacts a nucleon actually has. The CKM (3,3) web fixes only the saturated budget (3 per bulk FCC site,
12 contacts, so 1/4 per contact; 6 ports under W6, so 1/2).

## Readings (fixed now, no others scored)
* **R-a (pure contact count).** Every simplex (edge, face, tetrahedron, hinge) carries the constant share s
  fixed by the saturated bulk budget: s = 3/12 = 1/4 (strand pair, production's bulk value) or s = 6/12 = 1/2
  (W6). A nucleon's total pair share is d·s, so surface nucleons lose binding.
* **R-b (contacts on edges only).** Edges carry the constant s; faces, tetrahedra and hinges keep the
  production geometric-mean caps.

## Tests
* **T1 (scale-free, primary).** Fit the MODEL's own S/A = a_v − a_s A^{-1/3} on A ≥ 16 (no AME in the fit).
  Compare the ratio a_s/a_v with the same fit to AME (B + C)/A, C = corpus Coulomb. The ratio does not
  depend on the pair-weight scale (conj:linear-spectral-measure), so it tests the shape of route A without
  choosing a scale. Production's ratio is the baseline.
* **T2 (scored, comparison only).** Mean and median |ΔB|/B and signed bands (2–16, 17–56, 57–150, 151+) at
  s = 1/4 and s = 1/2 with the production pair weight, B = S − C. No other s is scored.

## Predictions (made before running)
* R-a and R-b raise a_s/a_v toward AME (a surface term appears).
* At s = 1/4 both LOWER S everywhere except fully bulk sites, so light nuclei become badly underbound and the
  mean error rises: route A gives the shape, and the overall scale stays the open datum
  (conj:linear-spectral-measure).
* At s = 1/2 the bulk doubles; heavy may improve while light still loses.

Nothing is wired. Any scale implied by T1/T2 is reported as a diagnostic and not adopted.
