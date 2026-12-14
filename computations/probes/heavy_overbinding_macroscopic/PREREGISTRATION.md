# Preregistration: is the heavy-nucleus overbinding in the extrapolation step?

Thread "Pinpoint outstanding decay, binding and mass errors", 2026-12-14. Written before any run of the probe below. Not blind: the per-nuclide residuals of production `arm_4` are known. On A ≥ 151 the median overbinding is +16 MeV, and on A > 208 it is +30 MeV. The error is about 88 % smooth (error map, project file `error-map-2026-12-14/error-map.md`).

**Scope (a), diagnostic only.** Nothing is wired. No production number, content block, Lean file or scorecard row changes. No value is selected. AME2020 is not used in tests T1–T2. It enters only in T3, as a comparison.

## Question

The production arm sets its volume and surface coefficients by a two-term least-squares fit of the model's own FCC-cluster energy per nucleon, y(A), against u = A^(−1/3). The fit runs over the eight shells A ∈ {68, 104, 140, 180, 216, 240, 276, 312}. This fit uses model values only, not data. But writing B = a_vol·A − a_surf·A^(2/3) assumes that y(A) is linear in u. The question is whether the model's own y(A) is that linear, and how large the residual is in MeV at heavy A.

## Tests (fixed now)

- **T1. Model-internal residual.** At each of the eight shells, compute A·[y(A) − (a_vol − a_surf·u)], in MeV.
  - Prediction P1: if the extrapolation step is responsible, the residual at A = 216 and 240 is positive or negative by at least 10 MeV, and it varies systematically with u. A sign pattern across the shells with |residual| ≥ 10 MeV at A ≥ 216 counts as P1 holding.
- **T2. Curvature.** Fit y = a + b·u + c·u² over the same eight shells, by exact least squares in mpmath at 50 dps. This is a model-internal quantity, not a fit to data.
  - Report the c·u²·A term at A = 208 and A = 238.
  - Prediction P2: |c·u²·A| ≥ 10 MeV at A = 208.
- **T3. Comparison only.** Recompute the `arm_4` binding with the volume and surface part replaced by the three-term model expression from T2, all else unchanged. Report the binding median and mean and the signed medians by band (A ≥ 151, A > 208).
  - This is a diagnostic comparison. It is not a candidate for production unless the owner rules it so on a card.

If P1 and P2 both fail, the overbinding is not in the extrapolation step. The next suspects are then the Coulomb term (radius λ̄_π, single Yukawa) and the symmetry half 4T(T+2).

## Literature

- Myers–Swiatecki 1966, 1969 and the droplet model: the liquid-drop expansion in A^(−1/3) carries a curvature term a_curv·A^(1/3), which is not negligible for finite systems.
- For finite clusters, Leptodermous expansions (Hasse–Myers, *Geometrical Relationships of Macroscopic Nuclear Physics*, 1988) include the A^(1/3) and A^0 terms.

So a two-term truncation is a known approximation, not a theorem.

## What would count as done

A table of T1–T3 numbers and a one-line verdict per prediction, committed with the probe and its witness. This file is committed alone, before the probe exists.

## Addendum 1 (written 2026-12-14, after T1–T3 and before T4 is run): Coulomb against symmetry

**T4. Within-isobar attribution.** This uses the `arm_4` per-nuclide residuals ΔB = B_pred − B_AME. AME is the comparison side only.
- At fixed A, both A^(1/3) and the volume and surface terms are constant. So across the isobars of one A, ΔB can vary only through the Z-dependent terms (Coulomb ∝ Z(Z−1), symmetry ∝ D(D+2) with D = |N − Z|), plus shell and pairing.
- For every A ≥ 100 with at least 5 measured isobars, fit ΔB = α_A + κ_C·E_C^model(Z, A) + κ_S·E_sym^model(Z, A) jointly across all those A. Each A gets its own intercept α_A. The E^model values are the production terms.
- Report κ_C and κ_S, with their standard errors, and the share of the A > 208 median overbinding that the κ_C and κ_S terms account for.

**Predictions, fixed now:**
- **P4a:** if the Coulomb term is too weak, κ_C < 0 (more model Coulomb reduces ΔB) with |κ_C| ≥ 0.02, and the κ_C term accounts for at least half of the A > 208 median.
- **P4b:** if the symmetry half is too weak, κ_S < 0 with |κ_S| ≥ 0.05.
- The two are not exclusive.

κ_C and κ_S are diagnostic numbers. They are not candidates for any production coefficient.

**Erratum to Addendum 1** (written before T4 was run). The signs in P4a and P4b were wrong. E_C and E_sym enter as positive magnitudes. If the model term is too weak by a fraction f, then B_pred − B_true = +f·E, so a too-weak term gives κ > 0. Corrected:
- **P4a:** κ_C > 0, with κ_C ≥ 0.02, and the term accounts for at least half of the A > 208 median.
- **P4b:** κ_S > 0, with κ_S ≥ 0.05.

The thresholds are unchanged.
