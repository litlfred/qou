# Track-2 Pillar 9: Generic-QOU `(N_g, N_H)` Yukawa / Flavor-Parameter Exhaustion, Tree-Level FCNC Explosion (`N_H = 1` Uniqueness Lock), & Jarlskog Commutator Audit

**Date:** 2026-12-30  
**Lean 4 Target (`v4.35.0`, Stage-`T2`):** [`QOU.StandardModel.GenericQOUFlavorYukawaParameterExhaustionAndFCNCBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/GenericQOUFlavorYukawaParameterExhaustionAndFCNCBridge.lean)  
**Dual-Engine Witness (`130/120`-dps → `85`-dps, `0` quadratures):** [`generic-qou-flavor-yukawa-exhaustion-fcnc.witness.json`](../../computations/standard_model/generic-qou-flavor-yukawa-exhaustion-fcnc.witness.json)  
**Producer Script:** [`generic_qou_flavor_yukawa_exhaustion_fcnc_probe.py`](../../computations/standard_model/generic_qou_flavor_yukawa_exhaustion_fcnc_probe.py)  
**Protocol:** **Zero Standard-Model assumptions up front** (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`)

---

## 1. Executive Summary

This audit exhausts the entire Yukawa and flavor-parameter space of a completely general `(N_g, N_H)` gauge theory—with $N_g \ge 1$ fermion generations and $N_H \ge 1$ Higgs scalar doublets—purely over `[CommRing R]` and $\mathbb{N}$, proving why **`(N_g = 3, N_H = 1)`** sits at the exact algebraic intersection of **minimal non-zero Kobayashi–Maskawa CP violation** and **automatic zero-tree-level-FCNC natural flavor conservation**:

1. **Exact Generic-`(N_g, N_H)` Quotient Counting (`N_H = 1` Exhaustion & `N_g = 3` Minimal-CP Uniqueness):**
   - For any `N_g ≥ 1` at `N_H = 1`, modding $U(N_g)^3 / U(1)_B$ out of the $4 N_g^2$ real quark Yukawa entries yields **`N_g² + 1`** physical parameters (`2 N_g` masses + `N_g(N_g - 1)/2` CKM angles + `(N_g - 1)(N_g - 2)/2` CP phases = `2, 5, 10, 17, 26` for `N_g = 1..5`).
   - In the lepton sector at `N_H = 1`: Dirac neutrinos give `N_g² + 1` (`10` at `N_g = 3`, total **`20`**); Majorana Weinberg $d = 5$ neutrinos break $U(1)_L$ completely and add $N_g - 1$ Majorana phases, giving `N_g² + N_g` (`12` at `N_g = 3`, total **`22`**).
   - **Minimal CP Uniqueness:** `N_CP(N_g) = 0 ↔ N_g ∈ {1, 2}`, `1 ≤ N_CP(N_g) ↔ 3 ≤ N_g`, and **`N_CP(N_g) = 1 ↔ N_g = 3`**.
2. **Exact Glashow–Weinberg–Paschos Tree-Level FCNC Absence at `N_H = 1` vs. UNWANTED Multi-Doublet Explosion (`N_H ≥ 2`):**
   - At `N_H = 1`, bi-unitary diagonalization of $M = v Y$ forces $v\,Y^{\mathrm{phys}}_{ij} = 0$ for **all** $i \ne j$ and **all** $N_g$ (`0` tree-level neutral-Higgs FCNCs!).
   - **UNWANTED TERMS FLAGGED FOR `N_H ≥ 2`:** Every additional Higgs doublet ($N_H \to N_H + 1$) injects **`+4 N_g²`** real quark Yukawa parameters (**`+36`** at `N_g = 3`) and **`+8 N_g²`** total Dirac quark+lepton parameters (**`+72`** at `N_g = 3`, jumping from `20 → 92` Dirac / `22 → 94` Majorana!). Over `[CommRing R]` in the diagonal mass eigenbasis $M = v_1 Y_1 + v_2 Y_2 = \mathrm{diag}(m_i)$, the orthogonal heavy neutral scalar $Y_\perp = -v_2 Y_1 + v_1 Y_2$ obeys the exact commutator obstruction:
     $$(m_i - m_j)\,(Y_\perp)_{ij} = (v_1^2 + v_2^2)\,[Y_1, Y_2]_{ij}.$$
     Whenever $[Y_1, Y_2]_{ij} \ne 0$, tree-level $\Delta F = 2$ ($K^0\text{–}\bar{K}^0$, $D^0\text{–}\bar{D}^0$, $B_{d,s}\text{–}\bar{B}_{d,s}$) and $\Delta F = 1$ ($\mu \to e \gamma$) FCNCs are algebraically forced—requiring $M_{H^0} \gtrsim 1.6 \times 10^4\;\mathrm{TeV}$ (`6.5 × 10⁴ × v_EW`) for generic $O(1)$ couplings and still $M_{H^0} \gtrsim 1.93\;\mathrm{TeV}$ even under Cheng–Sher geometric suppression unless an ad-hoc discrete $\mathbb{Z}_2$ Glashow–Weinberg symmetry is imposed!
