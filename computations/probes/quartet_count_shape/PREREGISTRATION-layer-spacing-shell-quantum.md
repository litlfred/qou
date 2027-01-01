# Layer spacing read as the shell term's oscillator quantum (preregistration)

Date 2026-12-28. Coordinator's next step on bean qou-cojh, after Carl's message of 2026-12-28 20:55Z ("They should
take on all of them"). Committed before the row below is scored. Nothing is wired.

## Reading (no free number)
The layer spacing of `conj:layer-spacing-law` is open. The production shell term already carries one quantum,
ħω(A) = (5/4)(3/2)^{1/3}(ħ²/m)/(λ̄_π² A^{1/3}). Reading S: the spacing of fold layer n is ħω at its closure,
ω_n = ħω(foldClosure n).

Lean (`QOU/Nuclear/LayerSpacingShellQuantum.lean`, compiles): with ω³A = K, (12a)³·2n(n+1) = 3K(n+2)²
(`twelve_asymCoeff_cube`), and the factor (n+2)²/(n(n+1)) falls strictly to 1 (`shell_ratio_strictAnti`,
`shell_ratio_gt_one`). So reading S is neither instance of the family on a closed layer; it tends to the radius law
from above, with c∞³ = 3K/2, that is c∞ = (5/4)(3/2)^{2/3} ħ²/(mλ̄_π²).

Worked out before the run: the Fermi-spacing ladder row (`computations/pauli_ladder_conditional.py`) has 12a = 4ε_F
with ε_F = (9π/8)^{2/3} ħ²/(2m r₀²), r₀ = (3/(4π√2))^{1/3}(3/2)λ̄_π. At equal masses
c∞ / (4ε_F) = 45 / (32 (2π⁴)^{1/3}) = 0.2426. Reading S therefore gives about a quarter of the Fermi-gas coefficient.

## Row S
The Fermi-spacing ladder row with ε_F replaced by ε_S(A) = 3a(A) = (L(A)+2)·ħω(A)/4, where L(A) is the real root of
3A = 2L(L+1)(L+2). Same comparison set, same production B_pred, same AME2020 set as the Fermi row.

## Predictions (before the run)
1. For every A from 16 to 300, ε_S(A)/ε_F lies between 0.2426 and 0.2426·(9/2)^{1/3} (the n = 1 factor).
2. The mean |error| of row S lies strictly between production's and the Fermi ladder row's on the same set
   (the ladder strength is between zero and the Fermi value).
3. Report only: signed mean by band.

## Interpretation
- 1 is arithmetic. If 2 holds the score only tells us row S is a weaker ladder; it does not select it (no choosing by error).
- What matters is structural: two corpus quanta (shell ħω and Fermi ε_F) give different values of the one free
  number ε of `2026-12-23-pauli-ladder-spacing-not-fixed.md`, by an exact factor 45/(32∛(2π⁴)).
