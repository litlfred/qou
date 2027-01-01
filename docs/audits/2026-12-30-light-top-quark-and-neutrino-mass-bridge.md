# Audit: All-Six-Quark Unified Mass Closure (`m_u, m_d, m_s, m_c, m_b, m_t`), `m_d - m_u` / `Δm_np^QCD` Bridge, Dirac Scalar–Axial–Tensor Sum Rule, and 3-Flavor Neutrino `r_ν` & `0νββ` No-Cancellation Bounds

- **Date:** 2026-12-30
- **Branch:** `antigravity/w7-light-top-quarks-and-neutrino-mass-bridge`
- **Anchor & Policy:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `uses_N40 = false`, `WORK_DPS = 100`, `OUT_DPS = 85`, `FLINT_PREC_BITS = 384`, zero raw `float64`, zero numerical quadrature.
- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/LightTopQuarkAndNeutrinoMassBridge.lean` (**locally compiled green with Lean `v4.35.0` against Mathlib**, `0` `sorry`, `0` custom axioms, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `lean-best-practices-lint`: `critical=0, major=0, minor=0`).
- **Certified Probe & Witness:**
  - `computations/standard_model/light_top_quark_and_neutrino_mass_bridge_probe.py`
  - `computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json`

---

## 1. Literature First

1. **Light-Quark Mass Relations & Isospin Splitting:**
   - R. Gatto, G. Sartori, and M. Tonin, *Weak self-masses, Cabibbo angle, and broken `SU(2) × SU(2)`*, Phys. Lett. B **28** (1968) 128 (GST relation `tan θ_d = √(m_d / m_s)`).
   - S. Weinberg, *The problem of mass*, Trans. N.Y. Acad. Sci. **38** (1977) 185; R. Dashen, *Chiral `SU(3) ⊗ SU(3)` as a symmetry of the strong interactions*, Phys. Rev. **183** (1969) 1245; D. B. Kaplan and A. V. Manohar, *Current-mass ratios of the light quarks*, Phys. Rev. Lett. **56** (1986) 2004.
   - Sz. Borsanyi et al. (BMW Collaboration), *Ab initio calculation of the neutron-proton mass difference*, Science **347** (2015) 1452 (`Δm_np^QCD = 2.52(29) MeV`); FLAG 2024 Review (`g_S^{u-d}(2 GeV) = 1.02(10)`, `g_T^{u-d}(2 GeV) = 0.989(34)`).
2. **Heavy-Quark Pole-to-`MS-bar` & QCD Running:**
   - N. Gray, D. J. Broadhurst, W. Grafe, and K. Schilcher, *Three-loop relation of quark `MS-bar` and pole masses*, Z. Phys. C **48** (1990) 673 (exact closed-form 2-loop `c_2(n_l)`).
   - P. Marquard, A. V. Smirnov, V. A. Smirnov, and M. Steinhauser, *Quark mass relations to four-loop order in perturbative QCD*, Phys. Rev. Lett. **114** (2015) 142002; Phys. Rev. D **94** (2016) 074025 (`c_3(5) = 73.638`, `c_4(5) = 861.2`).
3. **3-Flavor Neutrino Hierarchy, `0νββ` Cancellation Funnel & Cosmology:**
   - I. Esteban et al. (NuFIT 6.0, 2024), `r_ν = Δm²₂₁ / Δm²₃₁ = 0.029805(800)` (IC24) / `0.029558(800)` (IC19); DESI Collaboration (2024), `Σ m_ν < 72 meV` (95% CL).
   - S. M. Bilenky and C. Giunti, *Neutrinoless double-beta decay: a probe of physics beyond the Standard Model*, Int. J. Mod. Phys. A **30** (2015) 1530001 (Normal-Ordering cancellation funnel vs no-cancellation inequality `|U_{e2}|² m_2 > |U_{e1}|² m_1 + |U_{e3}|² m_3`).
4. **Upstream QOU Corpus Bridges:**
   - PR `#19204` (`f3-f6-n70-seesaw-mediator`), PR `#21339` (`higgs-pair-bottom-tau`), PR `#21565` (`weinberg-dim5-rg-and-chiral-ckm-alpha`), PR `#21727` (`BarEvenVertexConjugateMass.lean`, `c_10 = [3]_q²`), PR `#21750` (unimodular quantum-cup `Ê_{q⁻¹} = v E_{q⁻¹}` CKM closure & `SO(10)` `45` doublet mixing `c_Q = 1/√2`), and PR `#21764` (pure Hodge-dual zero-`C_5` PMNS closure).

