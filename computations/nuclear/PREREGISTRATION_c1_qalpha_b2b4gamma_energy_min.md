# Preregistration: C1, `Q_α` energy minimisation over `(β₂, β₄, γ)` for `180 ≤ A ≤ 209` emitters and daughters (`qou-9t44`)

- **Date (UTC):** 2026-12-10
- **Branch:** `claude/c1-qalpha-b2b4gamma-min-2026-12-10`
- **Bean:** `qou-9t44`
- **Owner cards (verbatim):** *"C1 + C2 nuclear arms (Recommended)"* (2026-12-10); *"Yes, derived E_def (Recommended)"* (2026-12-10): minimise a new derived deformation energy `E_def(β₂, β₄, γ)` = surface cost + Coulomb gain from arm_4's own coefficients (no new constants; Bohr–Wheeler form) − Strutinsky shell correction from the producer's own Nilsson levels, with the γ terms fixed here before the first run.
- **Built on:** production arm_4, `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py` → `lipkin-nogami-shared-core-qbeta-qalpha.witness.json`, arm `arm_4_combined_ln_shared_hf_pauli_y1` (`Q_α` 1,051 median 18.436 %, 150–209 band 24.169 %).
- **Library (committed with this file, run only after it):** `computations/nuclear/triaxial_nilsson_strutinsky.py`.
- **Producer (authored after this commit):** `computations/nuclear/c1_qalpha_b2b4gamma_energy_min_probe.py` → `c1-qalpha-b2b4gamma-energy-min.witness.json`.
- **Anti-fit:** `NO FITTING, EXCEPT CAL-1/2/3`. `fitted_parameters = 0`, `selected = "none"`. Working precision 95 dps, output 85 dps, no float64. AME2020 enters only at the comparison, after every prediction is fixed.

## 0. Why this is not a re-run (earlier arms)

| Earlier arm | What it did | Result |
|---|---|---|
| `PREREGISTRATION_shared_alpha_octupole_and_gm_spin_qbeta.md` arm_3 | added a **geometric** polar-FCC `β₄^FCC` (Y₄₀ moment of the FCC valence cluster) | `Q_α` 22.855 → 22.711 % |
| #13355 (w9a2) `PREREGISTRATION_surface_symmetry_skin_and_alpha_quartet.md` | Strutinsky `k² = 4` harmonic damping of the **shell table** at the geometric `θ₂²` | table damping only |
| arm_4 (production) | `β₂`, `β₄` read from the geometric FCC-cluster inertia profile; `db_def = +(y20/2) c₂ β₂² + …` is a net virial gain at that geometric shape | no energy is minimised |

None of these minimises an energy. In arm_4 the binding grows monotonically with `β₂` (the `db_def` term), so arm_4's own functional has no minimum to find. C1 therefore introduces a variational deformation energy and minimises it. This is new.

## 1. The deformation energy (fixed here)

For a nucleus `(Z, N)`, `A = Z + N`, with arm_4's own quantities `ħω₀^BM(A) = hw_bm_pref · A^(-1/3)`, `E_s = a_surf_tfcg · A^(2/3)`, `E_C = ec_single_yukawa(Z, A, r0_pi_fm)` (the Y1 Coulomb of arm_4), `c₂ = max(0, (2/5) E_s − (1/5) E_C)`, `c₄ = max(0, E_s − (5/27) E_C)` (arm_4's `c2_bw`, `c4_bw`):

```
E_def(β₂, β₄, γ) = c₂ (5/4π) β₂² + c₄ (9/4π) β₄²
                 + ħω₀(A) Σ_{τ∈{p,n}} [ δe(M_τ; β₂, β₄, γ) − δe(M_τ; 0, 0, 0) ],     M_p = Z, M_n = N.
```

