# Audit Note: General QOU Calibration-Count Theorem $N_{\mathrm{cal}}(\mathrm{QOU}) = 2 + k_{\mathrm{conf}}^{(\text{light-quark})} + (m_{\mathrm{irr}} - 1)$

- **Date:** 2026-12-30
- **Lean 4.35.0 Module (Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℕ`):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/GeneralQouCalibrationCountBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/GeneralQouCalibrationCountBridge.lean)
  (registered in `folio/quantum-observable-universe/lean/QOU.lean`; compiled with `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`, `0` errors, `0` warnings, `0` `sorry`, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` `Module`/`→ₗ[`/`[Field]`/`saddle`/`sorry`/`axiom`/`push_neg` hits, `0` global instances, `nonexact-compute-audit = {}`).
- **Direct Paper Integration (`5` block pairs updated, `0` voice leaks, `0` `.jsonld` breakage, `check-ts-string-escapes: PASS`):**
  - Volume 2 (`folio/meqou-geometry-and-mass/`, strictly particle-free): `brings-surface/cohomological-embedding-hodge.{md,ts}`
  - Volume 3 (`folio/meqou-standard-model/`): `mass-habiro-plancherel/equivariant-hodge-moduli-calibration-reading.{md,ts}`, `mass-habiro-plancherel/calibration-cohomology-alignment.{md,ts}`, `knots-particles-confinement/three-calibration-discipline.{md,ts}`, `mass-theory/three-calibration-inputs-context.{md,ts}`.
- **Governance:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`. All existing theorem IDs, `lean.ref` anchors, citations, and `.jsonld` sidecars preserved identically (`authorNotes`-only `.ts` additions).

---

## 1. Executive Summary

This note formalizes in pure Stage-`T2` Lean `v4.35.0` and integrates directly into Volumes 2 and 3 the **General QOU Calibration-Count Theorem** governing arbitrary Quantum Observable Universes (QOUs) equipped with a finite list of gauge sectors and a compact genus-$g$ Riemann surface $\Sigma_g$ whose real first cohomology $H^1(\Sigma_g; \mathbb{R})$ splits into $m_{\mathrm{irr}} \ge 1$ distinct $G$-isotypic irreducible Hodge blocks under $G \le \operatorname{Aut}(\Sigma_g)$:

$$
N_{\mathrm{cal}}(\mathrm{QOU}) \;=\; 2 + k_{\mathrm{conf}}^{(\text{light-quark})} + (m_{\mathrm{irr}} - 1) \;=\; (1 + m_{\mathrm{irr}}) + k_{\mathrm{conf}}^{(\text{light-quark})}.
$$

### Exact Origin of Each Term

1. **`2` Universal Calibrations (`Cal_unit` + `Cal_q`):**
   - `1` overall physical unit scale (`Cal_unit`, e.g. $m_e$ in the Standard Model),
   - `1` primary imaginary Hodge modulus $\operatorname{Im}\tau_1$ fixing the aether deformation parameter $q > 1$ (`Cal_q`). Over any `[CommRing R]` with $qp = 1$ (`single_cal_q_locks_all_koszul_sectors`), this single parameter simultaneously locks the chiral lepton Koszul determinant $(1 - p)^2$ ($q^2(1 - p)^2 = (q - 1)^2 = q K_{W,W^*}$), the self-dual shift-Laplacian $K_{W,W^*} = [2]_q - 2$, the photon-twisted Koszul determinant $[3]_q = 3 + K_{W,W^*}([2]_q + 2)$, and the Higgs residual excess $[3]_q^2 - 9 = K_{W,W^*}([2]_q + 2)([3]_q + 3)$.
2. **`k_conf^(light-quark)` Light-Quark Confinement-Cusp Calibrations:**
   - Each gauge sector contributes `1` independent $\mathrm{Vol}(\mathrm{Hopf}) = 0$ confinement-cusp calibration **if and only if** it is unbroken, asymptotically free ($r \ge 2$ and $8 N_{\text{light}} + n_s < 22 r$, matching `#21810`'s cleared $6 b_0 > 0$), **and** carries light fundamental matter ($N_{\text{light}} \ge 1$).
   - **Abelian sectors** ($r = 1$, `abelian_sector_contributes_zero_calibration`), **Higgsed sectors** ($\mathrm{SU}(2)_L$), and **pure Yang–Mills dark sectors** ($N_{\text{light}} = 0$, such as $\mathrm{SU}(7)_{\mathrm{dark}}$ with $6 b_0 = 154 > 0$, `pure_ym_sector_contributes_zero_calibration` & `adding_pure_ym_dark_sector_preserves_calibration_count`) contribute **`0`** calibrations!
