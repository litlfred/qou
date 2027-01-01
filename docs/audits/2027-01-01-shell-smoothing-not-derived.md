# The smoothing in the main table's shell term: what fixes it, and a fault in its subtraction (2027-01-01)

Owner card 2027-01-01, "Keep Conditional, say so": the rows stay, and this note tries to derive the order (4) and the
width (6/5 ħω) of `computations/nuclear_shell_term.py` (`conj:folded-yukawa-shell-term`). Ruling of 2026-12-15: no standard
fix enters a derivation unless QOU drives it. Scripts and outputs: `computations/probes/shell_smoothing_box/`. Lean:
`QOU/Nuclear/SmoothingWidth.lean` (no `sorry`). Exploratory, not preregistered. **Nothing is compared with measured masses
and no production value changes.**

## Result

1. **QOU does not fix the order or the width.** Nothing found in the model selects either number.
2. **For the production well no replacement without free parameters was found.** The one tried, the expansion in ħ, fails.
3. **The production shell term has a third hidden number: the size of the computation box.** Its value does not converge as
   the box grows. This is a fault in the subtraction, not a choice of smoothing.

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

The term subtracts the levels of an empty box, so that unbound states cancel. The well's levels carry the spin-orbit shift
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

## What this means for the rows

The shell term depends on **three** numbers QOU does not supply: order, width and box margin. Repairing the subtraction removes the third.
The probes in `computations/probes/shell_coulomb_attribution/` that use the same subtraction likely have the same fault and were not rerun.
