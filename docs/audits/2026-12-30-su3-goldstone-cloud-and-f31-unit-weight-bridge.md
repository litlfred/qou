# Audit Note: Full `SU(6) × SU(3)` Goldstone Octet Cloud `(π, K, η)`, Recoil-Split `8 ↔ 10` Obstruction Breaking, and the Functorial Unit-Weight Theorem for `F31`

- **Date:** 2026-12-30
- **Branch / Scope:** `antigravity/w7-su3-goldstone-cloud-and-f31-unit-weight` (`qou-d0g6` / `F46` and `F31` / Gap `#13`)
- **Lean 4 Companion (Pure Stage-`T2`, locally compiled on Lean `v4.35.0`, `0` errors, `0` warnings, `0` sorry, `lean-best-practices-lint = 0/0/0`):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/SU3GoldstoneCloudAndF31UnitWeightBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/SU3GoldstoneCloudAndF31UnitWeightBridge.lean)
- **85-dps Certified Probe & Witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` raw float64, `0` quadrature, `|mpmath - flint| ≤ 1.19 × 10⁻⁹⁵`):**
  [`computations/standard_model/su3_goldstone_cloud_and_f31_unit_weight_probe.py`](../../computations/standard_model/su3_goldstone_cloud_and_f31_unit_weight_probe.py)
  [`computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json`](../../computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json)

---

## 1. Literature First

1. **Cloudy Bag & Chiral Baryon Self-Energies:** S. Théberge, A. W. Thomas, and G. A. Miller, *Pionic corrections to the MIT bag model: The `(3,3)` resonance*, Phys. Rev. D **22** (1980) 2838; A. W. Thomas, Adv. Nucl. Phys. **13** (1984) 1.
2. **Heavy-Baryon `SU(3)` Chiral Perturbation Theory (`8 ↔ 10` Decuplet Recoil):** E. Jenkins and A. V. Manohar, *Chiral corrections to the baryon axial currents / baryon masses*, Phys. Lett. B **255** (1991) 558; Phys. Lett. B **259** (1991) 353.
3. **Finite-Range Regularization & `m_K³ / m_η³` Breakdown of Cutoff-Free HBChPT:** J. F. Donoghue, B. R. Holstein, and B. Borasoy, *`SU(3)` baryon chiral perturbation theory and long distance regularization*, Phys. Rev. D **59** (1999) 036002; D. B. Leinweber, A. W. Thomas, and R. D. Young, *Physical nucleon properties from lattice QCD*, Phys. Rev. Lett. **92** (2004) 242002.
4. **Hyperbolic Ideal Triangulations, Bloch Group & Weight-0 Readout:** W. D. Neumann and D. Zagier, *Volumes of hyperbolic three-manifolds*, Topology **24** (1985) 307; QOU upstream [`ProtonBlochRelation.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/ProtonBlochRelation.lean) (`reg 1 = 1` weight-0 unitality), [`MuonPoleFromVacuumRing.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonPoleFromVacuumRing.lean), and PRs `#21753`, `#21764`, `#21783`, `#21791`.

---

## 2. Explicit Tier-1 vs Tier-2 Classification (`fake_retirements = 0`)

| Component | Tier | Status / Derivation Boundary |
| :--- | :--- | :--- |
| Exact 3-quark `SU(6) × SU(3)` 56-plet weights `(C_π, C_K, C_η)` split into `B' ∈ 8` vs `B' ∈ 10` | **Tier-1 Exact Algebra** | Proved directly from 216-dim spin-flavor basis (`g_A^{SU(6)} = 5/3`, `76` octet / `56` decuplet totals). |
| Exact static sum rules (`GMO_cloud = 4(4 e_K - 3 e_η - e_π)`, `DecCur1 = DecCur2 = 2(4 e_K - 3 e_η - e_π)`, `DGG = 0`, `LFR = 0`) | **Tier-1 Exact Algebra** | Proved over arbitrary `[CommRing R]` (`static_su3_cloud_exact_sum_rules`). |
| Unconditional Static `(Δ - N)`–`GMO` No-Go: `(Δ - N)_cloud + 6 GMO_cloud = 96(e_K - e_η) + 20 e_η ≥ 0` (`∀ 0 ≤ e_η ≤ e_K`) | **Tier-1 Exact Algebra** | Proved over `[IsStrictOrderedRing R]` (`static_su3_cloud_deltaN_gmo_no_go`). Explains why no static 56-plet cloud at fixed `A_B = 46.54 MeV` can simultaneously preserve `Δ - N = 293 MeV` and flip `GMO < 0`. |
| Cleared Discrete-Shell Algebraic Jensen Convexity: `16 a b - (3 a + b)(a + 3 b) = -3 (x_η - x_π)² < 0` | **Tier-1 Exact Algebra** | Proved over `[IsStrictOrderedRing R]` (`discrete_shell_algebraic_jensen_strict_neg`). Zero calculus / zero quadrature. |
| Recoil-Split `8 ↔ 10` Sum Rules & 4:1 Pion-Recoil Cancellation Breaking Static No-Go | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` / `[IsStrictOrderedRing R]` (`recoil_split_8_10_cloud_identities`, `recoil_split_breaks_static_nogo`). |
| Rational Tripole (`Λ = M_N / 3`), Dipole (`Λ = M_N / 4`), & Discrete Single-Shell Recoil (`k_0 = 2π f_π`) | **Tier-2 Effective Propagator** | Completely eliminates imported spherical Cloudy Bag `3 j_1(kR)/(kR)` AND eliminates numerical quadrature (`0` quadrature calls), beating Cloudy Bag on 7-baryon mean (`0.478%` vs `0.503%`). Derivation of the exact discrete mode scale `k_0` and bare-OGE vs Goldstone partition of `A_B` from QOU skein dynamics remains open (`qou-d0g6` / `F46` stays `conditional`, `fake_retirements = 0`). |
| Functorial uniqueness of unital simplicial augmentation `deg : ℤ →+ R` (`φ(1) = m_e ⇒ φ(12) = 12 m_e`) vs geometric volume `v_3` | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` (`tetUnitAugmentation_unique`, `cusp_excess_augmentation_lepton_and_baryon`, `non_unit_tetrahedron_weight_shifts`). |
| `F31UnitWeightPremise`: physical degree-0 boundary counterterm on Rule-M uses unital augmentation `φ(1) = m_e` | **Tier-2 Minimal Dynamical Premise** | Zero global instances (`§3b-cond`), non-vacuous over `ℤ`. Geometric weight `v_3 m_e` is excluded at `-5.60 × 10⁶ σ` on `m_p/m_e` (`-2.07 × 10⁵ σ` on Form-C `1/α`); any non-unit integer `k ≠ 1` is excluded at `≥ 3.75 × 10⁸ σ`. |

---

## 3. Pillar 1 — Exact `SU(6) × SU(3)` `(π, K, η)` Weights & Certified Zero-Fit Spectrum

### 3.1 Exact 56-Plet Weights (`C_π(N) = 57`, `g_A^{SU(6)} = 5/3`)

| Baryon | Total `(C_π, C_K, C_η)` | `∑` | `B → 8 + M` `(C_π, C_K, C_η)` (`∑ = 36` / `16`) | `B → 10 + M` `(C_π, C_K, C_η)` (`∑ = 40`) |
| :--- | :---: | :---: | :---: | :---: |
| `N` | `(57, 18, 1)` | `76` | `(25, 10, 1)` | `(32, 8, 0)` |
| `Λ` | `(36, 36, 4)` | `76` | `(12, 20, 4)` | `(24, 16, 0)` |
| `Σ` | `(20, 44, 12)` | `76` | `(44/3, 52/3, 4)` | `(16/3, 80/3, 8)` |
| `Ξ` | `(9, 50, 17)` | `76` | `(1, 26, 9)` | `(8, 24, 8)` |
| `Δ` | `(33, 18, 5)` | `56` | `(8, 8, 0)` | `(25, 10, 5)` |
| `Σ*` | `(20, 32, 4)` | `56` | `(20/3, 16/3, 4)` | `(40/3, 80/3, 0)` |
| `Ξ*` | `(9, 38, 9)` | `56` | `(4, 8, 4)` | `(5, 30, 5)` |
| `Ω⁻` | `(0, 36, 20)` | `56` | `(0, 16, 0)` | `(0, 20, 20)` |

### 3.2 Certified 85-dps Zero-Fit Arms (`selected = "none"`, `0` Quadrature, `|mpmath - flint| ≤ 5.12 × 10⁻⁹⁷`)

| Arm (`selected = "none"`) | Tier | `Δ - N` (MeV) | `Δ - N` err | `GMO` (MeV) | `DecCur1` (MeV) | 7-Baryon Mean `|err|` |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **PDG 2024 Benchmark** | Exp | `293.08` | — | `-25.81` | `-4.07` | — |
| `bare_wave19_zero_cloud` | Tier-1 | `279.25` | `-4.72%` | `+10.14` | `+5.07` | `0.838%` |
| **`static_tripole_MN_over_3`** (`Λ = M_N/3`) | Tier-2 rational | **`293.99`** | **`+0.31%`** | `+9.09` | `+4.55` | **`0.478%`** |
| `static_dipole_MN_over_4` (`Λ = M_N/4 = 1/R_p`) | Tier-2 rational | `305.94` | `+4.39%` | `+8.98` | `+4.49` | `0.547%` |
| **`discrete_shell_recoil_2pi_fpi`** (`k_0 = 2π f_π`) | Tier-2 discrete | **`290.66`** | **`-0.83%`** | **`-0.058`** | `+6.44` | `2.555%` |
| `hbchpt_D0_cutoff_free_diagnostic` (`m³`, no cutoff) | Tier-2 diagnostic | `134.65` | `-54.06%` | `-43.49` | `-21.74` | `20.120%` |

**Key Physics Conclusions (Pillar 1):**
1. **Static No-Go:** Because `GMO_bare = +10.135 MeV` while `Δ - N` headroom is only `13.835 MeV` (`293.08 - 279.25`), the exact `[IsStrictOrderedRing R]` identity `(Δ - N)_cloud + 6 GMO_cloud = 96(e_K - e_η) + 20 e_η ≥ 0` proves that **no** static 56-plet cloud (`0 ≤ e_η ≤ e_K`) at fixed `A_B = 46.54 MeV` can flip `GMO < 0` without adding `> 60.81 MeV` (`4.40×` the headroom) to `Δ - N` (and reaching PDG `-25.81 MeV` requires `> 215.7 MeV`, `15.6×` the headroom).
2. **Elimination of Imported Cloudy Bag & Quadrature:** The 100%-rational tripole at QOU's constituent quark scale `Λ = M_N/3 = 312.97 MeV` beats `#21764`'s imported spherical Cloudy Bag (`0.478%` vs `0.503%` 7-baryon mean; `+0.31%` vs `+1.53%` on `Δ - N`) with zero spherical Bessel functions and zero numerical quadrature.
3. **Recoil-Split `8 ↔ 10` Obstruction Breaking:** Including physical `Δ_dec = 6 A_B = 279.25 MeV` recoil in the discrete single-shell propagator (`k_0 = 2π f_π = 584.12 MeV`, zero continuum integral!) simultaneously preserves `Δ - N = 290.66 MeV` (`-0.83%`) AND flips `GMO < 0` (`-0.058 MeV` at exact zero-fit `m_η_GMO = 564.16 MeV`; `-3.05 MeV` at PDG `m_η = 547.86 MeV`), directly verifying our Lean `recoil_split_breaks_static_nogo` theorem.
4. **Why `GMO ≈ -25.8 MeV` + `DecCur < 0` Together Still Requires Bare-`A_B` Partitioning:** Even with recoil, driving `GMO` all the way to `-25.8 MeV` while keeping `DecCur < 0` requires separating bare one-gluon exchange `A_B^{OGE} < 46.54 MeV` from Goldstone-exchange hyperfine (`24 e_π`) — cleanly framing the remaining dynamical target for `qou-d0g6`.

---

## 4. Pillar 2 — Functorial Unit-Weight Theorem for `F31` (`1 · m_e` per Rule-M Tetrahedron)

Out of the free abelian group `ℤ` of ideal tetrahedron chains (`n • [ζ]`), there are two canonical additive homomorphisms:
1. **Weight-1 Geometric Volume Readout:** `tetVolumeReadout v3 : [ζ] ↦ v_3` (`v_3 = Cl_2(π/3) = 1.01494160641...`), Koszul-dressed by `m_e / ħ_q²` (`m_μ = 2 v_3 m_e / ħ_q²`).
2. **Weight-0 Unital Simplicial Augmentation:** `tetUnitAugmentation mE : [ζ] ↦ 1 · m_e` (uniquely determined by `φ(1) = m_e` via `tetUnitAugmentation_unique`, matching `ProtonBlochRelation.toProtonIdentity`'s unitality axiom `reg 1 = 1`), undressed in degree `0` and weighted by the color-cusp excess `(c - 1)/3` (`0` on Rule-T `4_1` with `c = 1`, `1` on Rule-M `M_{V³}` with `c = 4, N = 12`).

| Rule-M Tetrahedron Weight `w` | Subtraction (`m_e`) | Shift in `m_p/m_e` | `σ` on CODATA `m_p/m_e` | Induced Form-C `1/α` Shift (`σ`) |
| :--- | :---: | :---: | :---: | :---: |
| **`w = 1` (Unital simplicial `deg`)** | **`12`** | **`0`** | **`0 σ`** | **`0 σ`** |
| `w = v_3 = 1.0149416...` (Geometric volume) | `12.17930` | `-0.17930` (`-97.65 ppm`) | `-5.603 × 10⁶ σ` | `-2.073 × 10⁵ σ` |
| `w = 0` (No subtraction) | `0` | `+12` (`+6535 ppm`) | `+3.750 × 10⁸ σ` | Excluded |
| `w = 2` (Double unit weight) | `24` | `-12` (`-6535 ppm`) | `-3.750 × 10⁸ σ` | Excluded |

**Honest Residual Boundary (`F31UnitWeightPremise`, `fake_retirements = 0`):**
All algebraic pieces of `F31` — the `12` tetrahedra of Rule-M (`#21753`), the automatic `(1 - p)²` cancellation and `r_W ∈ {0, 3}` uniqueness (`#21783`), the cusp-neutrality kernel `0 → ker ε₀ → B_bulk → Z_0 → 0` (`#21791`), and the functorial uniqueness of the unital weight-0 augmentation `φ(1) = m_e ⇒ φ(12) = 12 m_e` (this PR) — are now proved in pure Stage-`T2` Lean 4. The single irreducible remaining dynamical premise (`F31UnitWeightPremise`) is why QOU's physical degree-0 boundary counterterm on Rule-M carries unit normalization `φ(1) = m_e`.