3. **`m_irr - 1` Extra $G$-Isotypic Hodge-Block Moduli:**
   - Fixing the real structure on $m_{\mathrm{irr}} \ge 1$ distinct $G$-isotypic irreducible Hodge blocks of $H^1(\Sigma_g; \mathbb{R})$ yields `1 + m_irr = 2 + (m_irr - 1)` real moduli (`1` overall scale + `1` primary modulus $\operatorname{Im}\tau_1$ + `m_irr - 1` relative moduli between distinct blocks).
   - On Bring's curve ($\operatorname{Aut}(\Sigma_{\mathrm{Bring}}) = S_5$, $H^1(\Sigma_{\mathrm{Bring}}; \mathbb{R}) \cong 2(W \otimes \mathrm{sgn})$), $m_{\mathrm{irr}} = 1$, so $m_{\mathrm{irr}} - 1 = 0$ identically. This cleanly resolves the `2 + 1 = 3` counting noted in `calibration-cohomology-alignment.md` without forcing $\mathrm{Cal}_\pi$ into $H^1(\mathrm{Bring})$.

---

## 2. Minimality & BSM Calibration-Count Benchmarks (`sm_bring_and_bsm_calibration_benchmarks`)

| QOU Architecture | Sectors | $k_{\mathrm{conf}}^{(\text{light-quark})}$ | $m_{\mathrm{irr}}$ | $N_{\mathrm{cal}}$ | Delta vs SM + Bring |
|---|---|---:|---:|---:|---|
| Non-confining QOU on Bring | $\mathrm{U}(1)_Y \times \mathrm{SU}(2)_L^{\text{Higgs}}$ | `0` | `1` | **`2`** | Universal floor (`general_qou_calibration_count_ge_two`) |
| **Standard Model + Bring (`Aut = S_5`)** | $\mathrm{U}(1)_Y \times \mathrm{SU}(2)_L \times \mathrm{SU}(3)_C$ ($N_{\mathrm{gen}} = 3$) | **`1`** | **`1`** | **`3`** | **Unique confining minimum (`confining_minimum_three_iff`)** |
| **SM + Bring + pure-YM `SU(7)_dark`** | $+ \mathrm{SU}(7)_{\mathrm{dark}}$ ($N_{\text{light}} = 0$, $6 b_0 = 154$) | **`1`** | **`1`** | **`3`** | **`+0`** (`adding_pure_ym_dark_sector_preserves_calibration_count`) |
| SM + Bring + dark QCD / technicolor | $+ \mathrm{SU}(3)_{\mathrm{dark}}$ ($N_{\text{light}} \ge 1$) | `2` | `1` | **`4`** | **`+1`** (`adding_light_quark_confining_sector_adds_one_calibration`) |
| SM + lower-symmetry surface ($2$ blocks) | SM sectors, $H^1(\Sigma_g)$ splits into $2$ $G$-blocks | `1` | `2` | **`4`** | **`+1`** (`adding_hodge_isotypic_block_adds_one_calibration`) |

---

## 3. Lean 4 Declaration Inventory (`QOU.StandardModel.GeneralQouCalibrationCountBridge`)

