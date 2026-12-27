# Results: contact-counted Wigner energy in odd-odd N = Z nuclei (bean qou-8d6i)

Preregistration: `PREREGISTRATION.md` (commit faf00a9b13, written before any number). Run 2026-12-27, mpmath 30 dps, proton q₀.

Derived: b_pair = 2.2783 MeV, b_like = 1.7955 MeV (gap 0.4828 MeV), so **κ_W = (32/3)(b_pair − b_like) = 5.1496 MeV**.

## Failures first
* **W2 failed.** 0 of 13 nuclei have |D_W − D_AME| < 1 MeV. The derived term is 13 to 18 times too small at every A.
  The reading fails under the preregistered rule (3 or fewer).
* **W3 failed.** The algebra fixes D_W(10)/D_W(58) = 4.641. The measured ratio is 3.103, outside [3.48, 5.80].
  The measured gap falls more slowly than the contact count's 6A/(3A²+12A−20).
* **W4 failed.** κ_W implied by D_AME at A = 58 (D·A/2) is 63.29 MeV, 12.3 times the derived 5.15 MeV.

## Held
* **W1 held.** κ_W > 0, so the T = 0, S = 1 member of the odd-odd shape is favoured and D_W > 0 at every A.

| Z | A | D_AME | D_W | D_W − D_AME | D_AME/D_W |
|---|---|---|---|---|---|
| 5 | 10 | 6.77265 | 0.772437 | -6.00021 | 8.76789 |
| 7 | 14 | 5.60707 | 0.587724 | -5.01935 | 9.54031 |
| 9 | 18 | 5.00683 | 0.47616 | -4.53067 | 10.515 |
| 11 | 22 | 4.30669 | 0.400793 | -3.9059 | 10.7454 |
| 13 | 26 | 4.03496 | 0.346265 | -3.68869 | 11.6528 |
| 15 | 30 | 2.84572 | 0.30491 | -2.54081 | 9.333 |
| 17 | 34 | 2.86642 | 0.272436 | -2.59398 | 10.5214 |
| 19 | 38 | 3.28442 | 0.246247 | -3.03817 | 13.3379 |
| 21 | 42 | 3.18714 | 0.22467 | -2.96247 | 14.1859 |
| 23 | 46 | 3.72777 | 0.206582 | -3.52119 | 18.045 |
| 25 | 50 | 2.49593 | 0.191197 | -2.30473 | 13.0542 |
| 27 | 54 | 2.7353 | 0.177951 | -2.55735 | 15.3711 |
| 29 | 58 | 2.18252 | 0.166424 | -2.0161 | 13.1142 |

⁶Li (A = 6, from AME only): D_AME 6.398, D_W 1.159.
Coefficient of variation of D_AME/D_W over the 13 nuclei: 0.21.

## Post hoc (not scored; selection hazard)
63.3 MeV lies near 67.1 MeV = [5]_q! m_e, one of the three inconsistent Wigner coefficients in bean qou-wg3c. That block's
Lean rests on an axiom comparing it to a fitted 68.9 MeV, and its k = 5 scale is killed by the convention-D row cap. So this
is a coincidence to note, not a reading. A single A = 58 number cannot tell the forms apart either.

## Verdict
Scope (a). This construction alone does not give the T = 0 pn pair term. Exact contact counting, with the channel-split edge
weights and a coordination of z = 12, gives the right sign and a 1/A-like fall, but the coefficient is about 12 times too small
and the fall is too steep. The pair term still has no derived source. Two follow-ons this does not exclude: a pn edge-weight
gap larger than b_pair − b_like, and contacts not spread evenly over even pairs.
