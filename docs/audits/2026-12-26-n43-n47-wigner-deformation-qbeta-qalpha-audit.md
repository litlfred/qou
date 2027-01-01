# Zero-Fit `N43 + N47` Wigner `|N - Z|` Cusp, `A = 5 / ^8Be` Unbinding, Casten Mid-Shell Deformation & `Q_β^- / Q_α` Audit (2026-12-26) (comparison only)

> **Status (owner card 2027-01-01 16:29:01Z, "Do both").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. The numbers below are kept as a record.

**Scope:** Non-circular Stage-`T2` algebraic and full-atlas (`2,548` AME2020 nuclides, `1,009` bare two-mass `Q_β^-` transitions, `1,051` bare `Q_α` emitters, `37` `T = 1/2` mirror doublets) audit of zero-fit Wigner `SU(2)/SU(4)` spin-isospin cusps, `A = 5 / ^8Be` unbinding boundaries, and Casten valence-product `P = N_p N_n / (N_p + N_n)` mid-shell deformation on top of QOU's `N43 + N47` nuclear binding framework (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).

- **Lean 4 certificate:** `QOU.Nuclear.N43N47WignerCuspDeformationAndUnbindingBridge` (`folio/quantum-observable-universe/lean/QOU/Nuclear/N43N47WignerCuspDeformationAndUnbindingBridge.lean`; pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`, `0 Classical`, `0 grind`, `0` global instances).
- **Dual 105-dps FLINT + 95-dps `mpmath` (85-dps serialized) + exact `SymPy` witness:** `computations/nuclear/n43_n47_wigner_deformation_qbeta_qalpha_probe.py` & `computations/nuclear/n43-n47-wigner-deformation-qbeta-qalpha.witness.json` (4/4 pure algebraic/mirror/dual-engine assertions passed; `max rel |FLINT - mpmath| = 2.42e-96 < 1e-85`; `max strong mirror diff = 0.0`; ZERO measurement-based pass/fail gates).

---

## Executive Findings (`fitted_parameters = 0`, `fake_retirements = 0`)

### 1. Exact Wigner `SU(2)/SU(4)` Casimir Algebra & Global-Slope `Q_β^-` Trade-Off
Formalizing the unified Casimir family $W_k(D) = D(D + k)$ ($D = |N - Z| = 2 T$, covering $k = 0$ pure quadratic $4T^2$, $k = 2$ `SU(2)` isospin $4T(T+1)$, $k = 4$ Wigner spin-isospin $4T(T+2)$, and $k = 8$ full `SU(4)` $4T(T+4)$) over `[CommRing R]` proves:
- **Exact strong mirror symmetry:** $E_W(Z, N) = E_W(N, Z)$ (`0.0` MeV max strong mirror defect across all 6 zero-fit arms and all 37 measured $T = 1/2$ mirror doublets).
- **Exact $N = Z$ cusp discontinuities:** isobaric jump $(4 + 2 k) a_{\mathrm{sym}} / A$ (exceeding pure quadratic by $+2 k a_{\mathrm{sym}}/A > 0$) and isotopic jump $2(A^2 - 1)\Delta_W^{\mathrm{iso}} = 2 A c_W > 0$.
- **Exact three-regime $Q_\beta^-$ law across $N = Z$:**
  - $D \ge 2$ (neutron-rich): $W_k(D) - W_k(D - 2) = 4(D - 1) + 2 k$ (adding $+2 k a_{\mathrm{sym}}/A$ to **every** neutron-rich $Q_\beta^-$),
  - $D = 1$ (mirror $T = 1/2$ crossing $N = Z$): exact $0$ cancellation for **all** $k$,
  - $D = 0$ (leaving $N = Z$): $-(4 + 2 k)$ sign flip (creating an exact $(8 + 4 k) a_{\mathrm{sym}}/A$ step across $N = Z$).
- **Exact $Q_\alpha$ amplification:** $A(A - 4)\Delta Q_\alpha^W = 4 W_k(D) a_{\mathrm{sym}} > 0$ for all $A > 4, D > 0$.

### 2. Full-Atlas 2,548-Nuclide Zero-Fit Ablation (AME2020 Post-Prediction Boundary)

| Zero-Fit Arm (`fitted_parameters = 0`) | 2,542 Binding Med. | 2,548 Binding Med. | $N = Z$ ($A \ge 6$) | 1,009 Bare $Q_\beta^-$ | 1,051 Bare $Q_\alpha$ |
|---|---:|---:|---:|---:|---:|
| `arm_1_base_arm4_x2_noWigner` ($k=0$, RMF+PN3+pair) | `0.7593%` | `0.7598%` | `0.9419%` | **`16.038%`** | `16.340%` |
| `arm_2_base_arm5_bond_SU2_k2` ($k=2$ bond, RMF+PN3+pair) | `0.4343%` | `0.4347%` | `0.9419%` | `18.178%` | `15.294%` |
| `arm_3_bond_SU4_k4` ($k=4$ bond, RMF+PN3+pair) | **`0.2354%`** | **`0.2363%`** | `0.9419%` | `23.827%` | **`14.669%`** |
| `arm_4_x2_plus_kin_SU2_k2` ($k=2$ kin, RMF+PN3+pair) | `0.5002%` | `0.5009%` | `0.9419%` | `18.310%` | `15.382%` |
| `arm_5_x2_plus_kin_SU4_k4` ($k=4$ kin, RMF+PN3+pair) | `0.2547%` | `0.2549%` | `0.9419%` | `22.065%` | `14.894%` |
| `arm_6_arm5_CastenP_b_like` ($k=2$ bond, Casten $P \cdot b_{\mathrm{like}}$) | `0.4144%` | `0.4159%` | **`0.7136%`** | `20.029%` | `24.684%` |

**Honest Structural Interpretation:**
- Moving from `SU(2)` $k = 2$ (`0.434%`) to Wigner `SU(4)` $k = 4$ (`arm_3`) cuts median binding error across 2,542 AME2020 nuclides nearly **in half to `0.235%`** and lowers bare $Q_\alpha$ to **`14.67%`** with zero fitted parameters.
- Simultaneously, our Stage-`T2` theorem proves **why** bare $Q_\beta^-$ rises monotonically with global $k$ (`16.04% -> 18.18% -> 23.83%`): a non-localized global $|N - Z|/A$ term retains its full $+2 k a_{\mathrm{sym}}/A$ slope even at large neutron excess ($D \gg 1$).
- Casten's valence product $P = N_p N_n / (N_p + N_n)$ is proved to vanish identically at all 7 `N43` spherical magic closures `[2, 8, 20, 28, 50, 82, 126]`, satisfy exact mirror symmetry and $4 P \le N_p + N_n$, and cut $N = Z$ binding error from `0.942%` to `0.714%`; however, replacing PN3 shell deformation with unmodulated $b_{\mathrm{like}} P$ creates an exact $\Delta P = -1$ jump on above-closure $\alpha$-emitters (`24.68%` bare $Q_\alpha$).

### 3. `A = 5` (`⁵He / ⁵Li`) & `⁸Be` Unbinding vs Smooth Liquid-Drop No-Go
- **Pauli shell jump ($A = 5$):** Under $1s_{1/2}$ `K_4` saturation ($2 \times 2 = 4$), the QOU RMF parameters give $S_p(^5\mathrm{Li}) = -25.507\;\mathrm{MeV} < S_n(^5\mathrm{He}) = -24.713\;\mathrm{MeV} < 0$.
- **$^8\mathrm{Be} \to 2\,^4\mathrm{He}$ cluster unbinding vs smooth no-go:** Two touching $K_4$ tetrahedra give $Q_\alpha(^8\mathrm{Be}) = +1.358\;\mathrm{MeV} > 0$, whereas QOU's smooth FCC liquid-drop projection ($a_s / a_C = 25.057 > 4$) is algebraically forced to overbind $^8\mathrm{Be}$ by $B_{\mathrm{LD}}(8,4) - 2 B_{\mathrm{LD}}(4,2) = +16.543\;\mathrm{MeV} > 0$ (`a5_and_be8_unbinding_and_smooth_nogo`).

---

## Honest Open Boundary (`fake_retirements = 0`)
`N43` and `N47` remain active/conditional (`N43N47WignerDeformationUnbindingPremise`, zero global instances). Three concrete dynamical derivations remain open for sub-5% $Q_\beta^- / Q_\alpha$ closure: (1) microscopic localized $N \approx Z$ Wigner damping range, (2) few-body continuum resonance cancellations for $^5\mathrm{He}$ and $^8\mathrm{Be}$ (`91.8 keV` above $2\alpha$), and (3) self-consistent blocked deformed single-particle orbitals.