---

## 2. Explicit Epistemic Tier Separation (Tier-1 Exact vs Tier-2 Continuum)

Every step in this bridge is tagged unambiguously so no imported continuum step is ever mistaken for a pure substrate theorem:

| Component | Epistemic Tier | Status / Derivation Requirement |
|---|---|---|
| Unimodular-cup GST `tan² θ_d = (2 a_d^{unim}/(1-(a_d^{unim})²))²`, `SO(10)` `45` `c_Q = 1/√2` scaling, `#21727` charm-lock invariance | **Tier-1 exact closed-form QOU algebra** | Proved in Lean `v4.35.0` (`LightTopQuarkAndNeutrinoMassBridge.lean`) |
| Reeb reciprocal `m_u / m_d = 1/(2 q_0)`, doublet `1/[2]_{q_0}`, skein quartic `h_0⁴` | **Tier-1 exact closed-form QOU algebra** | Candidate zero-fit ratios (`selected = "none"`); first-principles selection among them remains open |
| Dirac-cavity spinor sum rules `2 Q_S + 1 = 3 Q_A`, `2 Q_T = 1 + Q_A`, `Q_S < Q_A < Q_T < 1` | **Tier-1 exact closed-form QOU algebra** | Proved in Lean `v4.35.0` |
| 3-flavor neutrino `r_ν = r²(1-ρ²)/(1-r²ρ²)`, geometric seesaw `r²/(1+r²)`, `F3` bracket, `0νββ` no-cancellation theorem, `#21764` zero-`C_5` PMNS | **Tier-1 exact closed-form QOU algebra** | Proved in Lean `v4.35.0`; 384-bit FLINT cross-certified |
| `BD-1` 2L/3L RG running (`m_b, m_s, m_c`), 2L QCD `m_c(m_c) → m_c(2 GeV)`, GBGS 2L / Marquard 3L–4L `m_t(m_t) → m_t^{pole}` | **Tier-2 imported continuum model** | Conditional input requiring its own continuum-emergence derivation workitem |
| ChPT Weinberg–Dashen–Kaplan–Manohar `m_u / m_d` (`ε_EM ∈ {[2]_q, [3]_q/2}`), `g_S^{u-d}(2 GeV)` RG matching from `Q_S(μ_bag)` | **Tier-2 imported continuum model** | Conditional input requiring its own non-perturbative chiral/QCD derivation workitem |

---

## 3. Pillar 1 — All-Six-Quark Unified Ledger, `m_d - m_u` & `Δm_np^QCD` Pairing

### 3.1 Down, Heavy & First-Generation Quark Masses (`BD-1 k_R = 14` + `SO(10)` `45` `c_Q = 1/√2` + Unimodular-Cup GST)

Applying `c_Q = 1/√2` (`SO(10)` `45` self-dual mixing) and PR `#21750`'s exact unimodular-cup `a_d^{unim} = v h_0 / [2]_{q_0}` (`tan² θ_d^{unim} = 0.049161`, **zero `N40`**, **zero free parameters**) to `BD-1` (`k_R = 14`) from `heavy-quark-unification-rg.witness.json`:

