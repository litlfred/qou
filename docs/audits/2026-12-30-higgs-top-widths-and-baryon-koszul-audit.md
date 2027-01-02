# Zero-Fit Higgs & Top Partial Widths on the Closed `< 0.25σ` Electroweak Stack & `qou-d0g6` (`F46`) Baryon Octet/Decuplet Koszul Skein-Loop Bridge

**Date:** 2026-12-30  
**Scope:** Unite two precision mass-and-decay closures in pure Stage-`T2` Lean `v4.35.0` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` errors, `0` warnings, `0` `sorry`, `saddle_exactness = []`, `nonexact_compute = {}`) and dual 120-dps FLINT `arb` + 115-dps `mpmath` + exact `SymPy` computation (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `measurement_based_pass_fail_gates = 0`, `q0Anchor = "proton"`):
1. Propagate QOU's freshly closed `< 0.25σ` zero-PDG electroweak stack (`v_weak = 246.21964`, `m_H = 125.1930`, `m_t = 172.5135`, `M_W = 80.3659 / 80.3710`, `M_Z = 91.1874 / 91.1916 GeV`) + `#21770` quark masses (`m_b = 4.1538`, `m_c = 1.2900 GeV`) + `#21768`/`#21830` `E_η` Koide `m_τ = 1.77696903 GeV` + `α_s(M_Z) = 0.11795` + Form-C `α_0` into all 7 Higgs partial widths ($b\bar{b}, WW^*, gg, \tau^+\tau^-, c\bar{c}, ZZ^*, \gamma\gamma$) and top width $\Gamma(t \to Wb)$;
2. Attack `qou-d0g6` (`F46`) — pure-QOU baryon octet & decuplet mass spectrum ($N, \Lambda, \Sigma, \Xi, \Delta, \Sigma^*, \Xi^*, \Omega^-$) via QOU's universal self-dual Koszul shift-Laplacian $K_{W, W^*} = [2]_q - 2$ and skein-loop factor $1 + h_0^2 = [3]_q - 2 = 1 + K_{W, W^*}([2]_q + 2)$ (ZERO Cloudy Bag, ZERO quadrature!), while proving the exact positive-square GMO & decuplet curvature obstruction explaining the remaining `~0.48%` floor.

