# Helium Bethe logarithm: findings

**Summary (v1 and v2).** v1 stopped at check 1. v2 (PREREGISTRATION-v2.md, new basis rule) passes
check 1 and runs helium blind. At the main basis (202 functions) checks 2 and 3 pass and ln k₀ =
4.4714. At the comparison basis (113 functions) check 2 fails: the denominator is 9.3 % high.
Under the preregistered stop rule, predictions 4 and 5 are therefore **not evaluated**. The v2
section is at the end. The v1 section follows unchanged.

## v1

2026-12-22, run after PREREGISTRATION.md (commits 149ab4d19d, 1cb0c7caa8). Code: `bethe.py`
(exact matrices, 80-digit proposal), `certify_pseudostates.py` (exact LDLᵀ inertia), `compare.py`
(literature comparison only). Witness `helium-bethe-log.witness.json`; comparison
`comparison.json`.

**Outcome: consistency check 1 fails at the preregistered basis, so the helium run was not
made (PREREGISTRATION.md: "must pass, else stop"). Predictions 4 and 5 are not evaluated.**

## Check 1: one electron, Z = 2 (preregistered exponent sets)

Same code path as helium with the r₂-dependence switched off: basis z₁ r₁ⁱ e^{−α r₁},
i ≤ 4, α = 4^{m−1}·Z for m = 1 … K; ground state e^{−Z r₁}, E₀ = −2 exactly. ln k₀ in Rydberg
units (ln(2ΔE/E_h)). The numerator and denominator are the z-component sums; the vector
denominator is 3× the z-sum.

| K | terms | numerator (z) | denominator (vector) | f-sum | ln k₀ | gap to 4.370423 | pass (< 10⁻³) |
|---|---|---|---|---|---|---|---|
| 3 | 15 | 42.866954 | 31.099345 | 1.0 | 4.135163 | −0.2353 | no |
| 4 | 20 | 45.477947 | 31.776530 | 1.0 | 4.293541 | −0.0769 | no |
| 5 | 25 | 46.270827 | 31.942127 | 1.0 | 4.345749 | −0.0247 | no |

Every pseudostate energy of these three bases is certified by exact Sylvester inertia in a
rational interval of relative width 10⁻²⁰ (witness, `exact_certificates`). The one-electron
analogues of checks 2 and 3 hold: the exact denominator is 2πZ⟨δ(r)⟩ = 2Z⁴ = 32, met to 0.2 % at
K = 5, and the oscillator-strength sum is exactly 1 (z e^{−Zr} is in the basis). The shortfall
is in the numerator, the high-energy tail.

## Why it fails: basis truncation, not code (diagnostic, not preregistered)

Extending the same rule past K = 5 (not preregistered, not certified, no prediction uses it):

| K | i ≤ 4: ln k₀ gap | i ≤ 8: ln k₀ gap | i ≤ 8: denominator |
|---|---|---|---|
| 5 | −0.0247 | −0.0156 | 31.9661 |
| 6 | −0.0066 | −0.0046 | 31.9915 |
| 7 | −0.0026 | −0.0013 | 31.9979 |
| 8 | +0.0010 | −0.00038 | 31.99947 |
| 9 | +0.0025 | −0.00011 | 31.99987 |
| 10 | +0.0138 | −0.00003 | 31.99997 |
| 12 | +0.1830 | −0.000002 | 31.999998 |

With i ≤ 8 the code converges monotonically to the hydrogenic value (to 2 × 10⁻⁶ at K = 12),
which validates the integrals, the dipole operator and the units. The gap at K = 5 is the
missing tail above the steepest exponent 4⁴Z (ΔE up to about 1.6 × 10⁶ E_h): the error falls by
a factor of about 3 per exponent set, as the literature warns for this sum. With i ≤ 4 the
sequence overshoots past K ≈ 8 (the S-projection of P|0⟩ then carries spurious high-energy
weight; the denominator exceeds 32), so the polynomial order per set matters as much as K.

So the preregistered rule K ≤ 5 cannot reach 10⁻³ for the one-electron Bethe logarithm, for
any polynomial order tried; the helium value from the same rule would carry an error of the
same order (≈ 0.02), at the edge of prediction 4.

## Helium matrices (built, not used for a result)

The ¹P° matrices were built and smoke-tested (K ≤ 2) for exactness: S, H and the dipole
vector are exact rationals (the ln 2 and π² parts of every integral cancel, asserted in code),
and a K = 2, i + j + k ≤ 4 block of 70 functions takes about 1.4 s. No helium ln k₀ was
computed.

## Deviations and choices to record

- **Sign of the exchange term.** The preregistration writes "z₁φ − exchange". The ground state
  and P = p₁ + p₂ are both symmetric under r₁ ↔ r₂, so only spatially symmetric (singlet) ¹P°
  functions have a nonzero dipole element; the antisymmetric combination gives zero numerator
  and denominator identically. The code uses z₁φ(r₁, r₂, r₁₂) + z₂φ(r₂, r₁, r₁₂).
- **Polynomial order per set.** Not fixed by the preregistration; set to i + j + k ≤ 4 in
  `bethe.py` before any helium run. The one-electron diagnostic shows this choice is not
  innocent (overshoot at large K).
