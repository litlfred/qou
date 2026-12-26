# Preregistration: how big is the α gap that is left, and can the model arbitrate Cs vs Rb? (2026-12-26)

Thread "Close the alpha accuracy gap". Beans `qou-3l2l` (epic), `qou-l4t2`, `qou-amvo`.
Written and committed before the probe below exists or runs.

## Question

The scorecard row for the fine-structure constant is Form C, `−0.024 ppb` (`−0.16σ`) against CODATA 2022, and
the L2 dashboard scores it as a `15.73×` miss of the 100× bar (`0.0015 ppb`). Two questions, fixed now:

- **Q1.** How large is the model's own spread of `1/α` over the two-loop slots on record (Form C; Form B, which
  sets the slot to zero; backups B1 planar Chern–Simons and B2 Zagier `L₃`)? None of these slots is derived
  (bean `qou-amvo`: the premise that picks Form C's slot is still open), so the spread is a lower bound on the
  structural uncertainty of the prediction. Compare it with `σ_pred` as recorded (`7.77e-10`, from `q₀` only)
  and with `σ_exp` of CODATA 2022.
- **Q2.** For each arm, the pull against the four independent determinations recorded in
  `quantum-metrology-and-alpha-recoil-bridge.witness.json` (CODATA 2022, Fan 2023 `a_e`, Morel 2020 Rb,
  Parker 2018 Cs). Does the sign of `Δχ² = z_Cs² − z_Rb²` hold across arms? The wave-9 audit states, on the
  Form C arm alone, that Form C "decisively excludes" Cs-2018 at `4.73σ`.

## Rules

- Inputs are read from committed witnesses only; nothing measured is typed into the probe, nothing is fitted,
  and no arm is selected by its residual.
- Prediction: the arm spread is about `0.45 ppb` (C to B1), roughly `3 σ_exp`, and about 80× `σ_pred`;
  and `Δχ²` changes sign between Form C and the other three arms. If the spread is below `σ_exp`, Q1's
  conclusion ("the model's own slot ambiguity exceeds the measurement error") is withdrawn. If `Δχ²` has
  the same sign on every arm, the wave-9 statement stands as written.
- Output: probe `computations/probes/alpha_arm_spread_vs_recoil/alpha_arm_spread_vs_recoil_probe.py`,
  witness beside it, results appended to this note's sibling
  `2026-12-26-alpha-arm-spread-vs-recoil.md`. Nothing on the scorecard changes in this PR.
