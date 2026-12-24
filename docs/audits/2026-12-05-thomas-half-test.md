# The Thomas half does not supply the factor 1/2 (2026-12-05)

Scope (a), nothing wired. Issue 12124, PR 12145. Preregistration (pushed before the run): computations/probes/thomas_half_dirac/PREREGISTRATION.md. Probe and witness in the same directory (exact sympy).

## Literature read first
Dirac-oscillator reviews, read this pass: arXiv:1101.3011 (Dirac-Moshinsky oscillator review; states the nonrelativistic limit has -2 omega L.S, "a strong spin-orbit coupling"; describes the coupling as an anomalous (Pauli) coupling; no Thomas mention, no nuclear spin-orbit strength); arXiv:quant-ph/9903073 (degeneracy from an "unusually large" spin-orbit term, +/- 2 omega; no Thomas, no anomalous moment); arXiv:nucl-th/0310071 (constant spin-orbit term in the second-order equation, sign set by omega; links Sigma=0 to pseudospin; no Thomas, no one-sided coupling; first 100k characters read). None of them mentions Thomas precession or a one-sided coupling. This adds to docs/audits/2026-12-05-forward-only-spin-orbit-literature.md.

## Test
Exact reduction of H = alpha.(p - i m beta f r) + beta m + V(r), V = k r^2/2, to the upper component, coefficient c(r) of sigma.L extracted from two exact l=1 sigma.L eigenstates (+1 and -2, checked exactly). Control f=0, V=0 gives c=0.

| sector | c(r), series in 1/m | reading |
|---|---|---|
| vector only | k/(4 m^2) = V'/(4 m^2 r) | the textbook coefficient, Thomas half already inside (the naive magnetic-moment value is twice this) |
| tensor only | -f(1 - epsilon/(2m) + ...); exactly -2 f m/(epsilon+2m) | -f sigma.L at leading order, no factor 1/2 |
| both | -f + k/(4 m^2) + terms of order 1/m | sum of the two; cross terms are the energy dependence (epsilon - V)/(2m) of the tensor term |

## Outcome (preregistered rules): REFUTED
(i) vector-only c equals V'/(4 m^2 r): yes. (ii) tensor-only c equals -f at leading order, no 1/2, independent of V: yes. (iii) combined c is the sum at leading order, no cross piece rescales the tensor term by 1/2: yes (the cross terms are 1/m energy corrections). So the Thomas half lives in the vector coupling and is already in the exact Dirac result; the tensor (Reeb) coupling that sets kappa carries none. The premise (q0-1)/2 being half of the two-field q-1 is therefore not a Thomas effect. It remains a reading choice and an underived factor.

## Caveats
Scope (a): shows Thomas does not enter the tensor-sector coefficient in this Dirac reduction. It does not show the premise has no other derivation. Harmonic V only; leading orders in 1/m. The corpus premise parameters were not mapped to f and k (that mapping is not given in the corpus).
