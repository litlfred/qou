# Audit: Coupled Koszul Mapping-Cone Bridge for `qou-d0g5` (`MuonKoszulEtaDressingPremise`) & Strict Tier-1 vs. Tier-2 Electroweak Boson Mass Audit (`M_W`, `M_Z`, `M_W/M_Z`, `m_H`) (2026-12-30)

- **Lean 4 Module:** [`QOU.MassTheory.KoszulCuspTorusAndElectroweakBosonMassBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/KoszulCuspTorusAndElectroweakBosonMassBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`, pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, compiled cleanly on Lean `v4.35.0`, `0` errors, `0` warnings, `0` `sorry`, standard axioms only—with `coupled_koszul_mapping_cone_cancellation`, `qpoch_sq_koszul_tail_factor`, and `habiroTerm_eq_alternating_modSq` depending strictly on `[propext, Quot.sound]`).
- **Certified Probe:** [`computations/standard_model/koszul_cusp_torus_and_ew_boson_masses_probe.py`](../../computations/standard_model/koszul_cusp_torus_and_ew_boson_masses_probe.py) (`120-dps flint.arb` + `115-dps mpmath` + exact SymPy, `85-dps` witness output, max dual-engine discrepancy **`1.74 × 10⁻¹¹⁴`**, max Arb relative radius **`1.52 × 10⁻¹¹⁷`**, `5/5` pure mathematical assertions passed, `0` measurement-based gates, `nonexact-compute-audit`: `{}` on both Python and Lean).
- **Witness Artifact:** [`computations/standard_model/koszul-cusp-torus-and-ew-boson-masses.witness.json`](../../computations/standard_model/koszul-cusp-torus-and-ew-boson-masses.witness.json) (strict 2-step witness commits so `scriptCommitSha == commitSha`, `0` raw JSON floats).
- **Governance:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`. Protected files (`intro-named-choices.md`, `scripts/named-choices-baseline.json`, `tools/qou-substrate/python/qou_substrate/constants.py`, `ACCURACY.md`) untouched.

---

## 1. Target 1 — Coupled Koszul Mapping-Cone Characterization & Obstructions for `qou-d0g5` (`MuonKoszulEtaDressingPremise`)

Inspired by Worker 7's coupled Koszul mapping-cone cancellation on Proton `− 12` (`PR #21783`), we test pairing QOU's 2-letter quantum-plane Koszul resolution (`0 → A(-2) → A(-1)² → A → R → 0`, Euler factor `(1 - p)²`) with the infinite-mode $4_1$ cusp-torus Fock/Euler complex (`P_1(p) = ∏_{n ≥ 1}(1 - p^n) = p^{-1/24} η(p)`) and Habiro's cyclotomic expansion $J_{4_1}(q) = \sum_{n \ge 0} (q; q)_n (q^{-1}; q^{-1})_n$:

1. **Two Sharp Algebraic Obstructions (Proved Over `[CommRing R]`):**
   - **Direct Fock-replacement blow-up (`qpoch_sq_koszul_tail_factor`, `fock_replacement_amplification`):** Because $(p; p)_N^2 = (1 - p)^2 \cdot P_{\ge 2, N}(p)^2$ with $P_{\ge 2}(q_0^{-1}) = 1.1197 \times 10^{-5} < 10^{-4}$, replacing the 2-letter Koszul denominator $(1 - p)^2$ multiplicatively by the full two-boson Fock determinant $P_1(p)^2$ amplifies $m_\mu/m_e$ by $P_{\ge 2}(q_0^{-1})^{-2} = \mathbf{7.976 \times 10^9}$ (catastrophic `> 10⁸×` blow-up proved in Lean).
   - **Habiro real-`q` divergence (`habiroTerm_eq_alternating_modSq`, `habiroModSq_strict_growth_step`, `habiro_first_term_exact`):** For $q = u^2 > 1$, $u \cdot ui = 1$, every Habiro summand obeys $H_n(q) = (-1)^n \prod_{k=1}^n (u^k - ui^k)^2$: it strictly alternates in sign (`(-1)^n H_n > 0`), starts at $H_1(q_0) = -q_0 \hbar_q^2 = -0.010897$ (`51,600×` too large), reaches a minimum magnitude at $n = 9$ (`4.29 × 10⁻⁷`), and **diverges super-exponentially** for all $n \ge 10$ (`u^{10} - ui^{10} > 1`), obstructing finite Habiro partial sums at real $q_0 > 1$.
