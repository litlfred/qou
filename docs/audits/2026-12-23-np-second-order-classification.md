# What fixes the second order of the neutron–proton mass difference (2026-12-23)

Follow-up to `2026-12-23-np-trace-reading-bound.md`, issue #18375. Nothing is wired, no scored row moves, no block changes.
Lean: `QOU/Nuclear/NPSecondOrderClassification.lean`, no `sorry`, no new axioms. No numerical probe was run.

Setting: a commutative ring with invertible `q`, the bar involution `q ↦ q⁻¹`, and evaluation at `q = 1` with values in `ℤ`. `ℤ[q, q⁻¹]` is proved to be a model (`laurent`). Write `u = q − 1`.

| Input left open by the trace bound | Result | Lean |
|---|---|---|
| Tower step | **Forced at this order**, if the step generates the ideal `(u²)`: it is `±u²` modulo `u³`; the sign is discussed below | `step_forced`, `step_sign` |
| First level weight | **Forced to 1** (up to the `h⁴` trace term) by premise H applied at each level: a mass readout does not change when the trace is rescaled. Without that premise every weight occurs | `readout_forced`, `rescaled_trace` |
| Count | **`[2]²` if a strand counts as its closed loop.** For any other bar-even strand count with value 2 at `q = 1`, the prefactor moves by an integer multiple of `2u²` | `count_second_order` |
| Added term | **Not fixed.** A bar-even added term that vanishes at `q = 1` has no first order, and its second order is an integer | `even_second_order` |

Together (`classification`, `coefficient_unique`, `every_coefficient_occurs`): the cell is `2 + 4u + (5 + 2m)u²` modulo `u³` for exactly one integer `m`, and every integer `m` occurs. The scored cell is `m = 0`. The value at `q = 1` and the first order cannot be moved by any of these inputs.

## What this says

- The conditions listed do not decide `m`: the models `m([2] − 2)` satisfy all of them. So the missing term is independent of these conditions, and a derivation needs a new principle that produces a bar-even term.
- This is independence from the listed conditions, not from the whole paper. A further result of the paper could still fix `m`.
- The measured value does not select `m`. It is one number, and the third and higher orders of an added term are also free. No `m` is chosen here.

## The sign of the step

litlfred (2026-12-23) expects the sign of the step to be tied to one of the two allowed signed choices. The register has two: the choice of root `q` or `q⁻¹` (N32, the time bit `χ`) and the charge sign convention (N37, the bit `C`); see `2026-12-04-one-ordering-sign-bits.md` and `SignBitsAreConventions.lean`.

- **It is tied to the choice of root.** The step is a product of two factors `ħ = 1 − q⁻¹`. If both are read at the same root the step is `+u²` modulo `u³`, whichever root it is. If they are read at opposite roots it is `−u²` (`step_sign`). So the sign says whether the two factors use the same root.
- N32 makes one choice of root for the whole register. If the two factors of the step fall under it, the sign is `+`, as in the scored cell. Independently, a step that is a square has sign `+` (`square_step`).
- **It is not tied to N37.** A choice that fixes `q` leaves the step unchanged modulo `u³` (`fixed_root_second_order`).
- **The sign does not limit `m`.** With unit first weight and an added term `m u²`, the coefficient is `3 + 2s + 2m` for a step of sign `s` (`sign_and_added_term`). Changing the sign is undone by shifting `m` by 2. With `s = +1`, `m` is the coefficient of the added term alone. A global change of root also leaves `m` unchanged (`bar_second_order`), so invariance under it gives no equation for `m`.

What stays a premise: that the step pairs `ħ` with itself and not with its conjugate. `rem:np-split-galois-pairing` already lists this self-pairing as part of the C3 hypothesis.

## Limits

- Premise H is an adopted premise (owner, 2026-12-07), and "a strand counts as its closed loop" follows the quantum-dimension ruling of the same date. Neither is proved here.
- Values at `q = 1` are integers. With fractions allowed in the step or the weights, the step is no longer forced (over `ℤ[1/3]`, `3u²` also generates the ideal) and `m` need not be an integer.
- An added term that is not bar-even can move the first order, so it is outside the classification.

## Literature

The argument uses only the augmentation ideal of a Laurent polynomial ring and its involution, which is standard algebra. The searches for a quantum-group derivation of the split are recorded in the companion note; no source was found.

## Gap #9 structural obstructions & Pathway A contrast (2026-12-24, `QOU.Nuclear.NPSecondOrderObstructions`)

