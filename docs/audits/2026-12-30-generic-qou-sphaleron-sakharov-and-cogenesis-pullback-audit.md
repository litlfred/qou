# Generic-QOU `(r_V, N_g, N_H)` Sphaleron Chemical Equilibrium, Exact Sakharov Exhaustion, and Generic `(r_V, r_D)` ADM Cogenesis Pullback Audit

**Date:** 2026-12-30  
**Lean file:** `folio/quantum-observable-universe/lean/QOU/StandardModel/GenericQOUSphaleronSakharovAndCogenesisPullbackBridge.lean` (Stage-`T2`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `10` proved theorems, `3` zero-global-instance Tier-2 quarantine structures)  
**Probe & Witness:** `computations/standard_model/generic_qou_sphaleron_sakharov_cogenesis_probe.py` $\rightarrow$ `computations/standard_model/generic-qou-sphaleron-sakharov-cogenesis.witness.json`  
**Protocol:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `quadrature_calls = 0`, `rootfinder_calls = 0`, dual-engine `python-flint` (`128` dps) + `mpmath` (`120` dps) + exact `SymPy` (`84` dual-engine quantities, `max_rel_diff = 5.298e-117`, `max_arb_rad = 1.616e-124`).

---

## Executive Summary

This pullback lifts `#22081` (`F27` thermal leptogenesis) and `#21833` (generic BBN/cogenesis) from Standard-Model assumptions to arbitrary odd visible color rank $r_V$, arbitrary generation count $N_g$, arbitrary Higgs doublet count $N_H$, and arbitrary dark confining rank $r_D$:

1. **Exact Generalized Harvey–Turner Sphaleron Law for Arbitrary `(r_V, N_g, N_H)`:**
   - Using anomaly-free generic hypercharges $Y(Q_L) = \frac{1}{2 r_V}$, $Y(u_R) = \frac{r_V+1}{2 r_V}$, $Y(d_R) = -\frac{r_V-1}{2 r_V}$, $Y(L_L) = -\frac{1}{2}$, $Y(e_R) = -1$ (all four gauge+gravitational anomalies and broken-phase sphaleron electric-charge neutrality proved identically zero over `[CommRing R]` in Theorem 1), solving the high-$T$ unbroken-phase Yukawa + `SU(2)_L` sphaleron + hypercharge-neutrality system yields the exact closed-form rational (Theorem 2):
     $$C_{\rm sph}(r_V, N_g, N_H) = \frac{4\bigl(N_g(r_V + 1) + 2 N_H\bigr)}{N_g(r_V + 1)(3 r_V + 2) + 2 N_H(3 r_V + 4)}$$
   - **Universal Sharp Envelope (Theorem 3):** For all $r_V, N_g, N_H > 0$,
     $$\frac{4}{3 r_V + 4} < C_{\rm sph}(r_V, N_g, N_H) < \frac{4}{3 r_V + 2}$$
     specializing identically to Harvey–Turner (1990) Eq. (4.5) $\frac{8 N_g + 4 N_H}{22 N_g + 13 N_H}$ at $r_V = 3$ (`28/79` at `(3,3,1)`).
   - **`nu_R`-Equilibrium Universality (Theorem 4):** When right-handed neutrinos $\nu_R$ equilibrate ($\mu_{\nu_R} = \mu_L + \mu_H$), $\mu_H$ cancels identically from both $B$ and $L$, locking:
     $$C_{\rm sph}^{(\nu_R)}(r_V, N_g, N_H) = \frac{1}{r_V + 1}$$
     strictly independent of BOTH $N_g$ and $N_H$ (`1/4` at $r_V = 3$).
   - **Broken-Phase (`T < T_EW`) Generalization (Theorem 5):** Exact closed form
     $$C_{\rm sph}^{\rm broken}(r_V, N_g, N_H) = \frac{4\bigl(N_g(r_V + 1) + 2 N_H + 4\bigr)}{3 N_g(r_V + 1)^2 + 2(N_H + 2)(3 r_V + 4)}$$
     recovering Harvey–Turner (1990) Eq. (4.10) **`12/37`** at `(3, 3, 1)`.
   - **Generalized Entropy DOF & Thermal Leptogenesis Dilution:** Combining $g_*(r_V, N_g, N_H) = 2 r_V^2 + 6 + 4 N_H + \frac{7}{4} N_g (4 r_V + 3)$ (`427/4 = 106.75` at `(3,3,1)`) with $C_{\rm sph}$ recovers `d_lepto(3,3,1) = 3612/371063 = 9.734e-3` identically and demonstrates cubic rank suppression $d_{\rm lepto} \propto r_V^{-3}$ at high color rank (`9.1×` suppression from $r_V = 3$ to $r_V = 9$).