3. **Exact Jarlskog `3 × 3` Commutator Determinant & `N_g = 2` vs. `N_g = 3` CP-Parity Theorem:**
   - Proved over `[CommRing R]`: $\det([\mathrm{diag}(u_1, u_2, u_3), H_d]) = (u_1 - u_2)(u_2 - u_3)(u_3 - u_1)(h_{12} h_{23} h_{31} - h_{13} h_{32} h_{21})$, vanishing unconditionally under any up-type degeneracy, any real symmetric $H_d$, OR any down-type degeneracy (rank-1 off-diagonal structure $h_{ij} = \delta a_i b_j$). Under CP ($C \mapsto -C^T$), $\det(-C^T) = (-1)^{N_g}\det(C)$ is **CP-EVEN for $N_g = 2$** ($\det(C) - \det(-C^T) = 0$ identically) and **CP-ODD for $N_g = 3$**.
   - On PDG 2024 quark masses & CKM angles (`Max FLINT vs. mpmath = 2.85 × 10⁻¹¹⁶`): $J_{\mathrm{CP}} = 3.117 \times 10^{-5}$, $|\det(-i[H_u, H_d])| / v^{12} = 4.816 \times 10^{-24}$, and $|\det(-i[H_u, H_d])| / (100\;\mathrm{GeV})^{12} = 2.36 \times 10^{-19}$.
4. **QOU Compression Accounting & Honest Quarantine (`fake_retirements = 0`):**
   - Compresses `22` (Majorana) / `20` (Dirac) free SM flavor parameters—and avoids the `+72` unwanted 2HDM explosion—to QOU's `0`-free-parameter Bring-surface realization, while explicitly quarantining downstream F-table rows `F3`, `F9`, and `F10` in zero-global-instance `GenericQOUFlavorFCNCQuarantinePremise`.

---

## 2. Stage-`T2` Lean 4 `v4.35.0` Formalization Summary

