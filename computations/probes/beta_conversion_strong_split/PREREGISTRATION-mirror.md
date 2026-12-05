# Preregistration addendum: mirror-symmetric placement as a probe (owner tap 2026-12-05 09:54Z)

Written before computing. Production is not changed.

Rule M: B_strong^M(Z, N) = B_strong evaluated with min(Z, N) protons and max(Z, N) neutrons.
Edge (like vs pn), face (1 or 2 protons), tetra (exactly 2) and hinge counts are all unchanged by
swapping the labels p ↔ n, so this is exactly the production evaluator with the p ↔ n swap made
a symmetry. Coulomb stays production's corpus `coulomb_energy_mev(Z, A)`.

Measured (AME comparison only):
* M1 mirror pairs (A, Z) / (A, N), Z < N, both with AME binding: |ΔB_model − ΔB_AME| with
  ΔB = B(Z, N) − B(N, Z). Prediction: rule M lowers the median, because under M the mirror split
  is pure Coulomb, which is what the literature (Nolen–Schiffer) says it mostly is.
* M2 binding of every Z > N nucleus with AME binding: median |B_pred − B_AME|/B_AME, production vs M.
  No prediction of direction.
* M3 composite β⁻ (1009 transitions) median relative error. Prediction: unchanged to within
  0.5 percentage points, since only one transition reaches Z > N.
* M4 all nuclei: median binding error, production vs M.