All public declarations compile with zero errors, zero warnings, zero `sorry`, and `lean-best-practices-lint --fail-on minor` `0/0/0`:
- `GaugeSectorSpec`, `isAsymptoticallyFree`, `sectorCuspCalibration`, `kConfLightQuark`, `EquivariantHodgeSpec`, `mIrr`, `fixedRealHodgeModuliDim`, `unfixedHodgeModuliDim`, `GeneralQouSpec`, `generalQouCalibrationCount`
- `general_qou_calibration_count_decomposition` (`N_cal = (1 + m_irr) + k_conf`)
- `general_qou_calibration_count_ge_two` (`2 ≤ N_cal`)
- `general_qou_calibration_count_ge_three_of_confining` (`3 ≤ N_cal` whenever `1 ≤ k_conf`)
- `confining_minimum_three_iff` (`N_cal = 3 ↔ k_conf = 1 ∧ m_irr = 1`)
- `abelian_sector_contributes_zero_calibration`, `pure_ym_sector_contributes_zero_calibration`, `adding_pure_ym_dark_sector_preserves_calibration_count`
- `adding_light_quark_confining_sector_adds_one_calibration`, `adding_hodge_isotypic_block_adds_one_calibration`
- `sm_bring_and_bsm_calibration_benchmarks` (concrete SM + Bring, pure-YM `SU(7)_dark`, dark-QCD, and 2-block surface checks by `decide`)
- `single_cal_q_locks_all_koszul_sectors` (pure `[CommRing R]` inter-sector Koszul coupling lock across `(V, W, W^*)`)
- `GeneralQouCalibrationPremise` (`§3b-cond`, zero global instances) & `general_qou_calibration_count_capstone`

---

## Literature

Prior work surveyed across QOU's corpus (`folio/meqou-standard-model/mass-habiro-plancherel/equivariant-hodge-moduli-calibration-reading.md`, `calibration-cohomology-alignment.md`, `three-calibration-discipline.md`, `docs/audits/2026-12-30-generic-qou-strand-pullback-and-bsm-architecture.md`, `docs/audits/2026-12-30-nonabelian-koszul-asymptotic-freedom-and-wdark-adm.md`) and external references:

- **Farkas, H. M., & Kra, I. (1992).** *Riemann Surfaces* (2nd ed.), Graduate Texts in Mathematics **71**, Springer. (Hodge decomposition $H^1(\Sigma_g; \mathbb{C}) = H^{1,0} \oplus H^{0,1}$ and equivariant period matrices of compact Riemann surfaces with finite automorphism groups.)
- **Riera, G., & Rodríguez, R. E. (1992).** *The period matrix of Bring's curve*, Pacific J. Math. **154**(1), 179–200. (Equivariant $S_5$-isotypic structure of $H^1(\Sigma_{\mathrm{Bring}})$ and its single-parameter period family.)
- **Griffiths, P., & Harris, J. (1978).** *Principles of Algebraic Geometry*, Wiley. (Polarised weight-1 Hodge structures and Siegel upper half-space moduli for equivariant isotypic decompositions.)
- **Gross, D. J., & Wilczek, F. (1973).** *Ultraviolet behavior of non-Abelian gauge theories*, Phys. Rev. Lett. **30**, 1343–1346; **Politzer, H. D. (1973).** *Reliable perturbative results for strong interactions?*, Phys. Rev. Lett. **30**, 1346–1349. (One-loop asymptotic freedom criterion $6 b_0 = 22 r - 8 N_{\mathrm{gen}} - n_s > 0$ separating confining non-Abelian gauge sectors from Abelian sectors.)
- **Gell-Mann, M., Oakes, R. J., & Renner, B. (1968).** *Behavior of current divergences under $\mathrm{SU}_3 \times \mathrm{SU}_3$*, Phys. Rev. **175**, 2195–2199. (Chiral symmetry breaking and light-quark pseudo-Goldstone pion scale $m_\pi^2 \propto (m_u + m_d)\langle\bar q q\rangle / f_\pi^2$.)
- **Kribs, G. D., Roy, T. S., Terning, J., & Zurek, K. M. (2010).** *Quirky composite dark matter*, Phys. Rev. D **81**, 095001; **Bai, Y., & Schwaller, P. (2014).** *Scale of dark QCD*, Phys. Rev. D **89**, 063522. (Distinction between pure Yang–Mills dark sectors without light dark quarks and dark-QCD / technicolor sectors carrying light fundamental flavours.)