2. **Exact Algebraic Sakharov Three-Condition Exhaustion & CPT-Unitarity Sum Rule (Theorems 6 & 7):**
   - Proved over arbitrary `[CommRing R]` and arbitrary finite channel list `List (R × R × R)` that the net kinetic baryon production rate $\dot B = \sum_i B_i \bigl[(n_X - n_{\rm eq})\Gamma_i - (n_{\bar X} - n_{\rm eq})\bar\Gamma_i\bigr]$ vanishes identically whenever **any one** of the three Sakharov conditions fails (baryon conservation, C/CP invariance, or CPT thermal equilibrium).
   - **CPT + S-Matrix Unitarity Uniform-`B` No-Go (Theorem 7):** If all decay channels share a single baryon number $B_0$, then $\sum_i B_i(\Gamma_i - \bar\Gamma_i) = B_0 \sum_i(\Gamma_i - \bar\Gamma_i) = 0$ identically under CPT+unitarity — proving algebraically that at least two channels with distinct baryon numbers $B_i \ne B_j$ are mandatory.

3. **Generic `(r_V, r_D)` Asymmetric Dark-Matter Cogenesis Rank-Uniqueness Lock (Theorem 8):**
   - Proves the cleared rank-scaled relic-density identity $r_V \Omega_{\rm DM} = c_{\rm scale} r_D \Omega_b$ under symmetric `1:1` cogenesis ($n_{\rm DM} = n_B$).
   - Across odd confining dark ranks at $r_V = 3$ with QOU's confining dark-baryon bracket $c_{\rm scale} \in [2, 18/7]$ (`#21810/#21833`), **`(r_V, r_D) = (3, 7)` is the UNIQUE odd-rank pair** (`m_{B_D}/m_p ∈ [14/3, 6] = [4.667, 6.000]`) bracketing Planck 2018 $\Omega_{\rm DM}/\Omega_b = 5.364 \pm 0.08$ (`r_D = 3, 5` strictly under-produce; `r_D = 9` strictly overcloses!).

---

## Pillar 1: Generic `(r_V, N_g, N_H)` Sphaleron & Leptogenesis Dilution Ladder

| Sector `(r_V, N_g, N_H)` | Unbroken `C_sph` | Numeric `C_sph` | `nu_R`-Eq `C_sph` | Broken `C_sph` | `g_*` High-`T` | `d_lepto` |
|---|---:|---:|---:|---:|---:|---:|
| `SM (3, 3, 1)` | **`28/79`** | `0.354430` | `1/4` | **`12/37`** | `106.75` | `9.7342 × 10⁻³` |
| `2HDM (3, 3, 2)` | `8/23` | `0.347826` | `1/4` | `10/31` | `110.75` | `9.2078 × 10⁻³` |
| `SM4 (3, 4, 1)` | `36/101` | `0.356436` | `1/4` | `44/135` | `133.00` | `7.8572 × 10⁻³` |
| `SU(5)_c (5, 3, 1)` | `10/43` | `0.232558` | `1/6` | `16/73` | `180.75` | `3.7722 × 10⁻³` |
| `SU(7)_c (7, 3, 1)` | `52/301` | `0.172757` | `1/8` | `20/121` | `270.75` | `1.8707 × 10⁻³` |
| `SU(9)_c (9, 3, 1)` | `32/233` | `0.137339` | `1/10` | `24/181` | `376.75` | `1.0688 × 10⁻³` |

---

## Pillar 3: Generic `(r_V, r_D)` ADM Cogenesis Rank-Uniqueness Census

