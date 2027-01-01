# Audit & Preregistration: General-Tower Pillar T8 — Hadamard–Huygens Sharp Propagation, `p`-Form Hodge Self-Duality, Conformal Tracelessness, & `d`-Dimensional Planck Blackbody Law (`d = 1..7`)

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-t8-huygens-hodge-pform-blackbody-2026-12-30`
- **Mission:** General-Tower Pillar **T8** (Owner directive: *"Yes do general tower"*) — Exhaustive dimension-agnostic analysis across spatial dimensions `d = 1, 2, 3, 4, 5, 6, 7` (`D = d + 1` spacetime, ZERO `3+1D` assumptions up front) of:
  1. **Hadamard–Huygens sharp light-cone signal propagation** (`Odd d ∧ 3 ≤ d`) vs distortion-free undifferentiated pulse (`k(d) = (d - 3)/2 = 0 ↔ d = 3`),
  2. **`p`-form gauge fields (`A_p`, `F_{p+1}`, `⋆F_{p+1}`), electric–magnetic Hodge self-duality (`d = 2p + 1`), & classical stress-energy conformal tracelessness (`T^μ_μ = 0 ↔ d = 2p + 1`)**,
  3. **`d`-dimensional Planck blackbody radiation (`u_d ∝ T^{d+1}`, `d P_d = u_d`, `d T s_d = (d + 1) u_d`), Wien frequency-vs-wavelength peak separation (`x_ν(d) < x_λ(d) = x_ν(d + 2)`), and `d`-dimensional relativistic Fermi–Dirac vs Bose–Einstein ratios (`(2^d - 1)/2^d` energy, `(2^{d-1} - 1)/2^{d-1}` number)**!
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.

## Literature

Prior work in the repository and published mathematical-physics literature checked before derivation:

1. **Corpus & Landed Repository Sources (`origin/main`):**
   - `QOU/StandardModel/PlanckBlackbodyWienAndRelativisticStatisticsBridge.lean` (`#22009`): `d = 3` blackbody Stefan–Boltzmann `π²/60`, Wien `x_ν = 2.82144` vs `x_λ = 4.96511`, and `7/8` / `3/4` relativistic statistics — generalized here across all `d = 1..7`.
   - `QOU/Foundations/GenericChannelSpaceDimensionAndN18PullbackBridge.lean` (`#22107`): incremental `d = 1..5 → N = d + 2` spatial-channel ladder.