Extending the classification above, five exact algebraic obstructions (proved in pure `[CommRing R]` / `[IsStrictOrderedRing R]` in `QOU/Nuclear/NPSecondOrderObstructions.lean`, 20 theorems, zero `sorry`) block every natural QOU-native bar-even $O((q-1)^2)$ closure of the single-scale R2 $T^3$ cell (`1.276089 MeV` vs CODATA `1.29333251 MeV`, `-1.333%`, `-45,376.5σ`):

| Candidate mechanism (zero fitted parameters, 65-dps) | Algebraic order / `m` | $\Delta m_{np}$ (MeV) | Rel. err | $Q_\beta$ (MeV) | Exact obstruction |
|---|---|---:|---:|---:|---|
| Wired R2 cell (`q²[2]_q (t/3) / (1 - ħ_q²)`) | `m = 0` (`5 u²`) | 1.276089 | −1.333% | 0.765090 | Baseline (`-45,376.5σ`) |
| Borromean cube powers `V^{3k}` (`W_n` or pure `(2,1)`) | `O(h⁴)` for ALL `k` | 1.276089 (`k=1`), 1.268670 (`k=2`) | −1.333%, −1.907% | 0.765090 | `borromean_V3_pow_trWn_fourth_order_flat` (`h⁴ ∣ T_k - 2`) |
| Integer-`m` Laurent shifts `m = 1` / `m = 2` (`T²`, `1 + m([2]_q - 2)`) | `m ∈ ℤ` (`5 + 2m ∈ {7, 9}`) | 1.2886–1.2900 / 1.3036–1.3039 | −0.26% / +0.82% | 0.7789 / 0.7929 | `integer_m_forbidden_open_interval` (`m_eff = 1.395 ∉ ℤ`, avoids `(7, 9)`) |
| Quantum-dimension denominator `3 / [3]_q` | `1 - (4/3) ℓ²` | 1.257765 | −2.750% | 0.746766 | `qdim3_denom_decreases_cell` (`3 < [3]_q = 3 + h²`, wrong sign) |
| `[3]_q / 3` numerator (`I = 3/2` $\Delta$ odd channel) | `1 + (4/3) ℓ²` | 1.294680 | +0.104% | 0.783681 | `delta_odd_carries_qInt3` (excluded by `option4_Lp_T35_no_isospin_leakage`) |
| $U_q(\mathfrak{sl}_2)$ Casimir `j = 1/2` (`C_q(1/2)/C_1(1/2)`) | `≤ u² / 12` | 1.277245 | −1.244% | 0.766246 | `casimir_spin_half_le_one_twelfth` (`14.8×` too small) |
| $U_q(\mathfrak{sl}_2)$ Casimir `j = 1` (`cas_R(1) = [2]_q/2`) | `1 + (1/2) ℓ²` | 1.283042 | −0.796% | 0.772043 | `casimir_spin_one_exact` (`2.5×` too small) |
| Option-4 Gram trace ratio `(q² + q⁻²)/2` | `m = 2` (`1 + 2 ℓ²`) | 1.303976 | +0.823% | 0.792977 | `option4_gram_trace_m2_identity` (overshoots) |
| Full-twist `T_{3,3}` / bar-symmetrized `sym T_{3,3}` | `+2u` / `m = 6` | 1.649436 / 1.364850 | +27.5% / +5.53% | 1.138 / 0.854 | `torus_T33_first_order_shift` / `sym_T33_m6_identity` |

**Physical conclusion.** Together with `QOU.Nuclear.ScoredSplitExcludesCorrections` (no EM Cottingham subtraction inside the R2 cell), this closes the R2 $T^3$ second-order search: no pure `q`-deformation inside the single-scale R2 cell reproduces CODATA `1.29333251 MeV` to sub-`0.1%`. By contrast, the two-sector **Pathway A** decomposition already on `main` (`computations/eightfold_way/cottingham-inelastic-polarizability.witness.json` + `QOU.StandardModel.Branch2Option4TypeBBridge`, linking Type-B $|\chi_{(3,1)}(P_1)| = (q^2-1)^4 = \det G_{I=1/2}(L_+ T_{3,5}) = \theta_W \theta_L h^4$ QCD splitting `2.7207 MeV` minus zero-parameter Reeb-dipole Cottingham EM + inelastic polarizability + Breit–Darwin `-1.4273 MeV`) yields $\Delta m_{np} = 1.293368\;\mathrm{MeV}$ (`+35.4 eV`, `+0.0027%`, `+93σ`) and $Q_\beta = 0.782369\;\mathrm{MeV}$ (`+0.0045%`).

