# Pauli ladder with the corpus oscillator quantum ħω(A) per FCC layer (preregistration)

Date 2026-12-18. Owner tap 17:55Z, "Derive the layer quantum". Committed before any number below is computed.
Nothing is wired. Follows RESULTS-modular-shell-ladder.md (step 2 ln q₀·Λ = 0.95 MeV, about 10× too small).

## Rule (every piece from the corpus; nothing fitted, nothing scanned)
- Levels, labels, filling, balanced reference: exactly as PREREGISTRATION-modular-shell-ladder.md (FCC taxicab layers
  about the tetrahedral hole; four cosets = four spin–isospin labels; Lean `FccLayerOscillatorCount`: per-label
  degeneracy C(N+2,2), closures 4·C(K+2,3), filled quanta 3·C(K+2,4)).
- Step. step(A) = ħω(A) = (5/4)(3/2)^{1/3}·(ħ²/m)/(λ̄_π² A^{1/3}), the corpus value used by production's shell term
  (`nuclear_shell_term.ShellTerm.hbar_omega`), with ħ²/m from the predicted proton mass (as production). This is the
  oscillator quantum of the corpus well radius R = λ̄_π A^{1/3}; it is not chosen here.
- Cost. C(Z, N) = step(A)·[Σ_labels E_lab(Z, N) − Σ_labels E_lab(balanced A)]. Row LQ = QL-L2 − C.
- Overlap, disclosed: production's shell term is Strutinsky-smoothed (shell sum minus smooth part), so the smooth
  kinetic symmetry energy is NOT in it, but the ladder's closed-layer jumps duplicate part of its shell fluctuation.
  Production's like weight already carries 0.72·D²/A (LikeWeightSymmetryContent), so the ladder may double-count in
  the bulk; this is the main risk for prediction 2.

## Predictions (before the run; same three as the modular ladder)
1. Light A ≤ 20 with |N − Z| ≥ 5: signed median of LQ within ±10 % (QL-L2: +20.86 %).
2. A > 150: signed median of LQ within ±3 % (QL-L2: −0.41 %).
3. Mean |error| over all 2542 below QL-L2's 2.01 %.

## Interpretation (fixed now)
- 1–3 hold: the missing symmetry cost is the Pauli ladder on the FCC oscillator layers at the corpus ħω(A).
- 1 holds, 2 or 3 fails: right light-band size; the bulk double-counts with the like weight (overlap above). Next step
  would be to derive which of the two carries the bulk D²/A, not to scale either.
- 1 fails: the ladder at ħω(A) is not the light-band cost either.