2. **External Published Mathematical & Physical Literature:**
   - J. Hadamard, *Lectures on Cauchy's Problem in Linear Partial Differential Equations* (Yale University Press, 1923) (sharp Huygens principle in odd spatial dimensions `d ≥ 3` vs interior wake tails in `d = 1` and even `d`).
   - R. Courant and D. Hilbert, *Methods of Mathematical Physics, Vol. II* (Wiley, 1962), Ch. VI (explicit retarded Green's functions `∂_t^{(d-3)/2} [δ(ct - r)/r]` for odd `d ≥ 3` and `(c²t² - r²)^{-(d-1)/2}` for even `d`).
   - B. S. DeWitt and R. W. Brehme, *Radiation damping in a gravitational field*, Ann. Phys. **9**, 220 (1960) (curvature-induced interior tails in curved 4D spacetime).
   - W. V. D. Hodge, *The Theory and Applications of Harmonic Integrals* (Cambridge, 1941); P. A. M. Dirac, Proc. R. Soc. A **133**, 60 (1931) (Hodge star duality `⋆ : Ω^{p+1} → Ω^{d-p}` and electric–magnetic duality).
   - M. Henneaux and C. Teitelboim, *p-Form Electrodynamics*, Found. Phys. **16**, 593 (1986) (`p`-form gauge fields, `C(d - 1, p)` transverse polarizations, self-dual `p`-forms in `D = 2(p + 1)`).
   - P. T. Landsberg and A. De Vos, *The Stefan–Boltzmann constant in n-dimensional space*, J. Phys. A **22**, 1073 (1989); T. R. Cardoso and A. S. de Castro, Rev. Bras. Ens. Fis. **27**, 559 (2005); V. Cardoso, O. J. C. Dias, and L. Gualtieri, *The impact of ADD extra dimensions on blackbody radiation*, Int. J. Mod. Phys. D **17**, 505 (2008) (`u_d ∝ T^{d+1}` and `σ_d` radiative coefficients).
   - M. Tegmark, *On the dimensionality of spacetime*, Class. Quant. Grav. **14**, L69 (1997).
   - BIPM, *The International System of Units (SI)* (9th ed., 2019): exact `(h, c, k_B)`.

## Exact Stage-`T2` Lean Companion & Preregistered Theorems

Companion Lean 4 file: [`GeneralTowerHuygensHodgeDualityPFormAndBlackbodyBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerHuygensHodgeDualityPFormAndBlackbodyBridge.lean) (registered in `QOU.lean`, pure `ℕ` / `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, fully kernel-checked Stage-`T2`).

1. **§1 Hadamard–Huygens Sharp Propagation & Distortion-Free Uniqueness (`d = 1..7`):**
   - `huygens_sharp_and_distortion_free_unique_d3`: proves `(huygensSharp d ∧ huygensKernelOrder d = 0) ↔ d = 3`, plus concrete classification across `d = 1..7` (`False` for `1, 2, 4, 6`; `True` with kernel derivative orders `0, 1, 2` for `3, 5, 7`).
2. **§2 Complete `p`-Form Gauge Field, Hodge Self-Duality, & Conformal Tracelessness (`D = d + 1`):**
   - `pform_pascal_hodge_self_duality_and_maxwell_d3`: proves Pascal identity `C(d, p) + C(d, p + 1) = C(d + 1, p + 1)`, exact Hodge self-duality `d - p = p + 1 ↔ d = 2p + 1`, exact electric–magnetic equality `n_E(2p + 1, p) = n_B(2p + 1, p)`, **Maxwell `p = 1` uniqueness `n_E(d, 1) = n_B(d, 1) ↔ d = 3`**, and self-dual tower `(p, d, D, n_E=n_B, n_pol) = (1,3,4,3,2), (2,5,6,10,6), (3,7,8,35,20)`.
   - `pform_stress_energy_conformal_tracelessness`: proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that `2 (p + 1) T_trace = (2 p + 1 - d) F²` vanishes (for `F² > 0`) IF AND ONLY IF `d = 2 p + 1` (Maxwell `p = 1` conformal invariance iff `d = 3`).
3. **§3 Exact `d`-Dimensional Planck Blackbody Thermodynamics, Wien Peak Separation, & Fermi–Bose Statistics:**
   - `d_dim_blackbody_eos_and_entropy`: proves `d P = u` and `d T s = (d + 1) u` for all `d : ℕ`, plus `d`-dimensional relativistic Fermi–Bose energy `2^d u_F = (2^d - 1) u_B` and number `2^{d-1} n_F = (2^{d-1} - 1) n_B` ratios and strict fermion entropy-per-particle excess `s_F/n_F > s_B/n_B` for all `d ≥ 2`.
   - `d_dim_wien_frequency_wavelength_separation`: proves from cleared Wien equations `(x_ν - d) e^{x_ν} + d = 0` and `(x_λ - (d + 2)) e^{x_λ} + (d + 2) = 0` (for `d ≥ 2`, `e^{x_ν} > 1`, `e^{x_λ} > 1`) that `x_ν < d` and `d + 1 < x_λ` (provided `e^{x_λ} > d + 2`), proving strictly `x_ν(d) < x_λ(d)` in EVERY dimension!
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premise (`fake_retirements = 0`):**
   - `HadamardFlatVsCurvedTailPremise`: explicitly separates flat-space Hadamard sharp Huygens propagation from curved-spacetime DeWitt–Brehme interior wake tails.

## Certified 160/150-dps Dual-Engine Results (`5/5` Assertions, `2.255e-150` Parity)

- **Dual-Engine Parity (`FLINT arb 160 dps` vs `mpmath 150 dps`):** max relative difference **`2.25451 × 10⁻¹⁵⁰`** across `47` quantities (`0` quadrature calls, `0` AST float literals, `0` raw JSON floats).
- **Exact `d = 3` Stefan–Boltzmann Lock:** General-tower `σ_d` at `d = 3` recovers SI 2019 `σ_SB = π² k_B⁴ / (60 ℏ³ c²) = 5.670374419 × 10⁻⁸ W m⁻² K⁻⁴` to **`0e-159`** relative error; Wien shift `x_λ(d) = x_ν(d + 2)` verified to **`0e-153`**.
- **General-Tower `d = 1..7` Master Table (Huygens, Maxwell `p = 1` Hodge/Conformal, & Planck Blackbody):**

| `d` | `D` | Huygens Sharp (`k`) | Maxwell `(n_E, n_B, n_pol)` | Conformal `T^μ_μ = 0`? | Self-Dual `p` | `u_d ∝` | `σ_d` (`SI`) | `x_ν(d)` | `x_λ(d)` | `u_F/u_B` | `s_B/(k_B n_B)` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `1` | `2` | No (step wake) | `(1, 0, 0)` | No (`+2`) | — | `T²` | `4.7322e-13` | `0` | `2.82144` | `1/2` | — |
| `2` | `3` | No (even wake) | `(2, 1, 1)` | No (`+1`) | — | `T³` | `9.6140e-11` | `1.59362` | `3.92069` | `3/4` | `2.19229` |
| **`3`** | **`4`** | **Yes (`k = 0`, distortion-free!)** | **`(3, 3, 2)`** | **YES (`0`)** | **`p = 1` (`F_2`)** | **`T⁴`** | **`5.6704e-8`** | **`2.82144`** | **`4.96511`** | **`7/8`** | **`3.60157`** |
| `4` | `5` | No (even wake) | `(4, 6, 3)` | No (`-1`) | — | `T⁵` | `3.0206e-5` | `3.92069` | `5.98490` | `15/16` | `4.79029` |
| `5` | `6` | Yes (`k = 1`, `δ'`) | `(5, 10, 4)` | No (`-2`) | `p = 2` (`F_3`, `6` pol) | `T⁶` | `1.6178e-2` | `4.96511` | `6.99358` | `31/32` | `5.88668` |
| `6` | `7` | No (even wake) | `(6, 15, 5)` | No (`-3`) | — | `T⁷` | `8.9157` | `5.98490` | `7.99731` | `63/64` | `6.93812` |
| `7` | `8` | Yes (`k = 2`, `δ''`) | `(7, 21, 6)` | No (`-4`) | `p = 3` (`F_4`, `20` pol) | `T⁸` | `5.0886e+3` | `6.99358` | `8.99889` | `127/128` | `7.96611` |