- **Liquid drop (Bohr–Wheeler).** Quadratic order in `α_λμ`, with `Σ_μ |α₂μ|² = (5/4π) β₂²` and `α₄₀² = (9/4π) β₄²`. At this order the drop is γ-independent. The cubic `α³ cos 3γ` term is **omitted** (stated truncation). Its size is of order `(4/105)(E_s + E_C) α³`, a few hundred keV at `β₂ = 0.3`. A later arm may add it. It is not added after seeing the result.
- **Single-particle spectrum.** Arm_4's Mayer–Jensen centroids `e₀ = ½ twice_nilsson_centroid(1, C_K(q₀)/ħω, 11/500, (N, l, aligned))`, the same unit formula arm_4 uses for its 30 subshells, extended to the **full shells `N = 0..12`**. The `N = 13` re-run is the truncation diagnostic (§4).
- **Deformation coupling (the γ terms).** Inside each `(l, j)` subshell, the single-j projection of the stretched deformed-oscillator coupling is
  `h_def = −4 (N + 3/2) [ β₂ (cos γ Y₂₀ + (sin γ/√2)(Y₂₂ + Y₂₋₂)) + β₄ Y₄₀ ]`.
  The factor `4 (N + 3/2)` is arm_4's own `q_split_unit` normalisation. At `γ = 0, β₄ = 0` the diagonal is `√(5/4π)(N + 3/2) β₂ (3K² − j(j+1))/(j(j+1))`, the trace-zero part of arm_4's `(3(2K)² − 4Ω²)/(4Ω² − 1)` law. Matrix elements come from Wigner–Eckart with exact Racah 3j symbols. **γ enters only through the triaxial `Y₂±₂` coupling.** The hexadecapole is axial only (`Y₄₀`; the `Y₄₂` and `Y₄₄` components are omitted). There is no `ΔN` or `Δj` mixing. Each time-reversal block (`m = ½, −3/2, 5/2, …`) is diagonalised exactly (`mp.eigsy`). Each eigenvalue is one Kramers doublet. The same spectrum is used for protons and neutrons, as in arm_4.
