# Pre-registration: is g_A the n–p folding matrix element, and is the spin-up element invariant?

Written 2026-12-05 before `axial_qwe_probe.py` was run. Thread "Test g_A as n–p folding constant".

Questions: (1) Do the axial operator `A = Σσ_zτ_3` and the isovector magnetic operator `M_V`
coincide, and does that coincidence carry evidence? (2) For the rank-(1,1) q-projected operators of
test A (`rank_projected_moment_probe.py`), is the spin-up element the invariant, or the reduced
element of the q-Wigner–Eckart theorem? (3) What is the depletion `d = [3]/[2]²` as a q-weight?

Predictions, stated before running:
- P1: `A = 2·M_V` as a matrix by construction (same linear combination of the same per-strand
  products); so equality on any state is not evidence about the physical currents.
- P2: for the projected S′ and G′ the spin-up and spin-down elements on the q-CG proton have ratio
  exactly `−q⁻²` (q-Wigner–Eckart for a rank-one operator between spin-½ states, the q-CG factors
  being `q^{∓1}`), so the spin-up element is not an invariant; the invariant is `q·up`.
- P3: `[2]² = [3] + 1`, so `d = [3]/([3]+1)` and `1 − d = 1/[2]²`.
- P4: `[5] − 3[3] + 4 = h²(q² + q⁻²)`, `h = q − q⁻¹`, so `[5]/[3] − (3 − 4/[3]) = h²(q²+q⁻²)/[3]`.

No measured value enters. The measured `g_A` is used only at the final comparison line.
Negative results are recorded as negative.