File: [`GenericQOUFlavorYukawaParameterExhaustionAndFCNCBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/GenericQOUFlavorYukawaParameterExhaustionAndFCNCBridge.lean) (registered alphabetically in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean)).

| Section | Lean Declaration | Mathematical Content |
| :--- | :--- | :--- |
| §1 | `single_higgs_flavor_parameter_exhaustion_identities` | Exact cleared identities for quark (`N_g² + 1`) and Majorana lepton (`N_g² + N_g`) counts for ALL $N_g \ge 1$, plus `N_CP = 0 ↔ N_g ∈ {1, 2}`, `1 ≤ N_CP ↔ 3 ≤ N_g`, and **`N_CP = 1 ↔ N_g = 3`**. |
| §1 | `single_higgs_flavor_table_ng1_to_ng5` | Certified `N_g = 1..5` quark (`2, 5, 10, 17, 26`), Dirac total (`4, 10, 20, 34, 52`), and Majorana total (`4, 11, 22, 37, 56`) counts. |
| §2 | `glashow_weinberg_paschos_nh1_fcnc_absence` | Over `[CommRing R]` for arbitrary `Fintype ι`: `M = v • Y` diagonalized by `(U_L, U_R)` forces `v * Y_phys i j = 0` for all `i ≠ j` (`0` tree-level FCNCs). |
| §2 | `multi_higgs_parameter_explosion_and_fcnc_commutator_obstruction` | Proves `+4 N_g²` quark / `+8 N_g²` total Dirac parameter explosion per extra doublet (`+36` / `+72` at `N_g = 3`) AND exact 2HDM commutator identity `(m_i - m_j) Y_⊥,ij = (v₁² + v₂²) [Y₁, Y₂]_{ij}` over `[CommRing R]`. |
| §3 | `jarlskog_3x3_commutator_determinant_and_degeneracy_vanishing` | Proves exact $3 \times 3$ Jarlskog determinant factorization, vanishing under up-degeneracy / symmetric $H_d$ / rank-1 down-degeneracy, and exact $N_g = 2$ CP-even vs. $N_g = 3$ CP-odd determinant parity. |
| §4 | `qou_bring_compression_accounting` & `GenericQOUFlavorFCNCQuarantinePremise` | Certifies `20 / 22` vs. `92 / 94` compression accounting and zero-global-instance quarantine of PDG FCNC bounds & downstream `F3`, `F9`, `F10`. |

---

## 3. Dual-Engine `130/120`-dps Certified Tables (`Max FLINT vs. mpmath = 2.85 × 10⁻¹¹⁶`, `0` Quadratures)

### 3.1 Generic-`(N_g, N_H)` Flavor-Parameter Exhaustion Table

| $N_g$ | $N_H = 1$ Quarks | Angles / CP Phases | $N_H = 1$ Dirac Total | $N_H = 1$ Majorana Total | $N_H = 2$ Quarks (`Δq`) | $N_H = 2$ Dirac Total (`Δtot`) | $N_H = 3$ Dirac Total (`Δtot`) |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `1` | `2` | `0` / `0` | `4` | `4` | `6` (`+4`) | `12` (`+8`) | `20` (`+16`) |
| `2` | `5` | `1` / `0` | `10` | `11` | `21` (`+16`) | `42` (`+32`) | `74` (`+64`) |
| **`3`** | **`10`** | **`3` / `1` (MINIMAL CP)** | **`20`** | **`22`** | **`46` (`+36`)** | **`92` (`+72`)** | **`164` (`+144`)** |
| `4` | `17` | `6` / `3` | `34` | `37` | `81` (`+64`) | `162` (`+128`) | `290` (`+256`) |
| `5` | `26` | `10` / `6` | `52` | `56` | `126` (`+100`) | `252` (`+200`) | `452` (`+400`) |

### 3.2 Tree-Level FCNC Scale Explosion (`N_H = 2`) & Jarlskog Determinant Benchmark (PDG 2024 Boundary)

- **Jarlskog CP Invariant & Electroweak Suppression:**
  - $J_{\mathrm{CP}} = 3.1170 \times 10^{-5}$,
  - $|\det(-i[M_u M_u^\dagger, M_d M_d^\dagger])| / v^{12} = 4.8155 \times 10^{-24}$,
  - $|\det(-i[M_u M_u^\dagger, M_d M_d^\dagger])| / (100\;\mathrm{GeV})^{12} = 2.3578 \times 10^{-19}$ (Shaposhnikov electroweak baryogenesis ceiling).
- **2HDM Tree-Level $\Delta F = 2$ FCNC Lower Bounds ($N_H = 2$ without ad-hoc $\mathbb{Z}_2$, vs. `0` tree-level FCNCs at $N_H = 1$):**
  - Generic $O(1)$ non-commuting $Y_{\perp, ds}$ ($K^0\text{–}\bar{K}^0$ CP violation): $M_{H^0} \gtrsim \mathbf{1.60 \times 10^4\;\mathrm{TeV}}$ (**`64,983 × v_EW`**).
  - Cheng–Sher geometric ansatz ($|Y_{\perp, ij}| = \sqrt{2 m_i m_j}/v$): $M_{H^0} \gtrsim \mathbf{1.93\;\mathrm{TeV}}$ ($K^0\text{–}\bar{K}^0$), **`0.66 TeV`** ($D^0\text{–}\bar{D}^0$), **`0.50 TeV`** ($B_s\text{–}\bar{B}_s$).

---

## Literature

1. **M. Kobayashi & T. Maskawa**, *"CP-Violation in the Renormalizable Theory of Weak Interaction"*, *Prog. Theor. Phys.* **49**, 652–657 (1973).
2. **S. L. Glashow & S. Weinberg**, *"Natural Conservation Laws for Neutral Currents"*, *Phys. Rev. D* **15**, 1958–1965 (1977).
3. **E. A. Paschos**, *"Diagonal Neutral Currents"*, *Phys. Rev. D* **15**, 1966–1972 (1977).
4. **C. Jarlskog**, *"Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal CP Nonconservation"*, *Phys. Rev. Lett.* **55**, 1039–1042 (1985).
5. **T. P. Cheng & M. Sher**, *"Mass-Matrix Ansatz and Flavor Nonconservation in Models with Multiple Higgs Doublets"*, *Phys. Rev. D* **35**, 3484–3491 (1987).
6. **M. E. Shaposhnikov**, *"Baryon Asymmetry of the Universe in Standard Electroweak Theory"*, *Nucl. Phys. B* **287**, 757–775 (1987).
7. **A. Santamaria**, *"Masses, Mixings, Yukawa Couplings and Their Symmetries"*, *Phys. Lett. B* **305**, 90–97 (1993) [hep-ph/9302301].
8. **G. C. Branco, P. M. Ferreira, L. Lavoura, M. N. Rebelo, M. Sher, & J. P. Silva**, *"Theory and Phenomenology of Two-Higgs-Doublet Models"*, *Phys. Rep.* **516**, 1–102 (2012) [arXiv:1106.0034].
9. **S. Navas et al. (Particle Data Group)**, *"Review of Particle Physics"*, *Phys. Rev. D* **110**, 030001 (2024).