| Quark / Observable | `GJ_norm_qdim3` + `c_Q` + Unim-Cup | `GJ_classical_3` + `c_Q` + Unim-Cup | PDG 2024 Target | Tier |
|---|---|---|---|---|
| `m_b(m_b)` | **`4.1538 GeV` (`-0.70%`)** | `4.1510 GeV` (`-0.76%`) | `4.183(7) GeV` | Tier-1 `c_Q` × Tier-2 RG |
| `m_s(2 GeV)` | **`95.876 MeV` (`+2.54%`)** | `97.131 MeV` (`+3.88%`) | `93.5(8) MeV` | Tier-1 `c_Q` × Tier-2 RG |
| `m_c(m_c)` (`#21727` invariant) | **`1.2900 GeV` (`+1.34%`)** | `1.3163 GeV` (`+3.40%`) | `1.2730(46) GeV` | Tier-1 inv × Tier-2 RG |
| **`m_d(2 GeV)` (`m_s · tan² θ_d^{unim}`)** | **`4.7134 MeV` (`+0.28%`, `+0.19σ`)** | `4.7751 MeV` (`+1.60%`, `+1.07σ`) | `4.70(7) MeV` | **Tier-1 GST** × Tier-2 `m_s` |

### 3.2 First-Generation `m_u(2 GeV)`, `m_d - m_u`, & Two-Sector `Δm_np^QCD` Pairing (`GJ_norm_qdim3`, `m_d = 4.7134 MeV`)

| Arm (`selected = "none"`) | Tier | `m_u / m_d` (pull) | `m_u(2 GeV)` MeV (pull) | `m_d - m_u` MeV (pull vs `2.54(10)`) | `Δm_np^QCD` at `g_S=1` (pull vs BMW `2.52(29)`) | `g_S^{u-d}` req. w/ Worker 4 EM `-0.8854` (vs FLAG `1.02(10)`) | `g_S^{u-d}` req. w/ Pathway A1 EM `-1.4163` |
|---|---|---|---|---|---|---|---|
| **`Tier1_Reeb_reciprocal_1_over_2q0`** | **Tier-1** | `0.45046` (`-0.42σ`) | **`2.1232` (`-0.53σ`)** | **`2.5902` (`+0.50σ`)** | `2.590` (`+0.24σ`) | `0.841` (`-1.79σ`) | **`1.046` (`+0.26σ`)** |
| **`Tier1_skein_quartic_h0_4_times_mc_2GeV`** | **Tier-1 × 2L QCD** | `0.45363` (`-0.36σ`) | **`2.1381` (`-0.31σ`)** | **`2.5752` (`+0.35σ`)** | `2.575` (`+0.19σ`) | `0.846` (`-1.74σ`) | **`1.052` (`+0.32σ`)** |
| `Tier1_quantum_doublet_1_over_q2` | Tier-1 | `0.49729` (`+0.42σ`) | `2.3439` (`+2.63σ`) | `2.3695` (`-1.71σ`) | `2.369` (`-0.52σ`) | `0.920` (`-1.00σ`) | `1.144` (`+1.24σ`) |
| `Tier2_ChPT_WeinbergDashen_eps_q2` | Tier-2 ChPT | `0.47792` (`+0.07σ`) | `2.2526` (`+1.32σ`) | **`2.4607` (`-0.79σ`)** | `2.461` (`-0.20σ`) | **`0.885` (`-1.35σ`)** | `1.101` (`+0.81σ`) |
| `Tier2_ChPT_WeinbergDashen_eps_q3_half` | Tier-2 ChPT | `0.51584` (`+0.75σ`) | `2.4314` (`+3.88σ`) | `2.2820` (`-2.58σ`) | `2.282` (`-0.82σ`) | `0.955` (`-0.65σ`) | `1.187` (`+1.67σ`) |

