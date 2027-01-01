# Preregistration 4: the spin channel of the pn cup (written before any run)

Date 2026-12-29. Backup option of the card answered at 19:15Z, tried under the owner's standing rule
(2026-12-06) that the other options of a card are tried after the chosen one. Measured `r/Δ` medians
(already seen): 0.377, 0.327, 0.246, 0.218 for A<40, 40-100, 100-150, ≥150.

## Readings

The open p and n strands also carry spin ½. With the Markov (quantum-dimension) share on two spin-½
strands, the spin singlet has share `1/[2]²` and the triplet `[3]/[2]²` (`1 + [3] = [2]²`, Lean
`one_add_three_eq_two_sq`). At the proton `q₀`, `[2]² = 4.04369`.

- **S1** (T = 0 pair is a spin triplet, as in the deuteron): `w = ½ · [3]/[2]²`, so
  `r/Δ = 2w − (1−w)c₁ = 0.7425`, independent of A.
- **S2** (the pair closes by a cup in both isospin and spin): `w = ½ · 1/[2]²`, so `r/Δ = 0.2330`,
  independent of A. Caveat: in a nucleus a spin-singlet isospin-singlet pair needs odd orbital motion;
  the strand picture has no orbital label, so S2 is a statement about strands only.

These numbers were computed before the run and are the predictions; neither depends on the data.

## Tests

- **T8**: pass for a reading if `|median − prediction| ≤ 0.1` in all four bands. **Predict S1 FAIL**
  (too large everywhere). **Predict S2 FAIL** in the A<40 band (0.377 vs 0.233) and within 0.1 in the
  other three. Neither reading falls with A, so neither can explain the fall.
- **T9** (β Q, arm S2): odd-odd term `pu − (1 − w) pu (2 + c₁)` with `w = 1/(2[2]²)`, no Nordheim shift,
  bulk nuclei only, same scoring as T3. Pass if the 1009 median ≤ C1's 11.750 % and oo→ee ≤ C1's
  11.165 %. **Predict FAIL** (moving from C1 towards D1 made both classes worse).

Nothing selected or wired. 0 fitted parameters. Scope (a).
