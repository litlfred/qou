/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.WatsonFCC

/-!
# Watson's integral for the face-centred cubic lattice

`MathlibExt.WatsonFCC.watsonFCC` proves the cited statement `MathlibExt.CitedLattice.WatsonFCC`:

  `(2π)⁻³ ∫_{[−π,π]³} dk / (1 − λ(k)) = 9 Γ(1/3)⁶ / (2^{14/3} π⁴)`,
  `λ(k) = (cos k₁ cos k₂ + cos k₂ cos k₃ + cos k₁ cos k₃) / 3`.

Watson (1939) goes through complete elliptic integrals at a singular modulus. The proof here uses
none: the integral is reduced to the plane integral of `1/|z³ − 1|`, and the power map `w = z³`
turns that into Gamma factors. All integrals are taken with values in `[0, ∞]`, so Fubini applies
without integrability side conditions, and finiteness comes out at the end.

1. **Half angles** (`lintegral_green`). With `k = 2 arctan t` the integrand and its Jacobian become
   `6 / e₂(1, a², b², c²)`, where `e₂ = a² + b² + c² + a²b² + b²c² + c²a²`. The integral over `c` is
   `∫ dc / (A + B c²) = π / √(AB)` with `A = a² + b² + a²b²` and `B = 1 + a² + b²`.
2. **Three Gaussians** (`plane_cube`). Write `1/|z − ζ| = π^{−1/2} ∫ exp(−s² |z − ζ|²) ds` for each
   cube root of unity `ζ`. The product is a Gaussian in `z`; integrating it leaves
   `(π/e₁) exp(−3 e₂/e₁)` in the squares of the three variables, and in the coordinates
   `(c, c a, c b)` the integral over `c` is again a Gaussian. Hence
   `∫∫ da db / √(AB) = √3 ∫ d²z / |z³ − 1|`.
3. **The power map** (`lintegral_comp_cube`, `plane_cube_value`). Tripling the angle and cubing the
   radius gives `∫ d²z / |z³ − 1| = (1/3) ∫ |w|^{−4/3} |w − 1|^{−1} d²w`. Writing both powers by
   Euler's integral and integrating over `w` first leaves a beta integral, and the value is
   `(π/3) Γ(1/3) Γ(1/6) / (Γ(2/3) Γ(5/6))`.
4. **Gamma factors** (`gamma_identity`). Reflection at `1/3` and `1/6` and duplication at `1/6`
   turn this into `Γ(1/3)⁶` with the stated power of two.

-- Ref: [watson1939-triple] G. N. Watson, Three triple integrals, Quart. J. Math. 10 (1939) 266-276.
-- Ref: [guttmann2010] A. J. Guttmann, J. Phys. A 43 (2010) 305205, §1.1, p. 4 (corrected).
-/
