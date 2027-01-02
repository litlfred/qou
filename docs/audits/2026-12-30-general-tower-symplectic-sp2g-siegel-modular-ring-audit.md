# General Tower Pillar T14: Symplectic Modular Groups `Sp(2g, 𝔽_2)` & Siegel Modular Form Rings (`g = 1..5`) — From `Δ_{12}` and Igusa `χ_{10}, χ_{12}` to the Unique `g = 4` Weight-`8` Schottky–Igusa Form `J_8`

- **Date:** 2026-12-30
- **Stage-`T2` Lean `v4.35.0` File:** [`folio/quantum-observable-universe/lean/QOU/BringsSurface/GeneralTowerSymplecticSp2gAndSiegelModularFormRingBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/GeneralTowerSymplecticSp2gAndSiegelModularFormRingBridge.lean)
- **Dual-Engine Certified Probe:** [`computations/standard_model/general_tower_symplectic_sp2g_siegel_ring_probe.py`](../../computations/standard_model/general_tower_symplectic_sp2g_siegel_ring_probe.py)
- **Witness Artifact:** [`computations/standard_model/general-tower-symplectic-sp2g-siegel-ring.witness.json`](../../computations/standard_model/general-tower-symplectic-sp2g-siegel-ring.witness.json)
- **Companion Pillar T1:** PR `#22129` (`schottkyCodim g = 1 ↔ g = 4`, `N_odd(4) = 120 = |S_5|`)
- **Epistemic Discipline:** Zero Standard Model assumptions up front; `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical quadrature calls, `0` AST floats, `0` raw JSON floats, division-free ring-only Stage-`T2` Lean proofs over arbitrary `[CommRing R]` / `ℕ` / `ℤ`.

---

## 1. Executive Summary

Following directly on General Tower Pillar T1 (`#22129`), Pillar T14 formalizes the **finite symplectic symmetry tower `Sp(2g, 𝔽_2)`** and **Siegel modular form ring tower (`g = 1..5`)**, culminating in a direct `130`-dps FLINT `acb` + `125`-dps mpmath certification of the unique genus-`4` weight-`8` Schottky–Igusa cusp form `J_8` across all `136` even theta characteristics of Bring's curve:

1. **Universal All-`g` Symplectic Orbit–Stabilizer Lock (`sp2g_orbit_stabilizer_even_and_odd_all_g`, `sp2g_exact_order_ladder_g1_to_g5`):**
   - Proves for **ALL `g ≥ 1`** that
     $$|\mathrm{Sp}(2g, \mathbb{F}_2)| \;=\; 2^{g^2} \prod_{k=1}^g (2^{2k} - 1) \;=\; N_{\mathrm{even}}(g)\, |O^+(2g, \mathbb{F}_2)| \;=\; N_{\mathrm{odd}}(g)\, |O^-(2g, \mathbb{F}_2)|,$$
     linking the finite symplectic modular group directly to `#22129`'s even/odd theta spin-structure counts `N_even(g) = 2^{g-1}(2^g + 1)` and `N_odd(g) = 2^{g-1}(2^g - 1)`.
   - Certifies every exact order across `g = 1..5`: accidental isomorphisms `Sp(2, 𝔽_2) ≅ S_3` (`6`) and `Sp(4, 𝔽_2) ≅ S_6` (`720`), the `28` bitangents of a genus-3 plane quartic (`1,451,520 = 28 · 51,840`, `|O^-(6,2)| = |W(E_6)|`), Bring's genus-`4` exact `|S_5| = 120` divisibility (`47,377,612,800 = 120 · 394,813,440 = 136 · 348,364,800`), and `g = 5` (`24,815,256,521,932,800`).
2. **Siegel Modular Ring Hilbert Series (`g = 1, 2, 3, 4`) & Unique Weight-`8` Schottky–Igusa Form `J_8` (`siegel_ring_hilbert_series_g1_g2_g3`, `schottky_igusa_j8_obstruction_and_witt_lattice_transfer`):**
   - Proves exact cleared polynomial Hilbert-series identities for `SL(2, ℤ)` (`1 / ((1 - t^4)(1 - t^6))`, first cusp form `Δ_{12}` at weight `12`) and `Sp(4, ℤ)` even-weight Igusa ring (`1 / ((1 - t^4)(1 - t^6)(1 - t^{10})(1 - t^{12}))`, cusp forms `χ_{10}, χ_{12}`), plus `g = 3` hyperelliptic discriminant `χ_{18}` (`2 · 18 = 36 = N_even(3)`).
   - Proves the cleared genus-`4` Schottky–Igusa uniform-amplitude obstruction: if all `N` even theta nulls shared a common 8th power `c ≠ 0`, `2^{10} J_8 = 16 S_{16} - S_8^2 = N(16 - N) c^2 = -16,320 c^2 < 0` at `N = 136`, proving constructively that `J_8 = 0` on `M_4` requires genuine non-trivial complex phase cancellations among the `136` theta nulls.
   - Proves the exact Witt (1941) / Igusa (1981) 16-dimensional even unimodular lattice separation transfer: `Θ_{E_8 ⊕ E_8}^{(g)} = Θ_{D_{16}^+}^{(g)}` for `g = 1, 2, 3` (`dim M_8 = 1`), whereas **`g = 4` (`dim M_8 = 2`)** is UNIQUELY the first genus where they separate (`Θ_{E_8 ⊕ E_8}^{(4)} - Θ_{D_{16}^+}^{(4)} = c_4 J_8`), yet they coincide identically on Bring's curve and the entire genus-4 Torelli locus `M_4` because `J_8|_{M_4} = 0`.
3. **Direct `130/125`-dps 136-Characteristic Bring Certification (`J_8(Ω_Bring) = 0` vs `J_8(Ω_nonJac) ≠ 0`):**
   - Computing all `136` even Riemann theta nulls via the exact 16-term Hadamard 1D-Jacobi factorization of Bring's period matrix `Ω_Bring = (-1/2 + i Im τ_0) M` (Cardano + AGM `j(τ_A) = -121945/32`, error `≤ 2.24 × 10⁻¹²⁴`):
     - **On Bring's curve (`Ω_Bring ∈ M_4 ⊂ H_4`):** `|S_8| = 342.793874526...`, **`|J_8|_rel ≤ 2.47 × 10⁻¹²⁴` (FLINT certified ball)** and **`1.38 × 10⁻¹²⁴` (mpmath)** — verifying exact Schottky–Igusa vanishing to `124` decimal digits!
     - **Off `M_4` on the non-Jacobian `S_5`-symmetric Siegel matrix `Ω_nonJac = (-1/2 + 2 i Im τ_0) M ∈ H_4 \ M_4`:** `|S_8| = 17.5162258180...`, **`|J_8| = 0.000184297106415...` (`rel = 6.15 × 10⁻⁴ > 0`)** — confirming `J_8` non-trivially separates Bring's Jacobian from the surrounding 10-dimensional Siegel upper half-space `H_4`!

---

## 2. Finite Symplectic & Siegel Modular Form Tower (`g = 1..5`)

| Genus `g` | `|Sp(2g, 𝔽_2)|` | `(N_even, N_odd)` | `(|O^+(2g, 2)|, |O^-(2g, 2)|)` | Siegel Modular Ring & Minimal Discriminant / Cusp Form |
|---|---|---|---|---|
| `1` | `6 = |S_3|` | `(3, 1)` | `(2, 6)` | `ℂ[E_4, E_6]`, `1/((1-t^4)(1-t^6))`; minimal cusp form `Δ_{12}` (`|Δ_{12}(τ_A)| = 2.228 × 10⁻⁴`) |
| `2` | `720 = |S_6|` | `(10, 6)` | `(72, 120 = |S_5|)` | Even Igusa ring `ℂ[ψ_4, ψ_6, χ_{10}, χ_{12}]`; `χ_{10} = 0` cuts out reducible `E_1 × E_2` |
| `3` | `1,451,520` | `(36, 28)` | `(40,320 = 8!, 51,840 = |W(E_6)|)` | Hyperelliptic discriminant `χ_{18}` (weight `18 = N_even(3)/2`; vanishes iff `C ∈ H_3`) |
| **`4` (Bring)** | **`47,377,612,800`** | **`(136, 120 = |S_5|)`** | **`(348,364,800, 394,813,440)`** | **Unique weight-`8` Schottky–Igusa cusp form `J_8` (`|J_8(Ω_Bring)|_rel ≤ 2.47 × 10⁻¹²⁴`, separates `E_8⊕E_8` vs `D_{16}^+`)** |
| `5` | `24,815,256,521,932,800` | `(528, 496)` | `(46,998,591,897,600, 50,030,759,116,800)` | Schottky codimension `3` in `H_5`; analytic ideal generators honestly quarantined |

---

## 3. Honest Epistemic Quarantine (`fake_retirements = 0`)

- **Proved in pure Stage-`T2` Lean `v4.35.0`:** Universal all-`g` Orbit–Stabilizer factorization for `Sp(2g, 𝔽_2)` and `O^±(2g, 𝔽_2)`; exact `g = 1..5` order ladder; cleared `g = 1, 2` Siegel Hilbert-series identities; `g = 3` weight-`18` relation; `g = 4` Schottky–Igusa uniform-amplitude obstruction (`-16,320 c^2 < 0`); and the Witt–Igusa `E_8 ⊕ E_8` vs `D_{16}^+` transfer identity.
- **Honestly Quarantined Analytic Results:** Igusa's (1981) analytic proof that `J_8` vanishes identically across the full 9-dimensional Torelli locus `M_4` (verified here directly at Bring's curve to `2.47 × 10⁻¹²⁴` vs non-zero off `M_4`) and the explicit higher-genus `g ≥ 5` Schottky ideal generators (Tsuyumine 1986; Grushevsky 2012) remain analytic/transcendental theorems (`fake_retirements = 0`).

