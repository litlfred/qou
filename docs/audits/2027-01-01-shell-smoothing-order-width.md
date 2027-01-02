# Can QOU supply the order and width of the shell-term smoothing? (2027-01-01)

Follow-up to `docs/audits/2027-01-01-shell-smoothing-not-derived.md`. Owner message 2027-01-01 18:36Z, *"work all of them"*. Order 4 and width
6/5 ħω are the two selected numbers in `conj:folded-yukawa-shell-term`. Three routes were tried and **none removes them, so the rows stay Conditional.** Section 4 adds a
version without either number; it is not used.
Nothing here was compared with measured masses, and no production value changes. Lean: `QOU/Nuclear/SmoothingIndependence.lean`.

## 1. QOU's own averaging operation: cannot do it (proved)

QOU's averages (Haar state, normalised trace, conditional expectation) are nonnegative on squares. The smoothing must leave a quadratic density unchanged,
so its second moment is zero. A normalised linear functional with both properties is evaluation at a point (`eq_eval_zero_of_nonneg`), so it smooths nothing.
The order 4 weight takes negative values, and no such average can produce it.

A positive average is still possible if it is allowed to change quadratic densities. Its second moment is then a width. The only width QOU offers on this
route, ln q₀ of a shell spacing (about 0.10 ħω), is too narrow to smooth shells.

## 2. The model's premises do not decide it (proved)

Given one model of the premises (`ShellTerm`), every other shell energy gives another model with the same range, coupling, depth and placement binding
(`shellTerm_of_shellEnergy`), and some of them have a different binding for every nucleus (`exists_shellTerm_binding_ne`). This covers the premises as
formalised there. They do not mention the smoothing, so the statement is simple; it does not exclude a future QOU premise that does.

## 3. No smoothing at all: well defined, but it drops too much

Take the production well with its depth, bond range and spin-orbit law fixed and let the radius R grow. The smooth part of the level sum is
v R³ + s R² + c R + d plus terms that vanish for large R. Keep the four that do not vanish and evaluate them at the real radius. No order or width enters.
v and s were computed without using levels; c and d were fitted for R from 30 to 100 fm. Script: `computations/probes/shell_smoothing_box/large_nucleus_expansion.py`.

| Nucleus | Expansion, range over four fit windows (MeV) | Present term, order 4 and width 6/5 ħω (MeV) |
|---|---|---|
| ²⁰⁸Pb | 10.6 to 11.1 | 9.4 |
| ¹⁹²Pb | −2.5 to −1.7 | −3.8 |
| ¹³²Sn | 7.6 to 8.2 | 5.8 |
| ¹²⁰Sn | 2.2 to 2.9 | −0.2 |
| ⁹⁰Zr | 5.7 to 6.4 | 1.6 |
| ⁶²Ni | −1.3 to −0.5 | −7.8 |
| ⁴⁸Ca | 6.8 to 7.6 | −1.0 |
| ⁴⁰Ca | 14.2 to 15.0 | 4.0 |
| ²⁸Si | 2.7 to 3.5 | −9.9 |

- In lead the two differ by about 1.5 MeV. For mass number 90 and below the difference is 4 to 13 MeV, as large as the term itself.
- The likely reason is the dropped terms, which grow as R shrinks. The fits do not fix the next one: its coefficient changes sign with energy.
- So the route replaces two selected numbers by one: where to stop. Stopping at the last power that does not vanish is natural, but QOU does not require it.
- It has no value when the smooth energy of the last nucleon is not below zero.

Using it would change the main table, mostly in light nuclei. That is the owner's decision and is not proposed here.

## 4. Three powers only: no number is chosen, but a constant of about 14 MeV stays in

Section 3 left one question: where to stop. There is an answer that is not a choice. Keep the powers that the level sum itself determines as limits.

- **Uniqueness (proved).** If E − (v R³ + s R² + c R) is below every ε R for large R, then v, s and c are determined by E (`smoothPart_unique`).
- **The list stops there (proved, under a hypothesis).** If the remainder is unbounded, no constant can be added with a remainder that becomes small
  (`no_constant_of_unbounded`). Lean: `QOU/Nuclear/SmoothPartByLimits.lean`.
- **The hypothesis for this well is measured, not proved.** From R = 20 to 160 fm at four energies the remainder grows like R to the power 0.4 to 0.7. Periodic-orbit
  theory gives 1/2 for a spherical well. So it is unbounded and below R in that range.

The powers are taken in A^(1/3) at fixed depth and fixed Z : N. The choice of variable matters, because replacing R by R + δ moves a constant. The nucleon number has no such freedom.

| Nucleus | Three powers (MeV) | Four powers, section 3 (MeV) | Present term (MeV) |
|---|---|---|---|
| ²⁰⁸Pb | 24.6 | 10.6 to 11.1 | 9.4 |
| ¹⁹²Pb | 11.7 | −2.5 to −1.7 | −3.8 |
| ¹³²Sn | 22.0 | 7.6 to 8.2 | 5.8 |
| ¹²⁰Sn | 16.6 | 2.2 to 2.9 | −0.2 |
| ⁹⁰Zr | 20.3 | 5.7 to 6.4 | 1.6 |
| ⁶²Ni | 13.9 | −1.3 to −0.5 | −7.8 |
| ⁴⁸Ca | 22.3 | 6.8 to 7.6 | −1.0 |
| ⁴⁰Ca | 30.0 | 14.2 to 15.0 | 4.0 |
| ²⁸Si | 19.0 | 2.7 to 3.5 | −9.9 |

- The result is stable: the four fit windows agree to 0.1 MeV, against 0.5 to 0.8 MeV with four powers.
- The two versions differ by 13 to 16 MeV in every nucleus here, more in the light ones. That is the smooth constant, which the three-power version leaves in the shell term.
- So order and width can be removed with nothing put in their place. The price is a nearly constant energy of about 14 MeV in the binding of every nucleus. It mostly cancels
  in decay energies between heavy nuclei, where parent and daughter both carry it. It does not cancel in the binding itself.
- The open question is then whether the placement binding already contains that constant. QOU does not say.

Script: `computations/probes/shell_smoothing_box/three_powers.py`. Production is unchanged. Using this version would be the owner's decision.

## 5. Order and width varied explicitly (2027-01-02, proved)

Lean: `QOU/Nuclear/SmoothingOrderWidthFree.lean`; paper block `prop:shell-average-order-width-free`. Section 2 varies an arbitrary shell energy. Here the shell energy is a
function of the nucleon number minus a finite signed average of it, with an order d and a width w.
- For every order, width and function the premises of `ShellTerm` hold (`shellTerm_avg`).
- The average of order d returns polynomials of degree below d unchanged, for every width (`avg_of_natDegree_lt`).
- Two widths of one order, or two orders, give different bindings of every nucleus for some function (`binding_ne_of_width_ne`, `binding_ne_of_order_lt`).

The production average is another one: it smooths in energy, with a Gaussian times a polynomial of degree 4. It is free of the premises for the reason in section 2.
Verdict for both numbers: free of the formalised premises.

## Literature

Expansions of this kind are the leptodermous expansion of the liquid-drop literature (W. D. Myers and W. J. Swiatecki, Ann. Phys. 55 (1969) 395).
For finite wells, T. Vertse et al., Phys. Rev. C 57 (1998) 3089, compare the Strutinsky average with the expansion in ħ and also find trouble near threshold.
The first note lists the other papers on the smoothing.

## What would settle it

A QOU premise that defines the smooth part itself, for example by saying that the bond network carries exactly the volume and surface terms of the well. None is known.
