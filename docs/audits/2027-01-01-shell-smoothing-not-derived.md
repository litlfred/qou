# The smoothing in the main table's shell term: what fixes it, and a fault in its subtraction (2027-01-01)

Owner card 2027-01-01, "Keep Conditional, say so": the rows stay, and this note tries to derive the order (4) and the
width (6/5 ħω) of `computations/nuclear_shell_term.py` (`conj:folded-yukawa-shell-term`). Ruling of 2026-12-15: no standard
fix enters a derivation unless QOU drives it. Scripts and outputs: `computations/probes/shell_smoothing_box/`. Lean:
`QOU/Nuclear/SmoothingWidth.lean` (no `sorry`). Exploratory, not preregistered. Sections 1 to 3 compare nothing with measured masses.

**Repair adopted.** Owner card 2027-01-01 17:50Z, option verbatim *"Fix it and open the PR"*. The empty box now carries the same
spin-orbit shift as the well, and the main mass table and the scored tables that read it were rerun. Section 4 gives the errors before and
after. The repair was chosen because the term must not depend on the box, before any comparison with masses, and **it makes the printed errors slightly worse**.
Order and width are unchanged and stay selected.

## Result

1. **QOU does not fix the order or the width.** Nothing found in the model selects either number.
2. **For the production well no replacement without free parameters was found.** The one tried, the expansion in ħ, fails.
3. **The shell term had a third hidden number: the size of the computation box.** Its value did not converge as
   the box grew. This was a fault in the subtraction, not a choice of smoothing, and it is repaired.

## 1. Order and width

- If the smooth level density is a polynomial of degree at most 5, the order 4 average returns it for every width
  (`smooth_of_natDegree_lt` with d = 6), so the width cannot be read off. In degree 6 each width gives a different answer
  (`width_eq_of_smooth_X_pow_eq`), and no width is preferred.
- On 59 nuclei with every nucleon bound (subtraction repaired as in section 3), against order 4 and width 1.2:

| Order, width (ħω) | Median change (MeV) | Largest change (MeV) |
|---|---|---|
| 4, 1.0 | 0.79 | 1.54 |
| 4, 1.5 | 1.90 | 2.91 |
| 6, 1.2 | 0.98 | 1.67 |
| 6, 1.5 | 0.10 | 0.25 |
| 8, 1.5 | 0.82 | 1.16 |

  The spread over the six settings has median 2.9 MeV. The median size of the shell term itself is 5.5 MeV.

## 2. Smoothing with no free parameter

- **Oscillator levels: possible, already done.** Stage X of `computations/probes/alpha_step_slope/` gives the smooth part as an exact polynomial,
  with no order or width. It uses that the degeneracies are polynomials in the shell number. The production well has no such formula, so using it means changing the
  level scheme, whose l² and spin-orbit strengths are themselves conditional.
