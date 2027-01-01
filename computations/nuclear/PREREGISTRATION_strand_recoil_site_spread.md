# Preregistration: the strand network's recoil mode and anisotropic site spread (target 5, step 8)

Written and pushed before `strand_recoil_site_spread_probe.py` is run on any data. Issue: see the PR.
Owner choice 2026-12-29 ("Merge + both"): test the recoil term first, then the anisotropic site
spread as the backup. Both are scored against the recoil-free arm L1 of the wave-2 producer,
the same baseline as steps 4–7 (median |error| %: A 2–16 8.29, A 151–270 0.390, all 0.508).
Its signed heavy residual is about +6 MeV (over-bound), and roughly flat for A 57–239.

## Model ingredients (derived)

Strand-network operator `K = m² I + L` on the producer's FCC contact graph, the first A sites of
`build_fcc_shell_ordering`, with bonds at squared distance 2 and `m² = (q−1)²/q` at the
proton-pinned q₀. This is the same operator as step 7 (`QOU.Nuclear.StrandHarmonic`).

- **Recoil mode.** The uniform displacement is an exact eigenvector, `K·1 = m²·1`, on every graph
  (Lean `QOU.Nuclear.StrandHarmonic.energy_uniform`, sorry-free). The centre-of-mass harmonic
  therefore has frequency `m` at every A. Over three Cartesian components:
  - its zero-point energy is `(3/2) m` (reading R_full);
  - its kinetic half is `(3/4) m` (reading R_kin, the same convention as the oscillator's
    `−(3/4)ħω` in step 2).
  The term is `ΔB = −(reading) · E0`, applied at every A ≥ 2.
- **Site spread.** Per Cartesian component, `⟨x xᵀ⟩ = (ħ²/(2 M E0)) · K^{-1/2}`. For a bond (a,b)
  with unit direction ê and length d, the relative displacement `u` has per-component variance
  `σ_b² = (ħc)²/(2 M c² E0) · (G_aa + G_bb − 2 G_ab)`, where `G = K^{-1/2}` is computed by
  Denman–Beavers in arb. The bond factor is
  `f_b = ⟨exp(−(|d ê + u| − d)/λ)⟩`, `u ~ N(0, σ_b² I₃)`.
  It is evaluated exactly, by quadrature over the 3-D noncentral-chi (Rice) density of `r = |d ê + u|`.
  To second order, `f_b ≈ 1 + σ_b² (1/(2λ²) − 1/(dλ))`. The spread along the bond strengthens it
  (Jensen's inequality). The two transverse components lengthen it on average and weaken it. Which
  one wins is set by the sign of `d − 2λ`. The nucleus factor `f̄` is the mean of `f_b` over its
  bonds, and `ΔB = (f̄ − 1) · B_model`. This proxy rescales the producer's whole binding; the
  Coulomb part is included, which is stated rather than corrected.

## Named premises (none chosen against data; every combination is reported)

- Energy unit E0, the same three as step 7:
  - U1 `ħω_BM = 43.2266·A^{-1/3}` MeV;
  - U2 formal bond curvature, 27.73 MeV;
  - U3 `E_osc = m_e/(q−1)²`.
- Bond geometry, both corpus readings (PR 12349 and the shell thread). `d = (3/2) λ̄_π` with
  `λ̄_π = ħc/m_π±` (m_π is CAL-3), and the decay length λ in two readings:
  - B1 `λ = λ̄_π/2` (strand-pair range, `e^{−2r}`);
  - B2 `λ = λ̄_π` (single crossing strand, `e^{−r/λ̄_π}`).
- Inertia: M = mean CODATA nucleon mass 938.918 MeV; ħc = 197.3269804 MeV fm.

## Predictions

- **R1** `K·1 = m²·1` holds numerically for every A (exact rational Laplacian row sums are 0).
- **R2** R_full under U2 and under U3 brings the A 151–270 median below 0.390.
- **R3** Every recoil arm (2 readings × 3 units) raises the A 2–16 median above 8.29.
- **R4** No recoil arm meets target 5 (A 2–16 ≤ 8.29, A 151–270 < 0.390 and all < 0.508, together).
- **S1** Under B1 every bond factor satisfies `f_b > 1` (the spread strengthens bonds), for every A
  and every unit, because `d − 2λ = λ̄_π/2 > 0`.
- **S2** Under B2 every `f_b < 1`, because `d − 2λ = −λ̄_π/2 < 0`.
- **S3** No spread arm meets target 5.
- **S4** Under B2 with U2, the mean |ΔB| of the A 200–239 band is more than 1.5 times that of the
  A 57–99 band (volume-like). The residual it would have to cancel is flat (ratio 0.91).

A failed prediction is reported as failed. If an arm meets target 5, it is reported as a candidate
only: it has a premise choice, so it is not a derivation, and nothing is wired.