| `(r_V, r_D)` | `m_{B_D}/m_p` Bracket | `m_{B_D}` [GeV] | Required `eta_DM / eta_B` | Brackets Planck `5.364` at `1:1`? |
|---|---:|---:|---:|:---:|
| `(3, 3)` | `[2, 18/7]` (`[2.00, 2.57]`) | `[1.88, 2.41]` | `[2.086, 2.682]` | No (under-produces) |
| `(3, 5)` | `[10/3, 30/7]` (`[3.33, 4.29]`) | `[3.13, 4.02]` | `[1.252, 1.609]` | No (under-produces) |
| **`(3, 7)` (QOU `SU(7)_dark`)** | **`[14/3, 6]` (`[4.67, 6.00]`)** | **`[4.38, 5.63]`** | **`[0.894, 1.149]`** | **YES (unique odd `r_D` at `r_V = 3`)** |
| `(3, 9)` | `[6, 54/7]` (`[6.00, 7.71]`) | `[5.63, 7.24]` | `[0.695, 0.894]` | No (overcloses) |
| `(5, 7)` | `[14/5, 18/5]` (`[2.80, 3.60]`) | `[2.63, 3.38]` | `[1.490, 1.916]` | No |
| `(5, 9)` | `[18/5, 162/35]` (`[3.60, 4.63]`) | `[3.38, 4.34]` | `[1.159, 1.490]` | No |

---

## Honest Tier-2 Quarantine (`fake_retirements = 0`)

- `GenericSphaleronSectorPremise`: electroweak Yukawa/sphaleron thermalization rates above $T_{\rm EW}$.
- `GenericSakharovNetworkPremise`: microscopic heavy-sector CP phases and flavored Boltzmann transport integrals.
- `GenericADMCogenesisPortalPremise`: dark-to-visible asymmetry transfer portal ($n_{\rm DM}/n_B \approx 1$) and non-perturbative dark-baryon mass factor $c_{\rm scale} \in [2, 18/7]$.

---

## Verification & Gate Summary

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`, Stage `2` (`t4_hits = 0`, `t3_hits = 0`, `t2_hits = 7`), `lean-best-practices-lint --fail-on minor` `critical=0, major=0, minor=0`.
- **Static & Exactness Audits:** `ruff check` clean, `nonexact-compute-audit` `{}`, exactness audit `[]` (compute & Lean), `0` raw JSON floats, `0` banned terminology hits, `16/16` SymPy exact symbolic identities with `0` defect.
- **Dual-Engine Parity:** `84` quantities cross-checked between `128`-dps `python-flint` `arb` and `120`-dps `mpmath` (`max_rel_diff = 5.298e-117`, `max_arb_rad = 1.616e-124`).

---

## Literature

1. A. D. Sakharov, *"Violation of CP invariance, C asymmetry, and baryon asymmetry of the universe,"* Pisma Zh. Eksp. Teor. Fiz. **5**, 32 (1967) [JETP Lett. **5**, 24 (1967)].
2. V. A. Kuzmin, V. A. Rubakov, and M. E. Shaposhnikov, *"On the anomalous electroweak baryon number nonconservation in the early universe,"* Phys. Lett. B **155**, 36 (1985).
3. J. A. Harvey and M. S. Turner, *"Cosmological baryon and lepton number in the presence of electroweak fermion-number violation,"* Phys. Rev. D **42**, 3344 (1990).
4. S. Davidson and A. Ibarra, *"A lower bound on the right-handed neutrino mass from leptogenesis,"* Phys. Lett. B **535**, 25 (2002), `hep-ph/0202239`.
5. W. Buchmüller, P. Di Bari, and M. Plümacher, *"Leptogenesis for pedestrians,"* Annals Phys. **315**, 305 (2005), `hep-ph/0401240`.
6. D. E. Kaplan, M. A. Luty, and K. M. Zurek, *"Asymmetric Dark Matter,"* Phys. Rev. D **79**, 115016 (2009), `arXiv:0901.4117`.
7. Planck Collaboration (N. Aghanim et al.), *"Planck 2018 results. VI. Cosmological parameters,"* Astron. Astrophys. **641**, A6 (2020), `arXiv:1807.06209`.
