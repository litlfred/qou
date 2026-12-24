# zf1g G1 in Lean: the honeycomb Bloch entry vanishes at the K point (scope a)

New module `QOU/Core/HoneycombGaplessAlgebra.lean` (commutative ring, division-free, no analysis). With `f(a, b) = 1 + a + b` the off-diagonal Bloch entry of the nearest-neighbour honeycomb Hamiltonian (bands `± |f|`):

- `bloch_K_eq_zero`, `bloch_K'_eq_zero`: `1 + w + w^2 = 0` gives `f(w, w^2) = 0` and `f(w^2, w) = 0`.
- `phases_inverse`: `w * w^2 = 1`, so the two Bloch phases at the Dirac point are mutually inverse.
- `primitive_cube_root_closes_gap`: over a domain, any primitive cube root of unity does this.

Checks: lean-direct exit 0 (`-DautoImplicit=false -s 65536`), axioms propext, Classical.choice, Quot.sound, no sorry. This closes the Lean half of G1 that the bean listed as open. It does not touch the Kubo step from spectrum to absorbance (G2 still tests only alpha), so bean zf1g stays open. The real-number reading (phases as `exp(i k.a)` on the Brillouin zone) is not formalised here.
