# Preregistration 9: corpus BCS pairing on the Nilsson levels with G from PairClosure27 (bean qou-r6r0)

Committed before `bcs_probe.py` exists or runs. Owner card 2026-12-07 01:22Z, option "Do all of these" (BCS first).
Scope (a), diagnostic. Conditional on two classes without instances: `PairClosure27` (G·A = dim_q(27)·ε) and
`RadialSpinOrbitReductionHypothesis` (level order: C = −(q−1), D = −(q−1)/4). Nothing wired, no measured value in any proof.

## Literature (read first)
- Bohr, Mottelson, Pines 1958; Belyaev 1959: BCS for nuclei with a constant pairing matrix element G over a truncated set of
  levels; gap equation 2/G = Σ_k Ω_k/E_k, number equation n = Σ_k Ω_k(1 − (e_k − λ)/E_k), E_k = √((e_k − λ)² + Δ²), Ω_k = j + ½.
- Nilsson and Prior 1961; Ring and Schuck, *The Nuclear Many-Body Problem*, ch. 6: G ≈ 17/A (protons) to 23/A MeV (neutrons) with a
  window of about one oscillator shell around the Fermi level; the result depends on the window, which is why two windows are run.
- Bertsch et al. 2009 (arXiv 0812.0747): the three-point odd-even difference at odd N is close to the BCS gap of the even neighbours;
  the gap follows the level density at the Fermi surface and collapses where it is low (closed shells, j = ½ orbits).
- Addenda 5–8 of the pairing-scale audit: a smoothly mixed shell carries the A-shape better than the step shell or a single j-orbit,
  which is what BCS over a window does.
Corpus G = dim_q(27)·ε/A = 29.43 × 0.449/A ≈ 13.2/A MeV, below the literature range: collapse is a live outcome and is reported.

## Construction (fixed now)
Levels per species: `nilssonCentroidLevel` with the class (C, D) at the pinned q, energies e_k in units of ħω(A) (corpus
oscillator frequency), Ω_k = j + ½. G = dim_q(27)·ε/A with dim_q(27) in closed form at the pinned q and ε = 0.449 MeV.
For each OES point (selection and bins as in `shellsmooth_probe.py`) at odd n (n = N or Z of its species) and mass A, solve BCS for the
even neighbours n − 1 and n + 1 at the same A, and set Δ_BCS = mean of the two gaps; r_i = Δ3_i / Δ_BCS (Δ_BCS = 0 counted as collapse
and left out of r). Window by oscillator shell label around the Fermi shell N_F (the shell of the n-th particle in oscillator order),
levels below the window counted as filled:
- **T1** shells N_F − 1, N_F, N_F + 1.
- **T2** shell N_F only.
The two BCS equations are solved by `mp.findroot` at the central compute precision (a root find: the probe is a diagnostic of a
Conditional reading and needs an owner decision before it can pass the nonexact-compute ratchet; this is said in the PR).

## Predictions (fixed now)
- **P46** T1: spread of the 12 bin medians of r below 25 % (V1 capacity gave 35.4 %).
- **P47** T1: median of all r in [0.67, 1.5] (the corpus G gives the right level within 50 %).
- **P48** T1: collapse fraction below 20 % of points.
- **P49** T2 gives a spread above T1's (a one-shell window is the step capacity again).
No trial added after seeing results; extra looks are labelled post hoc.
