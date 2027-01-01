# Preregistration 2: the pn cup in isospin (written before any run)

Date 2026-12-29. Owner card (2026-12-29 19:09Z): "Derive the pn attraction first". Follows
[PREREGISTRATION.md](PREREGISTRATION.md); T2 there measured an attractive odd-odd residual
r/Δ = +0.377, +0.327, +0.246, +0.218 (A<40, 40-100, 100-150, ≥150) that rule R does not give.

## Input from PR 21588 (merged)

`IsospinFromColour.lean`: at `q = 1` the nucleon bond is `1 − exchange`, i.e. `[2]` times the projector
onto the isospin singlet of a p and an n strand; at `q` it is the bond `[[q, −1], [−1, q⁻¹]]` on (pn, np),
eigenvalue `[2]` on the q-singlet. So in the isospin picture a p strand and an n strand **can** cup:
the cup–cap of PR 21588 is exactly the isospin-singlet back-scatter. Rule R assumed they cannot.
The sector theorem of the same PR (one factor per sector) puts p and n in one isospin sector.

## Rule R′

Same as rule R, except the two open strands of an odd-odd nucleus close in the isospin-singlet
cup–cap with weight `w` and stay open (cost `U(2c₁ + c₁²)`, rule R) with weight `1 − w`. Then
`r/Δ = 2w − (1 − w) c₁` (Lean `oddodd_residual_weighted`).

The weight is fixed, not chosen, in two readings:

- **D1**: `w` = Markov (quantum-dimension) share of the singlet in the `T_z = 0` sector of a p and an n
  strand. The strand weights `q^{±1}` multiply to 1 on pn and np, so the share is `1/2` at every q.
  Prediction `r/Δ = 2·½ − ½·c₁ = 1 − c₁/2 = 0.99184`, independent of A.
- **D2**: the open pair couples to the even-even core of isospin `T_c = |N − Z|/2`, and the ground state
  has `T = T_c`. The singlet share of that state is `w = (T_c + 1)/(2T_c + 1)` (ordinary Clebsch–Gordan:
  the `t = 1, m = 0` part enters `T = T_c` with weight `T_c/(T_c+1)`). Largest at N = Z.

## Tests

- **T4** (magnitude). Pass for D1 if `|median r/Δ − 0.992| ≤ 0.1` in every band. **Predict FAIL**: measured
  values are 3 to 5 times smaller. If it fails, R′ supplies the sign but not the size; the missing factor is
  then an orbital-matching suppression (the odd p and odd n sit in different orbitals), which this probe
  does not derive and must not fit.
- **T5** (shape in isospin, D2). For A < 60, compare median r/Δ at |N − Z| ≤ 2 with |N − Z| ≥ 4. D2 predicts
  the first larger by a factor ≥ 1.3 (w goes from 1 at T_c = 0 to ≤ 0.6 at T_c ≥ 2). Pass if the measured
  ratio of medians is ≥ 1.3. **Predict PASS** (Wigner-energy literature: Wigner 1937; Satuła et al. 1997,
  odd-odd N = Z nuclei are extra bound). This is a shape check, not a magnitude check.
- **T6** (β Q). Arm D1: odd-odd term `pu − (1 − w)pu(2 + c₁)` with `w = 1/2`, i.e. `−pu·c₁/2`, no Nordheim
  shift, bulk nuclei only, same scoring as T3. Pass if the 1009 median ≤ C1's 11.750 % and the oo→ee class
  median ≤ C1's 11.165 %. **Predict FAIL**: D1 overshoots the residual about as much as C1 undershoots it.

Nothing is selected or wired whatever the outcome. 0 fitted parameters. Scope (a).