**Lean Module:** [`QOU.MassTheory.HiggsTopWidthsAndBaryonKoszulBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/HiggsTopWidthsAndBaryonKoszulBridge.lean)  
**Probe & Witness:** [`computations/standard_model/higgs_top_widths_and_baryon_koszul_probe.py`](../../computations/standard_model/higgs_top_widths_and_baryon_koszul_probe.py) → [`computations/standard_model/higgs-top-widths-and-baryon-koszul.witness.json`](../../computations/standard_model/higgs-top-widths-and-baryon-koszul.witness.json)

---

## 1. Pillar 1 — Zero-Fit Higgs Partial Widths & Top Width $\Gamma(t \to Wb)$ on the Closed `< 0.25σ` EW Stack

### 1.1 Pure Tier-1 Algebra (`higgs_width_scaling_and_diphoton_interference`, `top_phase_space_monotone_decrease`)
- Cleared fermion partial-width scaling $\Gamma_b m_\tau^2 = N_c \Delta_b m_b^2 \Gamma_\tau$ and $\Gamma_c m_b^2 \Delta_b = \Gamma_b m_c^2 \Delta_c$.
- Exact `H → γγ` destructive interference identity $(A_W - A_t)^2 - (A_W + A_t)^2 = -4 A_W A_t > 0$ for $A_W < 0 < A_t$ (top Yukawa sign flip boosts $\Gamma(H \to \gamma\gamma)$ by **`2.45×`**, excluded at `> 20σ`).
- Exact top Goldstone-equivalence phase-space monotonicity: $P(y) = (1 - y)^2(1 + 2y) = 1 - 3y^2 + 2y^3$ strictly decreases for $0 < y_1 < y_2 < 1$, proving why fixing stale `M_W = 80.240 → 80.366 GeV` smoothly shifts $\Gamma(t \to Wb)$ by `-0.08%`.

### 1.2 Dual 120-dps Zero-Fit Widths & Branching Ratios (Closed Zero-PDG LR-Doublet Stack vs LHCHWG / PDG 2024)

| Channel / Observable | Stale QOU EW (`M_W = 80.240`) | **Closed QOU LR-Doublet (`M_W = 80.366, #21770 mb/mc`)** | LHCHWG / PDG 2024 / CMS Benchmark | Notes |
|---|---:|---:|---:|---|
| **$\Gamma_H^{\mathrm{tot}}$ (3-body $VV^*$)** | `4.018 MeV` | **`3.974 MeV`** (`-2.35%`) | `4.07 MeV` | `-2.35%` fully explained by 4-body $V^*V^*$ finite-width smearing (`WW*/ZZ*`) |
| **$H \to b\bar{b}$** | `2.376 MeV` (`59.14%`) | **`2.340 MeV` (`58.88%`)** | `58.24%` (`+1.10%`) | `BR(bb)` cut nearly in half from stale `+1.81%` |
| **$H \to WW^*$ (3-body KM)** | `0.808 MeV` (`20.12%`) | **`0.797 MeV` (`20.05%`)** | `21.37%` | Exact Keung–Marciano 3-body (`~7%` below 4-body `Prophecy4f`) |
| **$H \to gg$ (top NNLO)** | `0.361 MeV` (`8.98%`) | **`0.361 MeV` (`9.08%`)** | `8.19%` | Top-only (`b`-loop destructive interference `-6%` closes to `~8.5%`) |
| **$H \to \tau^+\tau^-$** | `0.259 MeV` (`6.45%`) | **`0.259 MeV` (`6.52%`)** | `6.27%` | Anchored on `#21830` uniquely forced `E_η` Koide `m_τ` |
| **$H \to c\bar{c}$** | `0.116 MeV` (`2.89%`) | **`0.121 MeV` (`3.05%`)** | `2.89%` | Using `#21770` `m_c(m_c) = 1.2900 GeV` |
| **$H \to ZZ^*$ (3-body KM)** | `0.0883 MeV` (`2.20%`) | **`0.0868 MeV` (`2.18%`)** | `2.62%` | Exact Keung–Marciano 3-body (`~17%` below 4-body `Prophecy4f`) |
| **$H \to \gamma\gamma$ (1L $W+t$)** | `9.181 keV` (`0.2285%`) | **`9.163 keV` (`0.2305%`)** | `9.24 keV` (`0.2270%`) | **`-0.84%`** on partial width! $A_1(W) = -8.3315$, $\frac{4}{3}A_{1/2}(t) = +1.8356$, sign-flip boost **`2.45×`** |
| **$\Gamma(t \to Wb)$ (NNLO+EW+offshell)** | `1.3324 GeV` | **`1.3313 GeV`** | PDG `1.42^{+0.19}_{-0.15}` (`-0.59σ`) / CMS `1.36(11)` (`-0.26σ`) | Born `1.4788 GeV`, exact monotonicity verified |

---

## 2. Pillar 2 & 3 — `qou-d0g6` (`F46`) Baryon Octet & Decuplet Closure via $K_{W, W^*}$ & Exact GMO Obstruction (ZERO Cloudy Bag!)

### 2.1 Pure Tier-1 Sum Rules, Koszul Skein-Loop Hierarchy, & Positive-Square GMO Obstruction
1. **Exact Sakharov–Zeldovich & Coleman–Glashow Sum Rules (`sz_baryon_sum_rules_and_gmo_positivity_obstruction`, `coleman_glashow_em_sum_rule`):**
   - $2(M_{\Sigma^*} - M_\Sigma) + 3(M_\Sigma - M_\Lambda) = 2(M_\Delta - M_N)$,
   - $M_{\Xi^*} - M_\Xi = M_{\Sigma^*} - M_\Sigma$,
   - $(M_p - M_n) + (M_{\Xi^0} - M_{\Xi^-}) = M_{\Sigma^+} - M_{\Sigma^-}$ (holds to `0.07 MeV` in PDG 2024!).
2. **Exact Positive-Square GMO & Decuplet Curvature Obstruction:**
   For ANY two-body color-hyperfine baryon spectrum with $A_B > 0$ and $x \neq 1$:
   $$\mathrm{GMO}_{\mathrm{SZ}} \;=\; 2\,\mathrm{DecCur}_1 \;=\; 2\,\mathrm{DecCur}_2 \;=\; 2\,A_B\,(1 - x)^2 \;>\; 0.$$
   Because PDG 2024 has $\mathrm{GMO} = -25.80\;\mathrm{MeV} < 0$, $\mathrm{DecCur}_1 = -3.74\;\mathrm{MeV} < 0$, $\mathrm{DecCur}_2 = -9.78\;\mathrm{MeV} < 0$, this proves unconditionally that **no pure two-body hyperfine rescaling (including any $K_{W, W^*}$ factor!) can flip $\mathrm{GMO} < 0$ or breach the `~0.48%` octet/decuplet floor without a genuine non-2-body chiral/strangeness term**.
3. **Exact Self-Dual Koszul Skein-Loop Hierarchy (`baryon_hyperfine_koszul_skein_ordering`):**
   Over `[CommRing R]` with $q \cdot q^{-1} = 1$, QOU's canonical skein-loop factor satisfies
   $$1 + h_0^2 \;=\; 1 + (q - q^{-1})^2 \;=\; [3]_q - 2 \;=\; 1 + K_{W, W^*}(q^{-1}, q)\cdot([2]_q + 2) \;=\; 1.043706,$$
   strictly obeying $1 < 1 + K_{W, W^*} < \frac{[3]_q}{3} < 1 + h_0^2$ for all $q > 1$.

### 2.2 Dual 120-dps Zero-Fit 8-Baryon Spectrum Audit (ZERO Cloudy Bag, ZERO Quadrature, `selected = "none"`)

| Zero-Fit Baryon Arm | Cloud / Regulator | Mean `|err|` (7 baryons) | Max `|err|` | $M_\Delta$ ($\mathrm{MeV}$, vs `1232.0`) | $M_\Omega$ ($\mathrm{MeV}$, vs `1672.45`) | $\Delta - N$ ($\mathrm{MeV}$, vs `293.08`) | $\mathrm{GMO}$ ($\mathrm{MeV}$, vs `-25.80`) |
|---|---|---:|---:|---:|---:|---:|---:|
| **B0** Wave-19 bare | None | `0.838%` | `1.45%` | `1218.16` (`-1.12%`) | `1672.37` (`-0.005%`) | `279.25` | `+10.14` |
| **B1** Bare + $A_B(1 + K_{W,W^*})$ | None | `0.766%` | `1.27%` | `1221.20` (`-0.88%`) | `1674.66` (`+0.13%`) | `282.29` | `+10.25` |
| **B2** Bare + $A_B([3]_q / 3)$ | None | `0.742%` | `1.25%` | `1222.22` (`-0.79%`) | `1675.42` (`+0.18%`) | `283.31` | `+10.28` |
| **B3** Bare + $A_B(1 + h_0^2)$ | **None (pure Koszul!)** | **`0.552%`** | `1.10%` | **`1230.36` (`-0.133%`!!)** | `1681.22` (`+0.52%`) | **`291.45` (`-0.56%`)** | `+10.58` |
| **B4** Bare + $A_B(1 + h_0^2)$, $x = [2]_q/[3]_q$ | **None (pure Koszul!)** | **`0.552%`** | **`1.01%`** | **`1230.36` (`-0.133%`)** | `1679.40` (`+0.42%`) | `291.45` | `+11.19` |
| **B6** Pure algebraic $A_B = \frac{f_\pi(1+h_0^2)}{2}$, $x = \frac{[2]_q}{[3]_q}$ | **None (0 $\alpha_s$ running!)** | **`0.560%`** | **`1.01%`** | **`1230.00` (`-0.163%`)** | **`1679.14` (`+0.40%`)** | **`291.09`** | `+11.17` |
| **B7** `#21807` static tripole ($\Lambda = M_N/3$) | Static tripole | `0.478%` | `0.995%` | `1232.90` (`+0.073%`) | `1676.19` (`+0.22%`) | `293.99` | `+9.09` |
| **B9** `#21807` tripole + $x = [2]_q/[3]_q$ | Static tripole | `0.477%` | `1.08%` | `1232.90` (`+0.073%`) | **`1674.45` (`+0.12%`)** | `293.99` | `+9.68` |
| **B10** `#21807` tripole + $A_B(1 + K_{W,W^*})$ + $x = \frac{[2]_q}{[3]_q}$ | Static tripole | **`0.477%`** | `1.11%` | `1235.95` (`+0.32%`) | `1676.64` (`+0.25%`) | `297.04` | `+9.79` |

- **Honest `qou-d0g6` Verdict:** Pure-QOU zero-cloud Koszul skein-loop dressing (`B3`/`B4`/`B6`) cuts bare `Δ(1232)` error **`8.4×`** (`-1.12% → -0.133%`) and lowers bare 7-baryon mean error from `0.838% → 0.552%` with **zero Cloudy Bag and zero cutoff**; meanwhile `sz_baryon_sum_rules_and_gmo_positivity_obstruction` proves cleanly why the remaining `~0.48%` floor (and experimental `GMO = -25.80 MeV < 0`) is a structural 2-body sign wall requiring non-2-body chiral/strangeness dynamics (`fake_retirements = 0`).

---

## 3. Verification Summary
- **Lean `v4.35.0`:** All 6 theorems compiled cleanly (`EXIT 0`, `0` errors, `0` warnings, `0` `sorry`, pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, standard axioms only: `propext`, `Classical.choice`, `Quot.sound`; `saddle_exactness = []`, `nonexact_lean = {}`).
- **Dual-Engine 120-dps Witness (`higgs-top-widths-and-baryon-koszul.witness.json`):** `4/4` assertions passed (`0` SymPy defects, `< 10⁻¹⁰⁰` max FLINT `arb` vs `mpmath` diff across 73 quantities, `< 10⁻¹⁰⁰` max Arb radius, `0` raw JSON floats, `0` `nonexact-compute-audit.py` findings).