2. **Exact Coupled Koszul Mapping-Cone Cancellation & Homological Parity Dichotomy (`coupled_koszul_mapping_cone_cancellation`, `mapping_cone_parity_sign_dichotomy`):**
   - Pairing the 2-letter Koszul resolution (`M_bare = K_bare + R_0`, `2 • s M_bare = s² M_bare + K_bare`) with the even-degree augmentation short exact sequence $0 \to M_{\mathrm{phys}} \to M_{\mathrm{bare}} \to M_{\mathrm{inst}} \to 0$ (`M_bare = M_phys + M_inst` in $K_0$, where $M_{\mathrm{phys}} \subseteq M_{\mathrm{bare}}$ is the physical submodule and the cusp-torus quotient carries Euler trace $m(M_{\mathrm{inst}}) = E_\hbar \cdot m(M_{\mathrm{phys}})$) **automatically cancels `(1 - p)²`** and forces:
     $$(1 - p)^2 \bigl((1 + E_\hbar)\,m(M_{\mathrm{phys}})\bigr) = m(R_0) \;\Longleftrightarrow\; (1 + E_\hbar)\,m(M_{\mathrm{phys}}) = m(M_{\mathrm{bare}})$$
     with **exact unit coefficient `S_inst = 1`** (`+9.49σ → +0.0186σ`).
   - Homological parity cleanly fixes the sign: even-degree augmentation (`d = 0`, physical submodule) gives **screening** (`m_phys < m_bare`, **`+0.0186σ`**), whereas odd-degree shifted mapping cone (`d = 1`, `(1 - E_ħ) m_anti = m_bare`) gives **anti-screening** (`m_anti > m_bare`, **`+18.97σ` excluded**), with exact cleared separation `(1 - E²)(m_anti - m_scr) = 2 E m_bare`.
3. **Exact Uniqueness Theorem (`koszul_eta_dressing_uniqueness`):**
   - Under cleared Dedekind $S$-duality (`sτ · η_p = s2π · η_dual`), discrete measure (`sτ · J = sħ`), and coherent $4_1$ two-saddle torsion (`r3 · E_0 = 2 · η_dual`), the dressing coefficient $\lambda$ in $\lambda \cdot \eta_p = E_0 \cdot J$ is **uniquely** forced to `s2π · r3 · λ = 2 · sħ` ($\lambda = \sqrt{2\hbar_q/(\pi\sqrt{3})}$; any two solutions satisfy $\lambda_1 = \lambda_2$).
   - **Honest open boundary (`fake_retirements = 0`):** Constructing the explicit graded module quotient map $M_{\mathrm{bare}} \twoheadrightarrow M_{\mathrm{inst}}$ whose Euler trace equals the coherent non-oscillatory envelope $E_\hbar$ remains isolated in the zero-instance `§3b-cond` class `CuspTorusKoszulChannelCouplingAxiom`.

---

## 2. Target 2 — Electroweak Boson Mass Audit (`M_W`, `M_Z`, `M_W/M_Z`, `m_H`)

### Root-Cause Discovery on `main`'s `-166.9 MeV` (`-12.55σ`) `M_W` Gap
Inspecting `n12_electroweak_torus_link_and_mw_probe.py`, `electroweak_precision_mw_and_zwidth_bridge_probe.py`, and `weinberg-two-stage-chiral-threshold.witness.json` uncovered a major stale-input propagation bug:
- `weinberg-two-stage-chiral-threshold` computed `M_Z = 91.056542 GeV` (**`-131.46 MeV` = `-65.7σ` below PDG `91.1880 ± 0.0020 GeV`**) using the old hybrid $\alpha^{-1}(M_Z) = 128.505$ and a stale 1-step Sirlin $\Delta r = 0.034049$.
- By our Lean-proved Sirlin finite-difference law (`sirlin_mz_sensitivity_identity`, `sirlin_mw_strict_mono_in_mz`), $\partial M_W / \partial M_Z = c_W^3 / (2 c_W^2 - 1) = \mathbf{1.23673}$, so that stale `-131.46 MeV` deficit in `M_Z` induced **`-162.58 MeV`** (`97.4%`!) of `n12`'s `-166.94 MeV` (`-12.55σ`) `M_W` residual!
- Evaluating `n12`'s exact Stage 4a $\Delta r$ with `#21747` custodial $v_{\mathrm{weak}} = 246.219644\;\mathrm{GeV}$ (`-0.117σ`) and `#21767` Arm B zero-fit $\Delta\alpha_{\mathrm{had}}^{(5)} = 0.0276253$ ($\hat{\alpha}_{\overline{\mathrm{MS}}}^{-1}(M_Z) = 127.95332$, `+0.26σ`) at PDG $M_Z = 91.1880\;\mathrm{GeV}$ immediately gives **`M_W = 80.365988 GeV` (`-3.21 MeV`, `-0.242σ` PDG / `+0.374σ` ex-CDF — a `52×` collapse from `-12.55σ`!)**.

