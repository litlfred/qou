# Result: the spin-orbit sign follows from the radial Dirac pair (bean qou-zf2b)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), commit bd1056615d, written before
the script. Script: [`zeta_sign_dirac_probe.py`](zeta_sign_dirac_probe.py). Witness:
[`zeta-sign-dirac.witness.json`](zeta-sign-dirac.witness.json). The probe uses exact sympy with
an arbitrary symbolic V(r), and no measured value.

## Outcome (a): all preregistered checks pass

- **Z1.** Eliminating the small component F from the radial pair, for any V(r), gives exactly
  G'' − κ(κ+1)G/r² + (V'/(2c²B))(G' + κG/r) + 2B(ε − V)G = 0, with B = 1 + (ε − V)/(2c²).
- **Z2.** κ(κ+1) = l(l+1) holds for both κ = −(l+1) (j = l+½) and κ = l (j = l−½). In both
  cases L·S = j(j+1) − l(l+1) − ¾ = −(κ+1).
- **Z3.** Write G = r·g. Then G' + κG/r = r g' + (κ+1)G/r. Only the second piece depends on κ
  beyond l(l+1). Read as an effective potential, it is V_so = (V'/(2c²B r))·L·S. At order c⁻²
  the coefficient of L·S is exactly +V'/(2c²r).
  So ζ_nl = (1/(2c²))⟨V'/r⟩. Gauss's law gives V' > 0 (`hund2_zeta_sign` Q2), hence ζ_nl > 0.
- **Z4 (hydrogenic, no expansion).** With N = n_r + ν and ν² = κ² − α²:
  - N(j = l+½) − N(j = l−½) = ν₊ − ν₋ − 1.
  - Exactly modulo ν₋² = l² − α², this is positive if and only if ν₋ < l, which holds for α ≠ 0.
  - E² = N²/(N² + α²) is increasing in N.
  - So j = l+½ lies above j = l−½. At six sample (l, α²) pairs, the difference is positive at 50
    digits.

The first run reported Z4 as false. The cause was a bug in the probe: `subs(ν₋², …)` on a
positive symbol rewrote ν₋ itself as a square root. It is fixed by checking the identity modulo
the relation instead of substituting. No mathematical content changed.

## What changes

- **H-zeta**, the sign of the spin-orbit constant, is no longer a separate input. It narrows
  from "the one-electron spin-orbit term is the Pauli term" to "the radial Dirac pair"
  (H1′ of PR 15896, `d y = (tN + C) y`, with κ = ±(j+½) from the vacuum pair). The Pauli
  coefficient 1/(2m²c²) comes out of that pair.
- The sign is therefore Conditional on H1′. That is the same input the level-formula thread
  carries, so the zero-fit route now has one open input, not two.
- The zf2b scored counts are unchanged, since the predictions already used ζ > 0.
- This matches the textbook Pauli limit (Bethe–Salpeter §§12–14; Foldy–Wouthuysen 1950). What is
  new is only that it is checked exactly against the corpus's pair. Nothing is promoted to the
  paper without an owner card.