---

## 4. Verification Summary

- **Lean `v4.35.0`** (`-DautoImplicit=false -DwarningAsError=true`, `/tmp/qou-mathlib-v435` `LEAN_PATH`): `EXIT 0`.
- **Lean best-practices lint** (`--fail-on minor`): `critical=0, major=0, minor=0`.
- **Forbidden tokens** (`Lean` + `Audit MD`): `0` hits.
- **Nonexact-compute audit** (`Python` + `Lean`): `{}` and `{}`.
- **AST float literals**: `0`, **Ruff**: `All checks passed!`.
- **Dual-engine `130/125/85`-dps parity**: `10/10` exact SymPy identities (`allZero=True`), `6/6` witness assertions passed, `maxRelDiff = 1.34 × 10⁻¹²¹`, `maxFlintRelRad = 3.82 × 10⁻¹²³`, `|J_8(Ω_Bring)|_rel ≤ 2.47 × 10⁻¹²⁴` (FLINT) / `1.38 × 10⁻¹²⁴` (mpmath), `0` numerical quadrature calls, `0` raw JSON floats.

---

## Literature

1. **Schottky, F. (1888).** *Zur Theorie der Abel'schen Functionen von vier Variabeln*, J. Reine Angew. Math. **102**, 304–352. (First explicit genus-4 Schottky relation in Siegel upper half-space `H_4`.)
2. **Witt, E. (1941).** *Eine Identität zwischen Modulformen zweiten Grades*, Abh. Math. Sem. Hansischen Univ. **14**, 323–337. (Proves `Θ_{E_8 ⊕ E_8}^{(g)} = Θ_{D_{16}^+}^{(g)}` for `g ≤ 2` and initiates the 16D unimodular lattice theta-series separation problem.)
3. **Igusa, J.-I. (1962, 1967).** *On Siegel modular forms of genus two*, Amer. J. Math. **84**, 175–200 (1962); **86**, 392–412 (1964); *Modular forms and projective invariants*, Amer. J. Math. **89**, 817–855 (1967). (Determines the complete `Sp(4, ℤ)` ring `ℂ[ψ_4, ψ_6, χ_{10}, χ_{12}]` and the `g = 3` hyperelliptic discriminant `χ_{18}`.)
4. **Igusa, J.-I. (1981).** *Schottky's invariant and quadratic forms*, in *E. B. Christoffel*, Birkhäuser, pp. 352–362. (Proves the genus-4 weight-8 Schottky–Igusa form `J_8 = 2^{-10}(2^4 S_{16} - S_8^2)` is proportional to `Θ_{E_8 ⊕ E_8}^{(4)} - Θ_{D_{16}^+}^{(4)}` and cuts out the Torelli locus `M_4` inside `H_4`.)
5. **Mumford, D. (1983).** *Tata Lectures on Theta I & II*, Progress in Mathematics **28 / 43**, Birkhäuser. (Symplectic `Sp(2g, 𝔽_2)` action on quadratic forms and theta characteristics.)
6. **Tsuyumine, S. (1986).** *On Siegel modular forms of degree three*, Amer. J. Math. **108**, 755–862. (Generators of the genus-3 Siegel modular form ring and `χ_{18}`.)
7. **Grushevsky, S. (2012).** *The Schottky problem*, in *Current Developments in Algebraic Geometry*, MSRI Publications **59**, 129–164 (`arXiv:1009.0369`). (Modern survey of the Schottky ideal for `g ≥ 4` and `J_8`.)
8. **Braden, H. W. & Northover, T. P. (2012).** *Bring's Curve: its Period Matrix and the Vector of Riemann Constants*, SIGMA **8**, 065 (`arXiv:1203.1128`; local library entry `sigma12-065`).
9. **Companion Pillar T1 (PR `#22129`).** *General-QOU Dual Surface Tower Period Matrices, Calibration-Channel Count `2g`, Theta-Characteristic & Schottky Exhaustion* (`docs/audits/2026-12-30-general-tower-period-calibrations-theta-schottky-audit.md`).
