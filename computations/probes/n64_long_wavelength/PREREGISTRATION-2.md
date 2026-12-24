# Preregistration 2: exact error term (T7) and doublers in the content picture (T8)

**Date:** 2026-12-13. **Issue:** #14178. Owner asked: "try. and also try exact form for error term?" Committed alone, before the probe or Lean for T7, T8 run. Not blind.

## T7: exact form of the error term

With `u = h^2 = (q - q^-1)^2`, the Laplacian eigenvalue `e_c = (q^c - q^-c)^2` is a polynomial in `u` with integer coefficients:

    e_c = sum_{k=1}^{c} (c/k) binom(c+k-1, 2k-1) u^k,

so the error term is exactly `e_c - c^2 u = sum_{k=2}^{c} (c/k) binom(c+k-1, 2k-1) u^k`, finite, with leading part `c^2 (c^2 - 1)/12 * u^2`.

- T7a (Lean, any commutative ring, `a b = 1`): `e_c` satisfies `e_{c+2} = (u + 2) e_{c+1} - e_c + 2u` with `e_0 = 0`, `e_1 = u`. Predict: holds.
- T7b (probe, exact, c <= 20): the closed-form coefficients reproduce `(q^c - q^-c)^2`, and every coefficient is an integer. Predict: holds.
- T7c (Lean): `12 * (u^2 coefficient) = c^2 (c^2 - 1)`, via a closed form for the first two coefficients. Predict: holds.

## T8: does the content picture avoid fermion doublers?

The bar-odd first-derivative symbol is `q^(2c) - q^(-2c)`.

- T8a (Lean, ordered field, `0 < q`, `q != 1`): it vanishes only at `c = 0`. Predict: holds, so on the real-`q` line there is one zero, not two.
- T8b (Lean, any commutative ring): at a primitive 4th root of unity `q = i` (`q^2 = -1`) it also vanishes at `c = 1`, and in general at `q^(4c) = 1`. Predict: holds.
- Reading: under N65, content is momentum times `-i`, so real `q > 1` is imaginary (Euclidean decay) momentum. Real propagating momentum puts `q` on the unit circle, where the zeros repeat with period set by the order of `q`. Prediction: **the content picture does not bypass Nielsen–Ninomiya for real momentum** (scope (a): this construction alone). If instead the real-`q` zero count governs the species count, this prediction fails and that is recorded.
