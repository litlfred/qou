# Audit: Coupled `(V, W)` Koszul Bicomplex, Degree-0 Augmentation-Kernel Mechanism & Conserved-Sum Reformulation for the Proton `−12` (`F31` / Gap `#13`)

- **Date:** 2026-12-30
- **Branch:** `antigravity/w7-proton-12-koszul-exact-sequence`
- **Epistemic Tier:** **100% Tier-1 exact closed-form QOU algebra & homological `K_0` exact sequences** (zero continuum EFT models, zero fitted parameters, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`).
- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/MassTheory/ProtonTwelveKoszulAugmentationBridge.lean` (**locally compiled 100% green on Lean `v4.35.0` against Mathlib**, `0` `sorry`, `0` custom axioms, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0` global instances, `lean-best-practices-lint`: `critical=0, major=0, minor=0`).
- **Certified Probe & Witness:**
  - `computations/standard_model/proton_twelve_koszul_augmentation_bridge_probe.py` (`WORK_DPS = 100`, `OUT_DPS = 85`, `FLINT_PREC_BITS = 384`, max FLINT diff `1.38 × 10^{-94}`, zero float64, zero quadrature)
  - `computations/standard_model/proton-twelve-koszul-augmentation-bridge.witness.json`

---

## 1. Literature First

1. **Artin–Schelter Regular Koszul Algebras & Quantum-Plane Resolutions:**
   - M. Artin and W. F. Schelter, *Graded algebras of global dimension 3*, Adv. Math. **66** (1987) 171; A. Polishchuk and L. Positselski, *Quadratic Algebras*, AMS University Lecture Series **37** (2005) (2-letter quantum-plane Koszul resolution `0 → A(-2) → A(-1)² → A → R → 0`, Hilbert series `1/(1 - p)²`, and augmentation ideal `0 → A_+ → A → R → 0`).
2. **Hyperbolic Mapping-Torus Canonical Triangulations & Covering Ratios:**
   - D. Futer, E. Kalfagianni, and J. S. Purcell, *Cusp areas of Farey manifolds and applications to knot theory*, IMRN (2010), arXiv:0808.2716 (§2.3: Rule-M 4-punctured-sphere bundle vs Rule-T once-punctured-torus bundle covering ratio `2`).
   - F. Guéritaud (with appendix by D. Futer), *On canonical triangulations of once-punctured torus bundles and two-bridge link complements*, Geom. Topol. **10** (2006) 1239 (`12` canonical regular ideal tetrahedra on `M_{V³}`, `2` on `4_1 = T_V`).
3. **Kuperberg `A_2` Spiders & Upstream QOU Corpus Modules:**
   - G. Kuperberg, *Spiders for rank 2 Lie algebras*, Commun. Math. Phys. **180** (1996) 109.
   - Upstream QOU Lean modules: `MuonPoleFromVacuumRing.lean` (`(1 - p)² m(A) = m(R)`), `ProtonConstantNoGo.lean` (no rule with `G(0) = 0` yields `-12 m_e`), `KuperbergA2FrobeniusProtonTwelveBridge.lean` (`2 θ_{A_2}(1) = -12`), `ProtonTwelveAndMuonGapTopDownBridge.lean`, and PR `#21753` (FKP `SL₂(𝔽₂)`-invariant subgroup uniqueness & canonical `12` tetrahedra).

---

## 2. Four Exact Tier-1 Answers to Gap `#13` / `F31` (Proved in Lean `v4.35.0`)

### 2.1 Why Subtractive (`− 12`, Never `+ 12`) & the Conserved-Sum Reformulation
Extending `MuonPoleFromVacuumRing.lean` directly to a degree-0 augmentation kernel `0 → P → B_bulk → Z_0 → 0` (`B_bulk = P + Z_0` in `K_0`, with `Z_0 = N • R_e` carrying `m(Z_0) = N m_e`):
- **`proton_subtractive_offset_of_augmentation_kernel`** proves that additivity forces **subtraction** (`m(P) = m(B_bulk) - N m_e`), immediately revealing the **conserved-sum reformulation**:
  $$m_p + 12\,m_e \;=\; 2\,F_{\mathrm{Bor}}(q_0)\,m_\mu^{\mathrm{bare}} \;=\; 1848.152673426\,m_e,$$
  and per canonical ideal tetrahedron of `M_{V³}` (`Vol(M_{V³}) = 12 v_3 = 3 Vol_M(V)`, pure-braid period `3`):
  $$m_{\mathrm{tet}} + m_e \;=\; \frac{v_3 F_{\mathrm{Bor}}(q_0)}{3\,\hbar_q^2}\,m_e \;=\; \frac{F_{\mathrm{Bor}}(q_0)}{6}\,m_\mu^{\mathrm{bare}} \;=\; 154.0127227855\,m_e \quad (m_{\mathrm{tet}} = 153.0127227855\,m_e).$$
- Thus **`m_p + 12 m_e`** (NOT `m_p` alone) is the freely Koszul-dressed bulk mass `m(B_bulk)`, while `m_p = m(P)` is the physical augmentation-kernel mass (`P = ker(ε_0)`), strictly honoring `ProtonConstantNoGo.rule_at_zero` (`m(P)|_{ι=0} = -12 m_e`).

### 2.2 Coupled `(V, W)` Koszul Bicomplex: Why `P_V(p) = (1 - p)²` Cancels Identically Out of `12`
For a coupled `(V, W)` Koszul bicomplex linking the `V`-sector lepton (`P_V(p) m_L = m_{R,L}`) and the `(V, W)`-sector baryon (`P_V(p) m_B + C_{V,W}(p) m_e = m_{R,B}`):
- **`coupled_vw_mapping_cone_automatic_divisibility`:** Applying the `V`-Koszul Euler operator `K_V(x) = x - 2 • s(x) + s²(x)` (`m(K_V(x)) = (1 - p)² m(x)`) to the mapping cone `K_V(B) = K_V(P) + K_V(Z_{V,W})` AUTOMATICALLY makes the cross-syzygy term divisible by `P_V(p) = (1 - p)²`:
  $$C_{V,W}(p) \;=\; m(K_V(Z_{V,W})) \;=\; N_{V,W}\,(1 - p)^2\,m_e \quad\Longrightarrow\quad \frac{C_{V,W}(p)}{P_V(p)} = N_{V,W}\,m_e \text{ (pure } q_0\text{-independent integer!)}.$$
- **`coupled_koszul_cross_sector_divisibility`:** Eliminating `P_V(p)` between the `V`-lepton and `(V, W)`-baryon sectors yields the general cross-sector relation `P_V (m_B + N_{V,W} m_e) = P_V (ρ_{B/L} m_L)` (`m_p = 2 F_Bor m_μ - 12 m_e`).
- **`coupled_koszul_remainder_pole_obstruction`:** If `C_{V,W}(p) = N_0 P_V(p) + R_rem` with ANY nonzero remainder `R_rem ≠ 0`, a pure `q`-independent offset is **algebraically impossible** (leaving an uncancelled double pole `-R_rem m_e / ħ_q²`; at `R_rem = 1`, Form-C `1/α` fails by **`-1.17 × 10^8 σ`**!).

### 2.3 Exact `q_0`-Independence Rigidity (`degree_zero_iff_q_independent_hilbert_sum`)
For ANY nonnegatively graded finite-length boundary module `Z` with graded ranks `c : Fin (d + 1) → R` (`c_i ≥ 0`) and `p = q_0⁻¹ > 0`:
$$\sum_{i=0}^{d} c_i p^i = c_0 \quad\Longleftrightarrow\quad \forall i \ne 0,\; c_i = 0.$$
Hence `q_0`-independence of `−12 m_e` is **strictly equivalent** to `Z_0` being concentrated purely in degree `0` (`A_+ · Z_0 = 0`). Even a **single** degree-1 excitation (`c = 12 + p`) shifts Form-C `1/α` by **`-1.04 × 10^6 σ`**.

### 2.4 General `(r_V, r_W)` Cross-Syzygy Uniqueness Selecting `r_W ∈ {0, 3}` (`(0, 12)` on Leptons vs Baryons)
Comparing the 2-fold cover mixed `V ⊗ W` relation count `N_cov = 2 r_V r_W` with the middle-degree exterior cross-syzygy `Λ¹ V ⊗ (Λ¹ W ⊕ Λ² W)` count `N_ext = r_V C(r_W + 1, 2)` yields the exact factorization (`coupled_vw_rank_uniqueness_zero_or_three`):
$$2 N_{\mathrm{ext}}(r_V, r_W) - 2 N_{\mathrm{cov}}(r_V, r_W) \;=\; r_V r_W (r_W + 1) - 4 r_V r_W \;=\; r_V r_W (r_W - 3).$$
For `r_V > 0`, **`N_cov = N_ext` holds IF AND ONLY IF `r_W = 0` (colourless leptons: `N_{V,W} = 0`) OR `r_W = 3` (`SU(3)` baryons: `N_{V,W} = 12` at `r_V = 2`)** — matching BOTH the unified cusp-excess tetrahedron count `N_sub = ((c - 1)/3) N_tet` (`0` on `4_1` & all higher-genus leptons; `12` on `M_{V³}`) and `2 |S_3| = -2 θ_{A_2}(1) = 12`!

| `r_V` | `r_W` | Sector | `N_cov = 2 r_V r_W` | `N_ext = r_V C(r_W+1, 2)` | `N_ext - N_cov` | Exact Match? |
|---|---|---|---|---|---|---|
| `2` | **`0`** | **Colourless lepton (`4_1` muon, electron, all `T_{R^{2g-3}L}`)** | **`0`** | **`0`** | **`0`** | **Yes (`0`)** |
| `2` | `1` | 1-colour toy | `4` | `2` | `-2` | No |
| `2` | `2` | `SU(2)` 2-colour toy | `8` | `6` | `-2` | No |
| `2` | **`3`** | **`SU(3)` baryon (`M_{V³}` proton)** | **`12`** | **`12`** | **`0`** | **Yes (`12`)** |
| `2` | `4` | `SU(4)` 4-colour toy | `16` | `20` | `+4` | No |

---

## 3. Verified 85-dps Form-C `1/α` Exclusion Ledger (vs CODATA 2022 `137.035999177(21)`)

| Offset Hypothesis | `c(q*)` | Form-C `1/α(q*)` | Shift vs CODATA (ppb) | Pull (`σ`) |
|---|---|---|---|---|
| **`c = 12` (Coupled `(V, W)` deg-0 kernel `C_{V,W} = 12 (1 - p)²`)** | **`12.0000`** | **`137.0359991737`** | **`-0.024 ppb`** | **`-0.16σ`** |
| `c = 11` (`N_tet - 1`) | `11.0000` | `137.0603017302` | `+177,344 ppb` | `+1.16 × 10^6 σ` |
| `c = 13` (`N_tet + 1`) | `13.0000` | `137.0117242147` | `-177,143 ppb` | `-1.16 × 10^6 σ` |
| `c = 12 + p` (1 deg-1 excitation in `Z`) | `12.9009` | `137.0141276782` | `-159,604 ppb` | `-1.04 × 10^6 σ` |
| `c = 12 (1 + p)` (deg-1 shifted `Z_0`) | `22.8140` | `136.7749433512` | `-1,905,016 ppb` | `-1.24 × 10^7 σ` |
| `c = 0` (Full free `B_bulk`, no kernel) | `0.0000` | `137.3294650140` | `+2,141,524 ppb` | `+1.40 × 10^7 σ` |
| `c = -12` (Additive `+12 m_e`) | `-12.0000` | `137.6269886313` | `+4,312,658 ppb` | `+2.81 × 10^7 σ` |
| `c = 12 + 1/ħ²` (Non-divisible `R_rem = 1` pole) | `118.9926` | `134.5860742124` | `-17,877,966 ppb` | `-1.17 × 10^8 σ` |
| `c = 2 |θ_{A_2}(q)|` (`q`-deformed Kuperberg) | `12.2411` | `137.0301432430` | `-42,733 ppb` | `-2.79 × 10^5 σ` |
| `c = 2 s_{(1^3)}(q)` (`q`-deformed Frobenius Schur) | `8.9493` | `137.1102257472` | `+541,657 ppb` | `+3.53 × 10^6 σ` |

- **Rule-T Muon Protection Check:** If the muon (`4_1`, `c = 1` cusp, `N_tet = 2`) received `-2 m_e` instead of `0`, `m_μ/m_e` would shift from `206.7683` to `204.7683` (`-4.35 × 10^5 σ` vs CODATA 2022 `206.7682827(46)`).

---

## 4. Honest Boundary & Zero Fake Retirements

- **What IS proved (Tier-1, locally compiled Lean `v4.35.0`):** Given the single mass-free homological premise `ProtonKoszulAugmentationPremise` (zero global instances) — that the physical proton sits in the coupled `(V, W)` degree-0 augmentation kernel `0 → P → B_bulk → Z_0 → 0` (equivalently `K_V(B_bulk) = K_V(P) + K_V(Z_0)`) with `Z_0 = 12 • R_e` — **all four puzzles** (subtractive sign `−`, unit weight `m_e`, exact `q_0`-independence via automatic `(1 - p)²` cancellation, and `(0, 12)` separation of leptons from `SU(3)` baryons via `r_W ∈ {0, 3}`) follow as pure algebraic theorems.
- **What REMAINS OPEN (`F31` NOT falsely retired, `fake_retirements = 0`):** Deriving from substrate dynamics *why* the physical baryon state sits in the augmentation kernel `ker(ε_0)` (rather than the full free module `B_bulk`) and *why* each of the `12` `(V, W)` cross-syzygy / Rule-M tetrahedron boundary units carries exactly `1 m_e` remains an honestly isolated open workitem.
- **Verification:** Local Lean `v4.35.0` compile **0 errors, 0 warnings**; `lean-best-practices-lint`: **`critical=0, major=0, minor=0`**; SymPy exact audit: **`0`** defects across 11 identities; 384-bit FLINT cross-check: max `|diff| = 1.38 × 10^{-94}`; AST zero-float64 audit: `0` violations.
