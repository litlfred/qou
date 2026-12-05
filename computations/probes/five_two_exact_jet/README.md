# five_two_exact_jet probes (numerical evidence only)

Companion to `QOU/Core/FiveTwoShapeDilogJet.lean` and
`docs/audits/2026-12-04-five-two-exact-jet.md`. Requires `mpmath`.

* `jet_growth.py`: cross-checks the proved `ℤ[t]` values of the five-slot jet against mpmath
  polylogarithms at the geometric root, and prints the nearest-branch radii per slot.
* `kashaev_masbaum.py`: Kashaev invariants of twist knots from Masbaum's cyclotomic expansion
  (K₋₁ = 4₁, K₁ = 3₁, K₂ = 5₂, K₋₂ = 6₁).
* `ohtsuki_remainder.py`: remainder of Ohtsuki's expansion after κ₁, in modulus.
  Output (2026-12-04): N²·(ratio − model) = −20.89, −21.11, −21.17, −21.20, −21.23 at
  N = 50, 100, 150, 200, 300.
