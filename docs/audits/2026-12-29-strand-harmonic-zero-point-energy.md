# Zero-point energy of the strand-harmonic bond network (target 5, step 7)

**Date:** 2026-12-29 · Issue #21619 (follow-up to #21591, #21598) · PR #21620 · bean `qou-rrjd` · scope (a), nothing wired.
**Preregistration:** [`PREREGISTRATION_strand_harmonic_zpe.md`](../../computations/nuclear/PREREGISTRATION_strand_harmonic_zpe.md), committed before any run.
**Probe:** [`strand_harmonic_zpe_probe.py`](../../computations/nuclear/strand_harmonic_zpe_probe.py) → `strand-harmonic-zpe.witness.json`.
**Lean:** [`QOU/Nuclear/StrandHarmonicNetwork.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/StrandHarmonicNetwork.lean): `energy_pos` (the strand-network form is positive definite) and `massSq_mul_q`. Ring-first, no `sorry`.

## Question
Step 6 (#21598) left an over-binding of about +6 MeV in the recoil-free wave-2 model at A = 57–239. It did not shrink when the leptodermous expansion was completed, and it fell in the zero-point/recoil class. The owner asked (2026-12-29) whether "a spring constant derivation" is missing from Volume One. The owner's direction: "try all three [size premises] but I think it should do with the harmonics. We know what the sector strands are."

## Literature and corpus first
- Lattice zero-point energy: the Debye bridge on main (`U_ZPE = 9/8 R Θ_D`) needs a measured Θ_D. The zero-point energy of fields confined to a bag carries a renormalisation constant that only experiment fixes (Elizalde–Bordag–Kirsten 1998, recorded in the 2026-12-26 F20 no-go audit).
- Volume One already has a **derived, dimensionless** spring. The open Temperley–Lieb chain is the massive Kenyon chain with mass `m² = [2]_q − 2 = (q−1)²/q > 0` (`prop:colour-ladder-massive-kenyon-chain`, Lean `MassiveKenyonChain.mass_sq`). Its spectrum `[2]_q − 2cos(πm/N)` is known exactly. Braid and fusion directions are anti-springs at real q > 1 (spring audit, PR 11136; `rem:braid-mechanics-reading`).
- Volume One has no map from that stiffness to MeV, i.e. no energy unit (U-1) and no inertia. The bond itself is an anti-spring at d (stiffness audit 2026-12-05). This is the Volume One gap; it is filed as bean `qou-rrjd`.

## Construction (derived, no free number)
The same operator is placed on each nucleus's contact graph: `K = m² I + L`. The graph has the first A points of the producer's FCC shell ordering, with bonds at squared distance 2. Its harmonics have squared frequencies `m² + μ_k`, and `Z(A) = ½ tr √K`. The trace is computed by the Denman–Beavers matrix square root in 240-bit arb, and each A is checked with `max|Y² − K| < 10⁻⁴⁰`. At the proton pin, `m² = 0.0108968667`. Sample values: Z(4) = 3.0563, Z(16) = 18.603, Z(56) = 75.877, Z(208) = 306.51.
The bulk per-site value comes from the infinite FCC Brillouin zone, `μ(k) = 12 − 4(c_x c_y + c_y c_z + c_z c_x)`: `z_bulk = 1.7074679` (midpoint rule; N = 48 and N = 96 agree to 7×10⁻⁸). Finite nuclei sit below it (Z/A = 1.41 at A = 100, 1.52 at A = 340), because surface sites have fewer bonds and therefore softer harmonics.

## Size premises (named, none adopted)
U1 is the oscillator ħω_BM = 43.2266 A^(−1/3) MeV. U2 is the formal bond curvature, 27.73 MeV. U3 is E_osc = m_e/(q−1)². Each multiplies Z (reading F) or its finite-size part ΔZ (reading S); the result is subtracted from the L1 binding.

## Results (median |error| %, 2542 nuclei; L1 baseline 0.508 overall, 0.390 at A 151–270, 8.29 at A 2–16)
| reading | U1 ħω_BM | U2 bond curvature | U3 E_osc |
|---|---|---|---|
| F (full) | 147 | 486 | 740 |
| S (preregistered split) | 270 | 905 | 1378 |
| S, derived bulk split (post-hoc) | 26.7 | 87.2 | 133 |

## Preregistered predictions
- **Z1 held.** ΔZ < 0 for every A ≥ 57: the finite-size zero-point energy *adds* binding, so it cannot remove the over-binding.
- **Z2 held.** The full zero-point energy is far too large under every premise. With ħΩ ≈ 30–40 MeV per harmonic it is comparable to or larger than the binding itself.
- **Z3 failed** (Pearson −0.80; post-hoc derived split −0.76). |ΔZ| grows like A^(2/3) across the heavy bands (25 → 53 per nucleus on the derived split), while the residual is flat and then falls (5.9, 6.1, 5.6, 5.4, 3.5 MeV). The shapes are anti-correlated.
- **Z4 held.** No premise and reading improve the heavy band while keeping the light band.

**Correction to the preregistered method.** The 4-term leptodermous fit of Z(A) over A = 100–340 is ill-conditioned (z_v = 4.10 against Z/A ≈ 1.5), so the preregistered S row overstates |ΔZ|. The derived Brillouin-zone split replaces it as a labelled post-hoc diagnostic. It changes no verdict.

## Reading
1. The strand-harmonic zero-point energy is fully determined up to one frequency unit, and that unit is exactly what Volume One lacks (`qou-rrjd`).
2. Scale-free, it is **not** the missing heavy term. Its bulk part, under any nuclear-scale unit, is of the order of the binding, so it must already sit inside the bond energies or the unit must be far smaller. Its finite-size part has the wrong sign and the wrong A-shape. This is a scope-(a) negative for this construction alone. It does not exclude a zero-point contribution in a multi-term closure.
3. The heavy +6 MeV term stays open. The remaining candidates in its class are the anisotropic (s-wave) site distribution and the centre-of-mass/recoil term of step 3, which carry an A^0-like piece that this network's ZPE does not.