- **Production well, expansion in ħ: fails.** This is the standard alternative
  ([Vertse et al.](https://arxiv.org/abs/nucl-th/9802014) discuss finite wells). The surface is thin (k_F a = 0.76) and the second
  derivative of the profile jumps at r = R, so the expansion in even powers stops after ħ⁴. Test without spin-orbit, A = 40, on
  Tr e^(−βH) minus the free trace, against the exact levels:

| β (1/MeV) | Exact minus (ħ⁰ + ħ²) | Exact minus (ħ⁰ + ħ² + ħ⁴) |
|---|---|---|
| 0.03 | 0.048 | −0.038 |
| 0.06 | 0.375 | −0.374 |
| 0.1 | 2.22 | −2.64 |
| 0.2 | 64.8 | −72.5 |

  The ħ⁴ term is about twice what is missing, and from β = 0.06 up (shell spacings correspond to β near 0.1 to 0.2) adding it makes the result worse.
  In ²⁰⁸Pb it moves the shell term by about 20 MeV. The bracket was checked on the oscillator, where it is exact order by order.
- **Not tried:** an expansion in 1/R at fixed surface thickness, which suits a fixed bond range better. It needs the
  exact surface and curvature terms of this well, with its own question of where to stop.

## 3. The fault

(This section describes the code before the repair; "production" means that code.) The term subtracts the levels of an empty box, so that unbound states cancel. The well's levels carry the spin-orbit shift
C ħω l·s at every radius; the empty box's levels do not. The shifts of a channel sum to zero but their squares sum to l(l+1)(2l+1)/2
(`shift_sum_eq_zero`, `four_mul_shift_sq_sum`), so the unbound states do not cancel, and there are more of them in a larger box.

Production code with only the box margin (now 8 λ̄_π) changed, shell term in MeV:

| Margin | ¹⁶O | ⁴⁰Ca | ¹³²Sn | ²⁰⁸Pb |
|---|---|---|---|---|
| 6 | 4.62 | 6.25 | 6.25 | 9.67 |
| **8 (production)** | **11.06** | **10.22** | **6.84** | **10.25** |
| 10 | 33.69 | 19.51 | 8.03 | 11.11 |
| 12 | 79.63 | 42.21 | 11.29 | 13.11 |

Giving the empty box the same shift removes this (1/12 fm grid):

| Margin | ¹⁶O | ⁴⁰Ca | ¹³²Sn | ²⁰⁸Pb |
|---|---|---|---|---|
| 8 | 1.57 | 4.00 | 5.77 | 9.38 |
| 12 | 1.57 | 4.00 | 5.78 | 9.38 |
| 16 | 1.57 | 4.00 | 5.78 | 9.38 |

Without spin-orbit the production value is already stable, which confirms the cause.

A sample of 107 table nuclei (every twelfth mass number, then every twelfth nucleus):

| | Nuclei | Margin 8 to 12, production | Margin 8 to 12, repaired | Repaired minus production |
|---|---|---|---|---|
| Every nucleon bound in the well | 59 | median 5.8, max 37 | median 0.01, max 0.20 | median size 1.5, max 4.7 |
| Last proton or neutron unbound in the well | 48 | median 3.3, max 62 | median 1.5, max 26 | median size 2.6, max 55 |

So the repair works where the well binds every nucleon. Where it does not, the last nucleons sit in box states and the term has no
meaning with either subtraction; those nuclei need a rule.

**Limit of the repair.** With a coupling that does not fall off outside the well, the lowest threshold of channel l goes to −∞ with l
(`exists_threshold_lt`), so the operator on all of space has no lowest level. The repair is stable for the boxes and the cut at l = 16
tested here. A coupling confined to the surface would remove the problem, but that is a different premise.

**The repaired code on the table's own nuclei.** `repaired_convergence.py` takes every twentieth nucleus of the table with A of 16 or more and
enlarges the margin from 8 to 12 (values in MeV). Test: `tests/test_shell_term_box_independence.py`.

| | Nuclei in sample | Median change | Largest change |
|---|---|---|---|
| Every nucleon bound in the well | 437 | 0.01 | 0.39 |
| Last proton or neutron unbound in the well | 308 | 1.4 | 33 |

In the whole table 6,268 of 14,894 nuclei with A of 16 or more have an unbound last nucleon in the well. Among the measured ones it is 172 of 2,484.
Their shell term has no meaning; they are still printed, and no rule for them is chosen here.

## 4. Errors before and after the repair

Against AME2020, same 2,542 nuclei as the scorecard. Nuclei with A below 16 have no shell term and do not change.

| | Before | After |
|---|---|---|
| Binding energy, median error | 16.32 % | 16.71 % |
| Binding energy, mean error | 15.92 % | 16.35 % |
| Rest mass, median error | 0.1418 % | 0.1447 % |
| Rest mass, mean error | 0.1366 % | 0.1403 % |
| Beta decays predicted to release energy, of 1,009 measured | 254 | 205 |
| Beta decay energy, median error | 189.6 % | 194.5 % |

| Binding energy error by mass number | Median, before | Median, after | Root mean square, before (MeV) | After (MeV) |
|---|---|---|---|---|
| 16 to 39 | 12.09 % | 14.73 % | 27.4 | 32.4 |
| 40 to 79 | 14.78 % | 15.59 % | 73.5 | 77.0 |
| 80 to 149 | 15.60 % | 15.90 % | 150.2 | 152.3 |
| 150 to 209 | 17.30 % | 17.42 % | 243.1 | 244.5 |
| 210 and up | 17.38 % | 17.42 % | 316.3 | 317.1 |

The binding energy moves by a median of 1.5 MeV and at most 9.7 MeV. The old term was too large and positive in light nuclei, where the rest of the
formula binds too little, so the fault hid part of that shortfall (¹⁶O: −8.6 % before, −16.1 % after). The second table counts all AME2020 entries
with a listed binding energy, estimated ones included.

Two statements elsewhere changed with it:

- Six benchmark beta decays: the median error against ground-to-ground energies goes from 16.2 % to 24.7 %, still below the one-dimensional 88.2 %. Against the
  energies of the dominant branch it goes from 34.9 % to 89.4 %, now **worse** than the one-dimensional 72.6 %. The built-in check covers the first
  statement only, and the witness records that the second no longer holds.
- The mirror-symmetry check on ⁴⁰Ar and ⁴⁰Ti required the unsymmetric rule to fail by more than 30 MeV, a number read off the old output (31.0). It is now 29.4. The check
  asks for more than 1 MeV.

The production arm of the scorecard does not use this shell term and does not change. `tf-cg-half-twist-k2-ladder-unification` fails four of its own checks with
the old table too; it was stale before this repair and is left as it is.

### Rows that read the shell term through other scripts or saved tables

These were missed in the first pass. They load the shell term by file path, or read a saved table that holds its old values.

| Scored row, mean error of the binding | Before | After |
|---|---|---|
| One density | 15.92 % | 16.45 % |
| One density with octahedra | 7.90 % | 8.28 % |
| One density with octahedra, TF edges | 4.77 % | 5.11 % |
| The same with the Pauli ladder | 7.21 % | 7.78 % |
| Ladder plus edge share | 2.98 % | 3.27 % |
| One-cell edge share | 2.91 % | 3.22 % |
| Turnback bulk share | 2.89 % | 3.20 % |
| Unknown-mechanism bulk share | 2.91 % | 3.22 % |
| Projector share | 34.00 % | 34.40 % |
| Two-ended projector share | 6.68 % | 7.09 % |
| Quartet cell, law H / law L2 | 2.58 / 2.09 % | 2.66 / 2.04 % |
| Closed-loop quartet cell, law H / law L2 | 2.92 / 2.01 % | 3.05 / 2.02 % |

- The two octahedral rows were also out of date before the repair: part of their change comes from earlier changes of the mass table.
- The edge-share and quartet rows read `binding_error_budget/rows_cache.json`, a saved table from an older production base. Only its shell values were recomputed
  (`refresh_shell.py`), at the same pre-shell binding. Its strong and Coulomb parts are still the older ones, as before.

## 5. Literature

- V. M. Strutinsky, Nucl. Phys. A 95 (1967) 420 and A 122 (1968) 1: the smoothing. Order and width are set there by a plateau, that is, by looking at the result.
- T. Vertse et al., Phys. Rev. C 57 (1998) 3089, [nucl-th/9802014](https://arxiv.org/abs/nucl-th/9802014): for finite wells the plateau condition seldom holds;
  compares with the expansion in ħ and finds deviations near threshold. This agrees with sections 1 and 2.
- T. Vertse, A. T. Kruppa, W. Nazarewicz, Phys. Rev. C 61 (2000) 064317, [nucl-th/0001023](https://arxiv.org/abs/nucl-th/0001023): subtracting the levels of the free problem.
- P. Salamon, A. T. Kruppa, T. Vertse, Phys. Rev. C 81 (2010) 064322, [1002.4333](https://arxiv.org/abs/1002.4333): a smoothing function of finite range; it still has a width.

No paper found applies the spin-orbit shift at every radius, so none discusses this fault.

## What this means for the rows

Before the repair the shell term depended on **three** numbers QOU does not supply: order, width and box margin. Now it depends on two, and the rows stay Conditional on them.
Research probes that are not scored were not rerun, among them `computations/probes/shell_coulomb_attribution/`, which has its own copy of the subtraction and likely the same fault.
The scripts `sensitivity.py`, `table_sample.py`, `box_convergence.py` and `production_box_margin.py` were written against the code before the repair, and their stored outputs are from it;
run now, their "production" columns give repaired values.