### Zero-PDG Self-Consistent `(M_W, M_Z)` Closure (Strict Tier-1 vs. Tier-2 Separation, `selected = "none"`)
- **Tier-1 (Pure QOU Algebra, zero QFT loops):** Custodial $v_{\mathrm{weak}} = 246.219644\;\mathrm{GeV}$ (`-0.117σ`), Form-C $\alpha_0^{-1} = 137.035999174$ (`-0.157σ`), tree Plancherel $m_{\mathrm{Pl}} = [3]_{q_0} v_{\mathrm{weak}}/6 = 124.903376\;\mathrm{GeV}$ (`-2.70σ`, proved `m_Pl > v/2` via `[3]_q = 3 + h^2`), and Bring–Goldstone 1-loop $m_H = 125.192988\;\mathrm{GeV}$ (**`-0.064σ`** vs PDG `125.20 ± 0.11 GeV`).
- **Tier-2 (Strictly labeled SM radiative bridge, ZERO PDG `M_Z` input):** Solving the self-consistent fixed point for `(M_W, M_Z)` with exact 1-loop PV + 2L/3L QCD + vdBH $\Delta\hat{\rho}(\mu = M_Z) \approx 0.010416$ and Stage 4a $\Delta r \approx 0.03620$ across QOU's own zero-fit $\sin^2\hat{\theta}_W(M_Z)$ arms and BOTH `1 + Δρ̂` (linear) and `(1 - Δρ̂)⁻¹` (resummed, strictly ordered `W_lin < W_res`, `Z_lin < Z_res` by `self_consistent_rho_scheme_ordering`):

| Zero-Fit QOU Arm (ZERO PDG `M_Z` Input!) | Scheme | $M_W$ (GeV) | $M_W$ Pull (PDG / ex-CDF) | $M_Z$ (GeV) | $M_Z$ Diff (PDG) | $M_W/M_Z$ (Pull) |
|---|---|---:|---:|---:|---:|---:|
| Stale `main` (`weinberg-two-stage` + `n12`) | stale 1-step | `80.2023` | `-12.55σ` / `-9.86σ` | `91.0565` | `-131.5 MeV` (`-65.7σ`) | `0.881207` (`-1.02σ`) |
| **F5 DGG (`0.231250`) + `#21747` + `#21767B`** | **linear `1 + Δρ̂`** | **`80.3710`** | **`+0.14σ` / `+0.69σ`** | **`91.1920`** | **`+4.01 MeV` (`+2.00σ`)** | **`0.881339` (`-0.13σ`)** |
| **LR Doublet `k_H=15` (`0.231280`) + `#21747` + `#21767B`** | **linear `1 + Δρ̂`** | **`80.3658`** | **`-0.26σ` / `+0.36σ`** | **`91.1878`** | **`-0.17 MeV` (`-0.08σ`)** | **`0.881321` (`-0.25σ`)** |
| **LR Bidoublet `k_H=5` (`0.231242`) + `#21747` + `#21767B`** | **linear `1 + Δρ̂`** | **`80.3724`** | **`+0.24σ` / `+0.77σ`** | **`91.1931`** | **`+5.07 MeV` (`+2.54σ`)** | **`0.881343` (`-0.10σ`)** |
| F5 DGG (`0.231250`) + `#21747` + `#21767B` | resummed `(1-Δρ̂)⁻¹` | `80.3855` | `+1.23σ` / `+1.59σ` | `91.2035` | `+15.51 MeV` (`+7.75σ`) | `0.881386` (`+0.20σ`) |
| LR Doublet `k_H=15` (`0.231280`) + `#21747` + `#21767B` | resummed `(1-Δρ̂)⁻¹` | `80.3803` | `+0.83σ` / `+1.27σ` | `91.1993` | `+11.33 MeV` (`+5.67σ`) | `0.881369` (`+0.08σ`) |
| Fixed PDG $M_Z = 91.1880$ + `#21747` + `#21767B` | Stage 4a $\Delta r$ | **`80.3660`** | **`-0.24σ` / `+0.37σ`** | *(input)* | *(0)* | `0.881322` (`-0.24σ`) |

The `O(Δρ̂²) ≈ 1.08 × 10⁻⁴` spread between `1 + Δρ̂` and `(1 - Δρ̂)⁻¹` (`14.5 MeV` on $M_W$, `11.5 MeV` on $M_Z$) faithfully quantifies the uncomputed finite-$m_H$ 2-loop EW $\Delta\hat{\rho}$ scheme budget (`selected = "none"`), with `ElectroweakRadiativeBosonBridgePremise` cleanly marking the Tier-1 / Tier-2 boundary.
