# Uncapped edge-row knot rule, and candidate sources of (q0-1)/2 (qou-jn4w, issue 12124)

Preregistrations (pushed before running): computations/probes/shell_knot_uncapped/PREREGISTRATION.md, computations/probes/dirac_ls_reduction_factor/PREREGISTRATION.md. Nothing wired; no measured value enters.

## Uncapped edge-row rule R3/R4 (2 trials, both fail, scope a)
Exponents max(g,1), gains up to 6. R3: closure hits 1/8, control 4/8; R4: closure 1/8, control 4/8. Fail (control above 3). 40 to 42 of 64 nuclei give a SnapPy hyperbolic solution; the rest (words of 30 to 36 crossings) return no all-positive solution and are counted as no change, not retried. 18 and 13 distinct volumes. None of the 14 PR 12129 knots, 4_1 or Borromean appears. The knots are not the census knots: they are 18 to 36 crossing words.

## Lattice Dirac reduction factor (3 candidates, none derives the premise)
Premise (q0-1)/2 = 0.0549893. Window 0.05 to 0.08.
- T1 two-site edge, spin-flip over symmetric hop = tanh(lambda/2) = (q-1)/(q+1) = 0.0521231: inside the window, 5.2 % below the premise, not equal.
- T2 tetrahedral cell, 4 sites 6 edges, spinor hop q^(+-1/2): smallest nonzero level gap over mean gap 0.0381 (-31 %), over bandwidth 0.0127; outside the window. The exact spectrum is three doublets near -1 and one at 3.007, so the spin-dependent splitting is of order 0.05 absolute, consistent in size with T1 but not a clean ratio. The definition of the ratio in the preregistration was loose; I report both readings as computed, no third reading tried.
- T3 lattice momentum: [P,x] has cosh(lambda p/2) >= 1, so it can only raise l.s/(hbar Omega) above 2 (scope b).

Reading: the premise is of the same size as the natural edge quantity tanh(lambda/2) = (q-1)/(q+1), differing from (q-1)/2 by the factor 2/(q+1) = 0.948. That is a structural hint, not a derivation; adopting tanh(lambda/2) in place of the premise would be selection by closeness and is not proposed. Literature (Dirac oscillator, relativistic mean-field spin-orbit) not yet read for this audit; to do before any follow-up.

## Literature pass (added after the probes; read first 100 000 characters of each page only)
- Dirac oscillator for nuclear structure (arXiv 2005.03134): the nonrelativistic form is (p^2/2m + m w^2 r^2/2 - w sigma.L) with no approximation; the spin-orbit coefficient is w, one oscillator quantum per sigma.L, fixed by the single substitution p -> p - i m w beta r. No reduction factor and no free parameter. This matches the sympy identity above (l.s = -2 hbar Omega).
- Relativistic mean field (arXiv nucl-th/0502014, Nilsson kappa and mu in RMF): V_LS(r) = (1/2m)[ (d_r Delta)/(2m + e - Delta) - 2 T_r ], with Delta = V - S (vector minus scalar), plus a tensor term T_r. The strength is set by the radial gradient of Delta over (2m - Delta), not by the oscillator quantum. Quoted values: Delta up to about 400 MeV, Sigma about 50 MeV, m about 1000 MeV, M*/m about 0.6. The page text excerpt did not reach the kappa and mu values.
- Pseudospin symmetry (Ginocchio, nucl-th/9710019 and follow-ups): spin and pseudospin limits arise when Delta or Sigma is constant; consistent with the l.s strength being controlled by Delta.

What the literature names as a structure that can hold a reduction factor: the l.s strength and the central well come from different fields. In RMF the spin-orbit is the gradient of V - S (and a tensor term) and the central well is S + V; in the Dirac oscillator one tensor coupling generates both, which is why the ratio is the fixed number -2. A factor of order 0.05 to 0.08 therefore needs the well and the l.s coupling to be separated: a vector-scalar difference gradient or a tensor coupling whose strength is its own parameter (here a candidate (q0-1)/2 would be a ratio of two couplings, not a property of the one oscillator). This names where the factor could sit; it does not derive its value. Whether the corpus has two such separate fields (for example the edge-twist ribbon coupling versus the cell well) is the next question and is not tested here.

## Two-field test (preregistered in computations/probes/two_field_dirac_ls/PREREGISTRATION.md, pushed before running)
Rule: the well is a separate field; the Reeb cross term of the categorical Dirac operator (FramingSpinOrbitDiracScale, weights q^-2, q^-1(1-q^-1), (1-q^-1)^2) shares its length scale. With a = q^-1, b = (1 - q^-1) w, the exact identity gives l.s coefficient -2ab, so kappa = ab/w.
- K1 raw weights: kappa = q^-2 (q - 1) = 0.0892645; outside the window 0.05 to 0.08 (above); 1.623 times the premise.
- K2 kinetic-normalized (as the Lean file normalizes): kappa = q - 1 = 0.1099786; outside the window; exactly 2.0 times the premise (q0 - 1)/2.
Neither equals the premise. K2 reproduces the earlier finding that the Dirac-type strength is about 1.4 times the top of the window (compare k_N = tau(1 + tau) = 0.115 in the edge-energy-unit audit). So the corpus premise C = -(q0 - 1) is exactly half of what the corpus's own two-field Dirac operator gives in kinetic normalization. The factor 2 is the remaining underived piece (a candidate source, the convention sigma.L = 2 l.s, is ruled out: the Lean file uses the true l.s with 2(l.s)_+ - 2(l.s)_- = 2l+1). Scope (a) for deriving the premise; the structure (separate well and Reeb fields) is real in the corpus.

RMF kappa and mu from nucl-th/0502014 are shown only in its Figure 6 (the page text has no numbers), so I could not quote them.