- **Key structural insight:** Two completely independent **Tier-1** routes — `m_u / m_d = 1/(2 q_0)` (Reeb reciprocal) and `m_u(2 GeV) = h_0⁴ m_c(2 GeV)` (skein quartic from charm) — agree to `0.7%` and hit PDG `m_u = 2.16(7) MeV` at `-0.53σ` and `-0.31σ` and `m_d - m_u = 2.54(10) MeV` at `+0.50σ` and `+0.35σ`!
- **Dirac-cavity spinor sum rule (Tier-1):** On QOU's Borromean cavity (`g_A = 1.265621`, `Q_A = 0.759372`), `2 Q_S + 1 = 3 Q_A` gives bare `Q_S = 0.639059`, `2 Q_T = 1 + Q_A` gives `Q_T = 0.879686` (`g_T^{u-d,(0)} = 1.1729`), obeying the proved strict ordering `Q_S < Q_A < Q_T < 1`. Upward QCD anomalous-dimension running from `μ_bag` to `2 GeV` raises `Q_S = 0.639` into the `[0.84, 1.05]` range needed to pair `m_d - m_u ≈ 2.46–2.59 MeV` with either Worker 4's EM self-energy `-0.8854 MeV` (`g_S ≈ 0.84–0.89`) or Pathway A1's `-1.4163 MeV` (`g_S ≈ 1.05`, `+0.26σ` vs FLAG 2024!).

### 3.3 Top Quark Mass (`m_t(m_t)` & 2L/3L/4L Pure-QCD Pole Conversion — Tier-2 Continuum pQCD)

Using exact closed-form GBGS `c_2(5) = 8.236562`, Marquard et al. (2015/2016) `c_3(5) = 73.638`, `c_4(5) = 861.2`, and QOU's own 4-loop `α_s^{(6)}(m_t) = 0.108370`:

| Arm (`selected = "none"`) | `m_t(m_t)` (pull vs `162.5(1.8)`) | 2L GBGS `m_t^{pole}` (pull vs `172.57(29)`) | 3L Marquard `m_t^{pole}` (pull) | 4L Marquard `m_t^{pole}` (pull) |
|---|---|---|---|---|
| `Pendleton_Ross_yt_MR_eq_gU` | **`163.41 GeV` (`+0.51σ`)** | **`172.53 GeV` (`-0.13σ`)** | `173.02 GeV` (`+1.57σ`) | `173.22 GeV` (`+2.25σ`) |
| `BD1_k14_GJ_classical_3` | `160.82 GeV` (`-0.93σ`) | `169.80 GeV` (`-9.56σ`, `-1.61%`) | `170.28 GeV` (`-7.88σ`) | `170.48 GeV` (`-7.21σ`, `-1.21%`) |
| `BD1_k15_GJ_classical_3` | `163.73 GeV` (`+0.68σ`) | **`172.86 GeV` (`+1.01σ`, `+0.17%`)** | `173.36 GeV` (`+2.71σ`) | `173.56 GeV` (`+3.40σ`) |

*(Note: Pure-QCD 4L pole conversion omits the known ~`-0.9 GeV` 2-loop electroweak shift, which pulls 4L `Pendleton_Ross` `173.22 GeV` back near `172.3 GeV`.)*

---

## 4. Pillar 2 — Exact 3-Flavor Neutrino Splitting `r_ν = Δm²₂₁ / Δm²₃₁` & `0νββ` No-Cancellation Bounds (Tier-1 Exact)

Combining the **Tier-1** exact geometric seesaw cancellation theorem (`geometric_seesaw_splitting_cancellation`: for `m_1 : m_2 : m_3 = r² : r : 1`, `(1 - r²)` cancels identically yielding `r_ν = r² / (1 + r²)`) with `#21764`'s pure Hodge-dual zero-`C_5` PMNS electron rows (`Hodge_Cup_A_upper`: `|U_e1|² = 0.68506, |U_e2|² = 0.29256, |U_e3|² = 0.02238`; `Hodge_Cup_G_lower`: `0.68410, 0.29396, 0.02194`) at QOU's `LR k=14` ribbon-`q_0` scale `m_3 = 50.5324 meV`:

