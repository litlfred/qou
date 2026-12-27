# Bring-Curve $A_4 \subset S_5 = \mathrm{Aut}(\Sigma_4)$ Full $3 \times 3$ PMNS Closure (`F10`) & Neutrino Mass-Ratio Bracket (`F3`) — Lean Wave 16

- **Date:** 2026-12-24
- **Lean 4.24.0 (pure Stage `T2`, `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 open Classical` / `noncomputable`):**
  [`QOU/StandardModel/BringCurvePMNSClosure.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurvePMNSClosure.lean) (`30` theorems, `11` defs; registered in `QOU.lean`; `#print axioms` ⊆ `{propext, Classical.choice, Quot.sound}`)
- **85-dps proton-pinned witness (`free_parameters = 0`, `selected = "none"`, zero `N40`, zero external fermion masses):**
  [`bring_curve_pmns_closure_probe.py`](../../computations/standard_model/bring_curve_pmns_closure_probe.py) →
  [`bring-curve-pmns-closure.witness.json`](../../computations/standard_model/bring-curve-pmns-closure.witness.json)
  (cross-certified independently with `python-flint` `flint.arb`/`flint.acb` 330-bit ball arithmetic).
- **Scorecard hygiene:** No scored `ACCURACY.md` row or paper conjecture is altered by this note; every zero-fit arm is reported transparently with `selected = "none"`, and NuFIT 6.0 / PDG 2024 values enter strictly post-derivation.

---

## 1. Executive Summary: Narrowing `F3` and `F10` on Bring's Curve $\Sigma_4$

In [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md), two leptonic free factors remain open:
- **`F3`:** the $O(h^4)$ doublet-mean normalisation convention in $m_{\nu_2}/m_{\nu_3} = 4 h_0^2$ (`[2]_q² - h² = 4`).
- **`F10`:** the charged-lepton skew-Cayley generator $(z_{12}, z_{23})$ rotating Bring-$A_4$ tribimaximal mixing $U_{\mathrm{PMNS}} = U_e^\dagger U_{\mathrm{TBM}}$ (previously formalized only for single-step $z_{23} = 0$ in `BringA4SeesawPMNS.lean`).

Wave 16 narrows **both** `F3` and `F10` with zero fitted parameters and zero external quark/lepton masses:

### 1A. `F3` Exact $O(h^4)$ Geometric-Mean Bracket & Markov-Normalized Double-Strand Ratio
Over every commutative ring with $q \cdot q^{-1} = 1$, $[2]_q^2 = 4 + h^2$ generates three canonical zero-fit doublet-mean normalizations for $m_{\nu_2}/m_{\nu_3}$:
1. **Markov-normalized double-strand ratio (`f3MarkovNumer / [2]_q²`):**
   $$r_{\mathrm{inv}} = \frac{16 h^2}{[2]_q^2} = 4 \left(\frac{2 h}{[2]_q}\right)^2 = 4 \tan^2\theta_C^{(0)} = 0.172935 \implies \frac{\Delta m_{21}^2}{\Delta m_{31}^2} = r_{\mathrm{inv}}^2 = \mathbf{0.029907} \quad (\mathbf{+0.34\%,\; +0.13\sigma} \text{ IC24} \;|\; \mathbf{+1.18\%,\; +0.44\sigma} \text{ IC19}).$$
2. **Classical-4 `F3` baseline (`f3Classical4`):**
   $$r_0 = 4 h^2 = 0.174825 \implies \frac{\Delta m_{21}^2}{\Delta m_{31}^2} = 16 h^4 = \mathbf{0.030564} \quad (+2.55\%,\; +0.95\sigma \text{ IC24} \;|\; +3.40\%,\; +1.26\sigma \text{ IC19}).$$
3. **Unnormalized doublet product (`f3DoubletProd`):**
   $$r_{\mathrm{mul}} = [2]_q^2 h^2 = 4 h^2 + h^4 = 0.176735 \implies \frac{\Delta m_{21}^2}{\Delta m_{31}^2} = [2]_q^4 h^4 = \mathbf{0.031235} \quad (+4.80\%,\; +1.79\sigma \text{ IC24} \;|\; +5.68\%,\; +2.10\sigma \text{ IC19}).$$

In `BringCurvePMNSClosure.lean` (§4), we prove the **exact geometric-mean lock** (`f3_geometric_mean_identity`: $r_{\mathrm{inv}} \cdot r_{\mathrm{mul}} = r_0^2$, cleared as `16 h² · [2]_q² h² = [2]_q² · (4 h²)²`) and strict ordering `0 < r_inv < r_0 < r_mul` (linear and squared) for all $0 < q \neq 1$. Thus the entire `F3` $O(h^4)$ ambiguity is bracketed to `±2.2%` on $\Delta m_{21}^2/\Delta m_{31}^2$, with the Markov-normalized convention hitting NuFIT 6.0 at **`+0.13σ`**.

### 1B. `F10` Full $3 \times 3$ Skew-Cayley $U_e(z_{12}, z_{23})^\dagger U_{\mathrm{TBM}}$ Sum Rules & Atmospheric Octant Dichotomy
Extending `BringA4SeesawPMNS.lean` from $z_{23} = 0$ to the full nearest-neighbor $3 \times 3$ skew-Cayley charged-lepton generator $K_e(z_{12}, z_{23})$ over `[CommRing R]` yields four exact Stage-`T2` structural laws:
1. **Exact two-step reactor transfer (`pmns3_reactor_transfer_exact`):**
   $$u_{e3} = -2 z_{12}(1 + z_{23}), \qquad |u_{e3}|^2 = 4 |z_{12}|^2\bigl((1 + c_1)^2 + c_2^2\bigr).$$
2. **Master atmospheric octant factorization & `z₂₃ = 0` lower-octant obstruction (`pmns3_atmospheric_octant_factorization`, `pmns3_atmospheric_octant_dichotomy`):**
   $$|u_{\tau 3}|^2 - |u_{\mu 3}|^2 = 4\bigl(1 - |z_{23}|^2\bigr)\bigl(|z_{12}|^2 - 2 c_1\bigr).$$
   - Single-step $z_{23} = 0$ **strictly forces** the lower octant ($\sin^2\theta_{23} < 1/2$, stuck near `0.489`).
   - For $|z_{23}|^2 < 1$: upper octant ($\sin^2\theta_{23} > 1/2$) $\iff 2 c_1 > |z_{12}|^2$; exact maximal ($\theta_{23} = 45^\circ$) $\iff 2 c_1 = |z_{12}|^2$; lower octant $\iff 2 c_1 < |z_{12}|^2$.
   - For QOU's own $H_5(q)$ Jucys–Murphy axial steps $a_e = h / [2]_q$ and $c_e = h / (2 [2]_q [3]_q)$ (or $h / ([2]_q [3]_q)$), `pmns3_h5_jm_upper_octant_pos` proves $2 c_e > a_e^2$ unconditionally for all $0 \le h \le 1/2$ via `8(2 - (3 + h²) h) = 3 + (1 - 2 h)(13 + 2 h + 4 h²) > 0`.
3. **Master solar deviation identity (`pmns3_solar_deviation_exact`):**
   $$D_e^2 - |u_{e2}|^2 = 8 |z_{12}|^2 c_1 + 4 a_1 (1 - c_1)\bigl(1 - |z_{12}|^2 + c_1^2\bigr).$$
   At Bring's $C_5$ pentagonal phase $\varphi_e = -2\pi/5$ ($4 c_5^2 + 2 c_5 = 1$, $c_5 = (\sqrt{5} - 1)/4 > 0$), $a_1 > 0$ pulls $\sin^2\theta_{12}$ downward from $\mathrm{TM}_2$ (`0.341`, `+2.7σ`) cleanly into **`0.296–0.299`** (`-0.74σ` to `-0.98σ` vs NuFIT 6.0 `0.308(12)`).
4. **Exact $3 \times 3$ orthogonal-phase leptonic Jarlskog factorization (`pmns3_orthogonal_jarlskog_exact`):**
   $$\mathrm{Im}(u_{e2} u_{\mu 3} \bar{u}_{e3} \bar{u}_{\mu 2}) = 2 a_2 (1 + c_1) D_e (1 + a_2^2 - 2 c_1 - c_1^2)(1 - a_2^2 + 2 c_1 - c_1^2).$$

---

## 2. Certified 85-dps Zero-Fit Tables (`selected = "none"`, `free_parameters = 0`)

### 2A. `F3` Neutrino Mass-Ratio Bracket (Normal Ordering, $m_{\nu_1} = 0$)

| `F3` Arm | $m_{\nu_2}/m_{\nu_3}$ | $\Delta m_{21}^2 / \Delta m_{31}^2$ | vs NuFIT 6.0 IC24 (`0.029805(80)`) | vs NuFIT 6.0 IC19 (`0.029558(80)`) |
| :--- | :---: | :---: | :---: | :---: |
| **Markov-normalized $16 h_0^2 / [2]^2$** | `0.172935` | **`0.029907`** | **`+0.34% (+0.13σ)`** | **`+1.18% (+0.44σ)`** |
| Classical-4 baseline $4 h_0^2$ | `0.174825` | `0.030564` | `+2.55% (+0.95σ)` | `+3.40% (+1.26σ)` |
| Doublet product $[2]^2 h_0^2$ | `0.176735` | `0.031235` | `+4.80% (+1.79σ)` | `+5.68% (+2.10σ)` |

### 2B. `F10` Full $3 \times 3$ Skew-Cayley PMNS Arms (`q0Anchor = "proton"`, zero `N40`, zero external masses)

| PMNS Arm (`U_e(z_12, z_23)^dagger U_TBM`) | $\sin^2\theta_{13}$ | $\theta_{13}\;({}^\circ)$ | $\sin^2\theta_{12}$ | $\sin^2\theta_{23}$ | Octant | $J_{\mathrm{CP}}^{\mathrm{PMNS}}$ | $\delta_{\mathrm{CP}}\;({}^\circ)$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **A: $a_e = h/[2]$, $c_e = +h/([2][3])$, $C_5$** | **`0.022575`** (`+0.73σ` IC19) | **`8.641`** (`+0.86σ` PDG) | **`0.29912`** (`-0.74σ`) | **`0.55738`** (`-0.24σ` IC24, `+0.49σ` PDG) | Upper | `-0.03270` | `258.3` |
| **B: $a_e = h/[2]$, $c_e = +h/(2[2][3])$, $C_5$** | **`0.021873`** (`-0.13σ` IC24) | **`8.505`** (`-0.19σ` PDG) | **`0.29863`** (`-0.78σ`) | `0.52334` | Upper | `-0.03239` | `258.4` |
| **C: Ribbon $a_e = v h/[2]$, $c_e = -h/(2[2][3])$, $C_5$** | **`0.022622`** (`+0.81σ` IC19) | **`8.651`** (`+0.93σ` PDG) | **`0.29630`** (`-0.98σ`) | **`0.45393`** (`-0.95σ` IC19) | Lower | `-0.03281` | `259.1` |
| **D: Asym-IH $a_e = 2(q-1)/[2]$, $c_e = -h/(2[2][3])$, $C_5$** | **`0.022562`** (`+0.71σ` IC19) | **`8.639`** (`+0.84σ` PDG) | **`0.29634`** (`-0.97σ`) | **`0.45396`** (`-0.94σ` IC19) | Lower | `-0.03277` | `259.1` |
| E: Half-skein $a_e = h/2$, $c_e = +h/(2[2][3])$, $C_5$ | **`0.022107`** (`-0.07σ` IC19) | **`8.551`** (`+0.16σ` PDG) | **`0.29849`** (`-0.79σ`) | `0.52322` | Upper | `-0.03256` | `258.5` |
| F: Orthogonal $\varphi_e = -\pi/2$, $a_e = h/[2]$, $c_e = +h/([2][3])$ | `0.022575` | `8.641` | `0.34005` (`+2.67σ`) | `0.55738` | Upper | `-0.03439` | `275.7` |
| G: Single-step control $c_e = 0$ ($a_e = h/[2]$, $C_5$) | `0.021157` (`-1.71σ`) | `8.364` | `0.29817` | `0.48919` (locked $<1/2$) | Lower | `-0.03191` | `259.2` |
| **NuFIT 6.0 / PDG 2024 Target** | `0.02215(58)` IC19 / `0.02195(58)` IC24 | `8.53(13)` PDG | `0.308(12)` NuFIT | `0.470(17)` IC19 / `0.561(15)` IC24 / `0.547(21)` PDG | — | — | `212(30)` IC19 / `177(20)` IC24 |

All 7 arms satisfy `||U† U - I₃||_∞ < 10⁻⁹⁴` and `max |mpmath - python-flint| < 10⁻⁸⁵`. Notably, **both** the upper-octant arm **A** (`0.73σ / -0.74σ / -0.24σ`) and the lower-octant ribbon/asymmetric-Hecke arms **C/D** (`0.71–0.81σ / -0.97σ / -0.94σ`) land inside `1σ` on all three mixing angles simultaneously with zero fitted parameters.

---

## 3. Scope & Remaining Open Premises

- **Proved unconditionally in Lean (`BringCurvePMNSClosure.lean`, Stage `T2`, `[CommRing R]`):** full $3 \times 3$ unitarity & orthogonality of $U_e(z_{12}, z_{23})^\dagger U_{\mathrm{TBM}}$, two-step reactor transfer, exact atmospheric octant dichotomy and $z_{23} = 0$ lower-octant obstruction, $H_5(q)$ upper-octant positivity, master solar deviation identity, Bring-$C_5$ pentagonal cosine bounds and solar suppression, $3 \times 3$ orthogonal-phase leptonic Jarlskog factorization, and the `F3` geometric-mean identity and strict bracket ordering.
- **Remaining conditional physics bridges:**
  1. Selecting between upper-octant ($c_e > 0$, Arm A) and lower-octant ($c_e < 0$ with ribbon/asymmetric $a_e$, Arms C/D) from the sign of the $2\text{–}3$ charged-lepton Yukawa step on Bring's curve (mirroring the current NuFIT 6.0 IC19 vs IC24 experimental octant split, which JUNO / DUNE / Hyper-K will resolve).
  2. Deriving the $M_R^{(k=14)}$ seesaw threshold scale (`F2`, still open) independently of `F3` and `F10`.

---

## 4. Literature & Prior Art

- P. Minkowski, *$\mu \to e \gamma$ at a rate of one out of $10^9$ muon decays?*, Phys. Lett. B **67** (1977) 421.
- P. F. Harrison, D. H. Perkins, and W. G. Scott, *Tri-bimaximal mixing and the neutrino oscillation data*, Phys. Lett. B **530** (2002) 167.
- G. Altarelli and F. Feruglio, *Tri-bimaximal neutrino mixing, $A_4$ and the modular symmetry*, Nucl. Phys. B **741** (2006) 215.
- C. H. Albright and W. Rodejohann, *Comparing Trimaximal Mixing and Its Variants with Deviations from Tri-bimaximal Mixing*, Eur. Phys. J. C **62** (2009) 599 (`TM_2` trimaximal sum rule).
- S. F. King, *Predicting Neutrino Parameters from $SO(3)$ Family Symmetry and Quark-Lepton Unification*, JHEP **08** (2005) 105; S. Antusch and S. F. King, *Charged lepton corrections to neutrino mixing angles and CP phases revisited*, Phys. Lett. B **631** (2005) 42.
- I. Masina, *A maximal atmospheric mixing from a maximal CP violating phase*, Phys. Lett. B **633** (2006) 134.
- C. S. Lam, *Determining Horizontal Symmetry from Neutrino Mixing*, Phys. Rev. Lett. **101** (2008) 121602.
- I. Esteban, M. C. Gonzalez-Garcia, M. Maltoni, I. Martinez-Soler, J. P. Pinheiro, and T. Schwetz, *NuFIT-6.0: updated global analysis of three-flavor neutrino oscillations*, JHEP **12** (2024) 216, [`arXiv:2410.05380`](https://arxiv.org/abs/2410.05380).
- Particle Data Group (S. Navas et al.), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001 (Neutrino Masses, Mixing, and Oscillations review).