- **Ground state.** ω = 8, ζ = 39/16 from `helium-hylleraas.witness.json` (energy certified
  there); coefficients recomputed from the exact matrices at 80 digits.

## Limitations

- No helium result. Going on needs a new preregistration (owner's call): for example more
  exponent sets (K up to about 10) with i ≤ 8 per set, chosen by the one-electron check alone,
  before any helium number is seen.
- The diagnostic rows are not certified and are outside the preregistered rule.

## v2: new basis rule (PREREGISTRATION-v2.md, commit 3ba7c286c2)

Code: `bethe_v2.py` (exact matrices with unequal exponents; 80-digit proposal repeated at 120
digits), `certify_v2.py` (exact congruence and Sylvester inertia), `select_v2_diagnostics.py`
(scans used to select the basis, no helium). Witness `helium-bethe-log-v2.witness.json`;
comparison `comparison.json` (key `v2`).

**Basis.** Ladder α_m = 4^{m−1}ζ_ω, m = 1 … 10, ζ_ω = 39/16. The ladder is applied to the active
electron; the spectator keeps β = ζ_ω. Per set m, i ≤ I_m, j + k ≤ J_m and k ≤ κ_m:

- main: (6,3,2), (5,2,1), (4,2,1), then (3,1,1) seven times; 202 functions;
- comparison: (5,2,1), (4,1,1), (3,1,1), then (3,1,0) seven times; 113 functions.

The prereg gives the reason for departing from α = β: in the independent-electron analogue, α = β
leaves the denominator 9–13 % short.

**Check 1 at the v2 one-electron analogue (before the commit, certified).** The target is
4.370423 with tolerance 10⁻³.

- Main: 4.370373053, gap −5.0 × 10⁻⁵. Pass.
- Comparison: 4.370800536, gap +3.8 × 10⁻⁴. Pass.

**Code check: independent electrons, no 1/r₁₂, main rule.** This is the helium code path with
unequal exponents. With j = k = 0 it reproduces the one-electron value to every printed digit. At
the main rule it gives ln k₀ = 4.370438 with denominator 64.0001; the exact value is 64.

**Helium 1¹S, blind run (after the commit).** All pseudostate energies are certified in rational
intervals of relative width 10⁻²⁰. The 120-digit repeat agrees to better than 10⁻⁶⁸. ln k₀ is in
Rydberg units. Numerator and denominator are the z-component sums.

| basis | n | numerator (z) | denominator (z) | ln k₀ | Σ\|P\|²ΔE vs 2πZ⟨Σδ⟩ = 45.5010 | check 2 (1 %) | f-sum | check 3 (1 %) |
|---|---|---|---|---|---|---|---|---|
| comparison | 113 | 106.1118741 | 16.5728633 | 6.4027484 | 49.7186 (+9.27 %) | **fail** | 1.99333 | pass |
| main | 202 | 68.0771525 | 15.2248938 | 4.4714369 | 45.6747 (+0.38 %) | pass | 1.99925 | pass |

⟨δ(r₁)⟩ = 1.8104270 is taken from the ω = 8 ground state of PR #14834.

**Outcome.** Check 2 fails at the comparison basis, so the preregistered stop rule applies.
`compare.py` does not evaluate predictions 4 and 5, and the basis was not changed after the helium
numbers were seen.

For the record only, and not a test: the main value lies 0.101 above the literature value in
`compare.py`, outside the 0.02 of prediction 4. The comparison → main change is −1.93, outside the
0.05 of prediction 5. Both predictions would have failed.

**Reading (not preregistered).**

- **The low-energy part is weak.** The lowest ¹P° pseudostate is −2.1130 (main) and −2.1017
  (comparison). A 1s2p state needs an outer p electron with an exponent near 0.5. Set 1 has
  α = β = ζ_ω, which is far from that.
- **The high-energy part is unstable at low spectator content.** The comparison basis has
  J_m = 1 and κ_m = 0 in the high sets. It overshoots the sum rule by 9 % and puts spurious weight
  at high ΔE (ln k₀ = 6.40). This is the same pattern as v1's i ≤ 4 overshoot in the
  one-electron case, now in the spectator and correlation content, which the one-electron check
  cannot see.
- **The main basis is not converged.** It meets the sum rule to 0.4 % but is still 0.1 high in
  ln k₀.
- **The ground state is not the cause.** Its nuclear cusp is good: the spherically averaged
  ∂ψ/∂r₁ / ψ at r₁ = 0 is −2.000 ± 0.003 for r₂ = 0.2 … 2, an uncommitted diagnostic.

## Limitations (v2)

- Prediction 5 needs two bases that each pass checks 2 and 3. The comparison basis chosen before
  the run is too small in spectator and correlation content.
- Going on needs a v3 preregistration (owner's call). It should fix the high-set spectator and
  r₁₂ content from a two-electron criterion that involves no helium value. One option is the
  independent-electron analogue with a correlated, non-product test ground state. Another is a
  sum-rule check on a basis family chosen in advance. The low sets also need a small-exponent
  outer set for the 1snp states.
- Timing: the helium run took 11 min for both bases on this machine. Larger rules are affordable.