| Zero-Fit Tier-1 Arm (`selected = "none"`) | `r_ν = Δm²₂₁/Δm²₃₁` | Pull vs IC24 (`0.02981`) / IC19 (`0.02956`) | `(m_1, m_2, m_3)` meV | `Σ m_ν` meV (`< 72` DESI) | `m_{ββ}` `Hodge_Cup_A` (meV) | `m_{ββ}` `Hodge_Cup_G` (meV) | Forbids `m_{ββ} = 0`? |
|---|---|---|---|---|---|---|---|
| **`F3_classical4_geometric_seesaw_ladder`** (`r = 4 h_0²`, `r_ν = 16 h_0⁴/(1+16 h_0⁴)`) | **`0.029657`** | **`-0.18σ` / `+0.12σ`** | `(1.545, 8.834, 50.53)` | **`60.91` (Pass)** | `[0.395, 4.773]` | `[0.431, 4.762]` | **Yes** |
| **`F3_markov_m1_over_m2_q3inv2`** (`r = 16 h_0²/[2]²`, `ρ = 1/[3]_q²`) | **`0.029568`** | **`-0.30σ` / `+0.01σ`** | `(0.943, 8.739, 50.53)` | **`60.21` (Pass)** | `[0.779, 4.333]` | `[0.814, 4.322]` | **Yes** |
| **`F3_markov_m1_over_m2_ad`** (`r = 16 h_0²/[2]²`, `ρ = h_0/[2]_q`) | **`0.029593`** | **`-0.27σ` / `+0.04σ`** | `(0.909, 8.739, 50.53)` | **`60.18` (Pass)** | `[0.803, 4.310]` | `[0.838, 4.299]` | **Yes** |
| `F3_markov_m1_zero` (`r = 16 h_0²/[2]²`, `m_1 = 0`) | `0.029907` | `+0.13σ` / `+0.44σ` | `(0.000, 8.739, 50.53)` | **`59.27` (Pass)** | `[1.425, 3.687]` | `[1.460, 3.677]` | **Yes** |
| `F3_markov_geometric_seesaw_ladder` (`r = 16 h_0²/[2]²`, `ρ = r`) | `0.029038` | `-0.96σ` / `-0.65σ` | `(1.511, 8.739, 50.53)` | **`60.78` (Pass)** | `[0.390, 4.722]` | `[0.426, 4.711]` | **Yes** |

- **No-Cancellation Theorem Verified (`10/10` arm × octant pairs):** Because `m_1 ≤ 1.545 meV < m_1^{crit} ≈ 2.08 meV` on every zero-fit Normal-Ordering arm, `|U_{e2}|² m_2 > |U_{e1}|² m_1 + |U_{e3}|² m_3` holds strictly everywhere, guaranteeing `m_{ββ}^{min} ≥ 0.390 meV > 0`.

---

## 5. Verification & Honest Open Workitems

- **Local Lean `v4.35.0` Compile:** `LightTopQuarkAndNeutrinoMassBridge.lean` compiled locally with **0 errors, 0 warnings** against `/tmp/qou-mathlib-v435`; `lean-best-practices-lint.py`: **`critical=0, major=0, minor=0`**.
- **SymPy Exact Symbolic Audit:** `0` defects across all 13 Stage-`T2` identities.
- **384-Bit FLINT Ball Cross-Check:** Max `|mpmath - flint.arb| = 4.12 × 10^{-85}` (`< 10^{-84}`) across all Pillar 1 & Pillar 2 observables.
- **Zero-Float64 AST Audit:** `0` float literals, `0` `float()`, `0` `.dps =`, `0` `math`, `0` quadrature calls.
- **Honest Open Workitems (Explicitly Flagged):**
  1. Selecting uniquely among the Tier-1 light-quark `m_u / m_d` candidates (`1/(2 q_0)` vs `h_0⁴ m_c / m_d`) and deriving the Tier-2 ChPT Weinberg–Dashen dressing `ε_EM` from the QOU substrate.
  2. Deriving the non-perturbative `g_S^{u-d}(2 GeV)` RG bridge connecting bare QOU Dirac cavity `Q_S = 0.639` to `2 GeV` MS-bar (`0.84–1.05`) so `Δm_np^QCD = g_S^{u-d}(m_d - m_u)` closes directly from first principles.
  3. Including the 2-loop electroweak `m_t(m_t) → m_t^{pole}` threshold alongside the 4-loop pure-QCD Marquard series, and deriving the continuum 2L/3L `BD-1` RG running from substrate dynamics.
