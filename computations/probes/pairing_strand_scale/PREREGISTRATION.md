# Preregistration: pairing scale from the strand network (bean qou-r6r0, issue 12121)

Written and committed before any comparison with AME2020 is run. Nothing is wired.

## Question
Where does odd-even staggering come from in the strand network, and what scale does the corpus give
without fitting to staggering data?

## Literature (first; comparison only)
Racah 1943 (seniority; single-j pairing, gap = G*Omega/2); Bohr-Mottelson-Pines 1958 (pairing gap);
Satula-Dobaczewski-Nazarewicz PRL 81 (1998) 3599 (three-point filter). Textbook values (not verified
from text here): Delta ~ 12/sqrt(A) MeV, G ~ 20-30/A MeV. Earlier corpus results used: PR 11262/11846
(model has no odd-even term; the signature is blind to pairing), PR 12097 (pair scale g), PR 12113
(colour-singlet Ocneanu weight is 0 at z_D, A=1..4), PR 12115 (contact-budget row).

## Mechanism (reading, stated before scoring)
Two like nucleons in one spatial orbit are spatially symmetric, so isospin T=1 forces the spin
singlet, the two-row shape (1,1) of H_2(q). The pair closes one extra contact; an odd nucleon has no
partner, so the odd-even difference is the energy of one closure contact, diluted by the number of
orbits sharing it. The colour-singlet channel cannot carry it (weight 0 at z_D), the spin singlet can.

## Exact structural test (Q1, exact rational function in q)
At z_D = q^3/(q^2+1): y_(1,1) = q^2/(q^2+1)^2 and y_(2) = 1 - y_(1,1) (H_2 Markov weights).
Prediction: both positive for q>0; y_(1,1)(q0) = 0.2468 (within 1e-3).
Also tanh(2 ln q) = (q^2-q^-2)/(q^2+q^-2), the full-twist channel splitting; prediction 0.2057.

## Scale trials (exactly 5, no others scored)
eps_L = b_pair * w_like_ratio (production like-pair edge energy, 1.7955 MeV); s_c = 1/4 (saturated
bulk, 12 contacts, PR 12115 R-a); eps = s_c * eps_L. Omega_F = (k+1)(k+2)/2 for the oscillator shell k
(capacity (k+1)(k+2) per species) holding the (A/2)-th nucleon (corpus shells, ClosedShellOscillatorIdentity).
 T1: eps * Omega_F / (2A)            (contact diluted by volume, seniority G = eps/A)
 T2: y_(1,1) * eps * Omega_F / (2A)   (singlet-channel weight)
 T3: tanh(2 ln q) * eps * Omega_F / (2A) (full-twist splitting)
 T4: eps                              (one lost contact, no dilution)
 T5: y_(1,1) * eps
Linear in eps: factor 2 (W6 share 1/2) and 1.29 (qou-h1e0 deficit) are reported as multipliers, not trials.

## Target (comparison boundary only)
Delta3 at odd centres of AME2020 isotope (odd N) and isotone (odd Z) chains, median per band
A = 17-56, 57-150, 151-400; Delta3 = 1/2 [B(x-1) - 2B(x) + B(x+1)] with B binding.
## Predictions
* P1: T1-T3 are short by a factor >= 5 in every band; slope d ln Delta/d ln A = -1/3 (Omega_F/A).
* P2: T4, T5 have slope 0; T4 within factor 2 only at A > 150.
* P3: none of the 5 passes (pass = ratio to target in [0.5, 2] in all three bands AND slope in [-0.40,-0.15]).
* Verdict labels: failure is scope-(a) (these constructions, alone); no structural exclusion is claimed.
