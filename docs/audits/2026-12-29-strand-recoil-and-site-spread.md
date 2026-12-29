# Target 5 step 8: the strand network's recoil mode and anisotropic site spread

Issue #21631, PR #21632. Owner choice 2026-12-29 ("Merge + both"): test the recoil term first,
then the anisotropic site spread as the backup, each preregistered. Preregistration
`computations/nuclear/PREREGISTRATION_strand_recoil_site_spread.md` was pushed (8fa62cff68)
before the probe ran. Probe `computations/nuclear/strand_recoil_site_spread_probe.py`, witness
`strand-recoil-site-spread.witness.json`. Nothing is wired.

## Literature first

- **Centre-of-mass correction.** In a mean-field nucleus the centre-of-mass motion is a spurious
  zero-point mode. For an oscillator it is subtracted as `(3/4)ħω`, its kinetic half (Blatt and
  Weisskopf, *Theoretical Nuclear Physics*, 1952). Bender, Rutz, Reinhard and Maruhn (EPJ A 7, 467,
  2000) show that how it is subtracted moves the surface and curvature terms of mass fits by several
  MeV. Step 2 used this oscillator form and found that it fixes the heavy band and breaks the light
  band.
- **Zero-point bond weakening.** Thermal or zero-point displacement scales a bond's contact
  amplitude by a Debye–Waller-type factor. For a central bond, the displacement along the bond and
  the displacement across it act with opposite signs. This is standard lattice-dynamics bookkeeping;
  nothing here is new to it.

## What is derived

- **Recoil mode.** In the strand network `K = m² I + L` (step 7), the uniform displacement is an exact
  eigenvector with eigenvalue `m²` on every contact graph: `QOU.Nuclear.StrandHarmonic.energy_uniform`
  in `QOU/Nuclear/StrandCentreOfMass.lean`. It is sorry-free; lean-direct exits 0 on Lean 4.35; the
  axioms are propext, Classical.choice and Quot.sound. The network's centre-of-mass harmonic therefore
  has frequency `m = (q−1)/√q` at every A. Its zero-point energy is an A^0 term: exactly the order the
  heavy residual has (step 4) and the leptodermous projection lacks.
- **Site spread.** The per-component covariance is `(ħ²/2ME0) K^{-1/2}`, with `K^{-1/2}` from
  Denman–Beavers in 240-bit arb and `max|G K G − I| < 1e-35` for every A from 2 to 300. Each bond factor
  `⟨exp(−(|d ê + u| − d)/λ)⟩` is evaluated in closed form, using erfc over the 3-D Rice density. It is checked against its own
  second-order limit, `(f−1)/σ² → 1/(2λ²) − 1/(dλ)`, to 1e-15. The preregistration named a quadrature
  check. A first run used it and agreed below 1e-25, but quadrature is a non-exact method under the
  strangler ratchet, so it was replaced; the re-run tables are identical.

The energy unit E0 is still a premise (bean `qou-rrjd`). All three named units are reported.

## Results (median |error| %, 2542 nuclei, against AME2020)

| arm | A 2–16 | A 17–56 | A 57–150 | A 151–270 | all |
|---|---|---|---|---|---|
| L1 baseline (no recoil) | 8.29 | 1.011 | 0.645 | 0.390 | 0.508 |
| R_full U1 (1.46 MeV at A=100, ∝A^{-1/3}) | 12.86 | 0.907 | 0.484 | 0.307 | 0.398 |
| R_kin U1 | 10.96 | 0.970 | 0.564 | 0.347 | 0.450 |
| R_full U2 (4.342 MeV) | 14.93 | 1.002 | 0.197 | 0.114 | 0.169 |
| R_kin U2 (2.171 MeV) | 11.96 | 0.861 | 0.406 | 0.240 | 0.328 |
| **R_full U3 (6.615 MeV)** | 18.00 | 1.375 | **0.126** | **0.0763** | **0.125** |
| R_kin U3 (3.308 MeV) | 13.53 | 0.949 | 0.290 | 0.164 | 0.242 |
| S B1 U1 | 6.01 | 4.25 | 3.18 | 9.17 | 5.85 |
| S B1 U2 | 7.78 | 11.07 | 10.80 | 10.46 | 10.59 |
| S B1 U3 | 6.82 | 9.50 | 9.04 | 8.62 | 8.79 |
| S B2 U1 | 18.04 | 14.64 | 20.19 | 24.35 | 21.81 |
| S B2 U2 | 14.37 | 5.19 | 4.80 | 4.88 | 4.85 |
| S B2 U3 | 11.73 | 2.77 | 2.63 | 2.78 | 2.72 |

Arm 2 of step 1 (oscillator recoil at A ≥ 5) scored 0.0762 heavy and 0.115 overall.

Mean spread shift of the heavy bands, B2 U2: −38.0, −56.3, −73.2, −87.8 and −96.7 MeV for A 57–99
up to A 240–299.

## Predictions

| | prediction | outcome |
|---|---|---|
| R1 | `K·1 = m²·1` for every A | held (Lean and numerics) |
| R2 | R_full under U2 and U3 brings the heavy band below 0.390 | held (0.114, 0.076) |
| R3 | every recoil arm worsens the light band | held (10.96 to 18.00 against 8.29) |
| R4 | no recoil arm meets target 5 | held |
| S1 | under B1 every bond is strengthened | **failed**: with U1, `f_b` reaches 0.710. The spread at large A is no longer small, so the second-order sign rule no longer holds and the transverse lengthening wins. U2 and U3 range over 1.051–1.104. |
| S2 | under B2 every bond is weakened | held (0.626–0.972) |
| S3 | no spread arm meets target 5 | held |
| S4 | the B2 U2 shift is volume-like (ratio > 1.5) | held (−87.8 / −38.0 = 2.31) |

## Reading

1. **The recoil mode is the right kind of term for the heavy side.** It is a derived A^0 term: one
   exact eigenmode, the same at every A. Under U3 it is `(3/2)·m_e/((q−1)√q) = 6.615 MeV`. That removes
   the heavy over-binding: heavy band 0.0763 %, A 57–150 0.126 %, overall 0.125 %. This matches step 1's
   arm 2 to 0.0001 pt in the heavy band, with no oscillator and no A^{-1/3}. Caveat: U3 is one of three
   named units and is not derived (bean `qou-rrjd`). U2 gives 0.114, and U1 is too small at heavy A.
   Choosing U3 because it scores best would be selection against the target, so this is a candidate,
   not a result.
2. **The same term breaks the light band**, as preregistered (R3), because one constant cannot carry
   both signs. The light residual is −6.6 MeV and under-bound (step 4), and a constant recoil makes it
   worse: at A = 2, 6.6 MeV exceeds the whole model binding. So the recoil does not join the bands on
   its own. Joining them needs the light side's own repair as well (the exact light cells, step 1 arm
   L3, 6.02 % light) or a reason the centre-of-mass mode is not spurious in the smallest clusters.
3. **The site spread is excluded as the heavy term (scope a).** Its shift grows with A (ratio 2.31,
   S4) while the residual is flat, and it is about 4 to 80 times too large. Under B1 it has the wrong sign at
   U2 and U3 (bonds strengthen). Under B2, which has the right sign, it over-corrects every band.
   Rescaling the producer's whole binding by a per-bond factor is a volume term, which the producer's
   bulk constant already carries.

## Status

Scope (a) for both. The recoil mode is the first derived term in this arc that removes the heavy
+6 MeV without the oscillator. It depends on an underived energy unit and still costs the light band.
Open: derive the unit (`qou-rrjd`), and test recoil U3 combined with the exact light cells as a new
preregistration.