- **Strutinsky.** `δe(M) = Σ_occ e − Ẽ` in units of `ħω₀`, with Gaussian width `γ_s = 1 ħω₀` (arm_4's own smoothing width in its LN table) and curvature order `p = 2` (Brack et al. 1972). Closed forms (`x = (λ̃ − e_k)/γ_s`): `ñ_k = ½(1 + erf x) + x e^{−x²}/(2√π)` and `Ẽ = Σ 2[e_k ñ_k + γ_s e^{−x²}(x²/2 − 1/4)/√π]`. The smoothed Fermi level `λ̃` is found with 14 dyadic steps (cold start only), 5 tangent steps at 30 digits and 3 tangent steps at 95 digits. These are fixed counts with no root-finder call. Odd `M` singly occupies the last doublet.

Because everything except the drop is in units of `ħω₀(A)`, one table `δe(M; grid point)` serves every nucleus.

## 2. Grid and minimisation rule (fixed)

- `β₂ ∈ {0.00, 0.05, 0.10, 0.15, 0.20, 0.25, 0.30, 0.35}`
- `γ ∈ {0°, 20°, 40°, 60°}` (`γ = 60°` is the oblate axis; with `β₂ ≥ 0` this covers prolate, triaxial and oblate)
- `β₄ ∈ {−0.08, −0.04, 0.00, 0.04, 0.08, 0.12}`
- At `β₂ = 0`, only `γ = 0°` is evaluated (γ is undefined there). That gives `(1 + 7·4)·6 = 174` grid points.
- `β* = argmin E_def` over the grid. Ties (within `10⁻⁶⁰` MeV) go to the smaller `β₂`, then the smaller `|β₄|`, then the smaller `γ`. `E_def(β*) ≤ E_def(0) = 0` by construction.
- **Scope (owner card).** The set `S` holds the arm_4 emitters with `180 ≤ A ≤ 209` (277 of the 1,051) and their α-daughters `(Z − 2, N − 2)`: 333 nuclides, `M ∈ [70, 127]`, 53 distinct particle numbers. Outside `S` every arm_4 value is unchanged. A full-range arm is a separate later preregistration.

## 3. Arms (`selected = "none"`, both reported)

For `(Z, N) ∈ S`, with arm_4's shell table `sh(m) = sh_tbl_skew4[m]`, geometric `θ₂²`, `sh_d = (sh(Z)+sh(N)) e^{−θ₂²}` and `db_def` (its `β₂`, `β₄` terms):

| Arm | Binding of `(Z, N) ∈ S` |
|---|---|
| `arm_4_production_reference` | arm_4 unchanged (recomputed in the same run, must equal the production witness to 10⁻⁶⁰) |
| `arm_c1a_table_sph_plus_nilsson_strutinsky_def` | `B_arm4 − sh_d − db_def + (sh(Z)+sh(N)) − E_def(β*)`: arm_4's spherical shell table is kept as the `β = 0` shell energy, and the Nilsson–Strutinsky change plus the drop cost replace the geometric damping and virial gain |
| `arm_c1b_full_nilsson_strutinsky_shell` | `B_arm4 − sh_d − db_def − ħω₀ Σ_τ δe(M_τ; β*) − E_LD(β*)`: the Nilsson–Strutinsky shell energy replaces the table at every shape, with the same `β*` |

In both arms, the `θ₂²` that damps the Pauli blocking and the odd-odd GM shift is replaced by `θ*² = (β₂*/β₂⁰)²` with `β₂⁰ = √(4π/5) A^(−1/3)` (arm_4's own `b2_0`). Octupole, pairing, symmetry, Coulomb and the TFSD `ΔB_e` are unchanged. `Q_α = B(Z−2,N−2) + B(⁴He) − B(Z,N) + ΔB_e^TFSD(Z)`, as in arm_4. `Q_β⁻` uses arm_4's direct isobaric operator, which does not read `bmap`, so it is **unchanged by construction**. That is reported, not re-scored.

## 4. Outputs (witness)

- Per arm: `Q_α` median % on all 1,051, on `A ≥ 150`, 150–209 and **180–209**; signed median `Q_pred − Q_AME` (MeV) on 180–209 and 150–209; 180–209 by parent class (ee, odd-A, oo); binding 2,548 median %.
- Per nuclide in `S`: `β₂*, β₄*, γ*`, `E_def(β*)`, `δe_p(0)`, `δe_n(0)`, `δe_p(β*)`, `δe_n(β*)`.
- Diagnostics: the number of `S` nuclides with `β*` on the grid boundary (`β₂* = 0.35`, `β₄* ∈ {−0.08, 0.12}`); `max |δe(N_max = 12) − δe(N_max = 13)|` at the spherical point and at `(0.25, 20°, 0.04)` over the 53 `M`; the unit checks (Wigner–Eckart diagonal equals the closed form; spectrum at `(β, 60°, 0)` equals that at `(−β, 0°, 0)`; trace of `h_def` over each subshell is 0).

## 5. Expected outcome and what refutes it (written before any run)

- **Expected.** Mid-shell `Pt–Hg–Pb–Po` and `W–Os` nuclei with `N ≈ 100–116` get `β₂* ≈ 0.15–0.30`. Magic and near-magic nuclei (`N = 126`, `Z = 82` with few valence nucleons) stay at or near `β* = 0`. The 180–209 band's signed shortfall (≈ −1 MeV in arm_4) shrinks, because daughters closer to mid-shell gain more deformation energy than their parents. Estimate only: the band median falls by a few points. The all-emitter median moves less, because only 277 of 1,051 emitters change.
- **Refuted (reported as a negative result, not tuned) if:** (i) the 180–209 median in arm_c1a is not below arm_4's; or (ii) more than half of the deformed `S` nuclides sit on a grid boundary (runaway, meaning the quadratic drop does not hold the shape); or (iii) the `N_max` truncation diagnostic exceeds 1 keV.
- Either way, nothing is promoted. The production row and headline stay arm_4 until the owner rules on the card *"promote to production?"*.

## 6. Literature

Strutinsky 1967/1968 (shell correction); Brack, Damgaard, Jensen, Pauli, Strutinsky, Wong, Rev. Mod. Phys. 44 (1972) 320 (curvature correction, Nilsson–Strutinsky with `β₄`); Bengtsson & Ragnarsson, Nucl. Phys. A 436 (1985) 14 (triaxial `γ` in the modified oscillator); Möller, Nix, Myers, Swiatecki, ADNDT 59 (1995) 185 (FRDM ground-state `β₂, β₄`); Bohr & Mottelson vol. II (1975), App. 6A (Bohr–Wheeler surface and Coulomb deformation energies); Nilsson, Dan. Mat. Fys. Medd. 29 no. 16 (1955).
