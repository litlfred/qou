# Target 5 Heavy-$A$ Synthesis: N44 Edge-Share Hinge Reduction, Slater Coulomb Exchange, Pauli-Switch Pairing, and Canted-AFM $(1-I^2)$ Symmetry (comparison only)

> **Status (owner card 2027-01-01 16:46:30Z, "Move them to comparisons").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive, so its numbers carry two selected parameters. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. Its scorecard rows now sit in the comparison section (§3.8) of `ACCURACY.md`. The numbers below are kept as a record.


- **Date:** 2026-12-30
- **Branch:** `antigravity/binding-target5-heavy-a-2026-12-30`
- **Lean Module (v4.35.0):** [`folio/quantum-observable-universe/lean/QOU/Nuclear/Target5HeavyAN44HingeExchangeSynthesis.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/Target5HeavyAN44HingeExchangeSynthesis.lean) (pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`, zero `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]` only)
- **85-dps Probe:** [`computations/nuclear/target5_heavy_a_n44_hinge_exchange_synthesis_probe.py`](../../computations/nuclear/target5_heavy_a_n44_hinge_exchange_synthesis_probe.py) (`95`-dps `mpmath` + `105`-dps `flint.arb`, `85`-dps serialized output, zero `float64`, `QOU_WITNESS_STRICT_FLOAT64=1`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)
- **Certified Witness:** [`computations/nuclear/target5-heavy-a-n44-hinge-exchange-synthesis.witness.json`](../../computations/nuclear/target5-heavy-a-n44-hinge-exchange-synthesis.witness.json) (`allPassed = true`, `5/5` assertions passed)
- **Upstream References:** PR `#21677` (Step 10b, Coulomb exchange exposes `+28.87 MeV` heavy over-binding), PR `#21705` (Step 11, heavy-$A$ cell over-counting diagnostic), PR `#21604` (Pauli switch `PS1` for odd–odd pn residual), `MathlibExt/CellSplit.lean` / `docs/audits/2026-12-29-n44-narrowed.md` (N44 edge-gluing share $s(e) = u^{4-k(e)}/[2]_q$), `docs/audits/2026-12-29-light-heavy-one-binding-model.md` (`L3` 3-term closed-$T_d$ projection), `docs/audits/2026-12-25-nuclear-wave19-nuclear-pairing-odd-even-staggering-and-bcs-gap.md` (`3 w_tet / \sqrt{A}`), and `wave2_cm_recoil_bohr_wheeler_2548_probe.py`.

---

## 1. Problem Statement

Steps 9–11 of the Target 5 investigation (`2026-12-29-strand-recoil-and-site-spread.md`, PRs `#21677` and `#21705`) established two sharp findings on the recoil-free Wave-2 nuclear binding model (`L1_no_recoil`, which removes the unruled `-(3/4) ħω_0` harmonic-oscillator recoil that gave `29.6%` error on $A = 2\text{--}16$):

1. **Missing Coulomb exchange (`#21677`, Step 10b):** The model's Coulomb coefficient `coul_c0 = 0.73291 MeV` matches the uniform-sphere direct value `c_1 = 0.73715 MeV` on `r_{0,\mathrm{FCC}} = 1.17206 fm` to `0.57%`, confirming that Coulomb exchange is omitted. Adding the derived Slater exchange term $E_C^{\mathrm{ex}} = (c_1 Z - c_4 Z^{4/3}) A^{-1/3}$ ($c_4 = 0.56289\;\mathrm{MeV}$) exposes a volume-shaped heavy-$A$ over-binding of **`+28.87 MeV`** at $A = 151\text{--}270$ (`rms A >= 50 = 24.11 MeV`).
2. **Cell over-counting diagnostic (`#21705`, Step 11):** Dropping hinges completely (`K1`) removes `59.14 MeV` at $A = 151\text{--}270$ (over-correcting to `-30.27 MeV`), while least-squares diagnostics showed that removing `51.2%` of hinges (or `3.0%` of faces / `11.3%` of tetrahedra) collapses `rms A >= 50` from `24.11` to `3.4–3.8 MeV`. Step 11 rightly noted that picking a factor of `1/2` to match the data would be fitting, and asked for a derived corpus reason first.

## 2. Derived Synthesis (Zero Fitted Parameters, `selected = "none"`)

Four corpus-derived mechanisms — each already proved or established upstream with zero free parameters — resolve the `+28.87 MeV` heavy-$A$ over-binding while simultaneously cutting full-atlas binding (with zero spurious CM recoil), bare two-mass `1,009` $Q_{\beta^-}$, bare two-mass `1,051` $Q_\alpha$, and `37` $T = 1/2$ mirror doublets:

1. **N44 edge-gluing share applied uniformly to FCC edge-hinges (`Sh_n44`, `MathlibExt.CellSplit` + `#21705`):**
   In `_eval_closed_td_fcc_95dps`, every FCC edge $e = (i, j)$ shared by $k = n_t + n_o$ cells carries the N44 edge share $s(e) = u^{4-k}/[2]_q$ ($u^2 = q_0$; in bulk $k = 4 \implies s_4 = 1/[2]_{q_0} = 0.49729055$). `Se_tot` and `Se_inter` multiplied every edge by $s(e)$, whereas `Sh_tot` — tetrahedral hinges living on those exact shared edges $(i, j)$ — omitted $s(e)$. Applying $s(e)$ uniformly to edge-hinges removes $1 - 1/[2]_{q_0} = 50.27\%$ of bulk hinge weight, lowering bulk saturation energy from `16.1345` to **`15.8181 MeV/nucleon`** ($\Delta a_V = 0.31644\;\mathrm{MeV}$, proved strictly positive in Lean via `n44_hinge_strictly_reduces_bulk_vol`) and updating Walecka QHD-I RMF spin–orbit coupling consistently from `C_SO = 0.067044` to **`0.066134`**.
2. **Derived Slater Coulomb exchange (`#21677`):**
   Adding $E_C^{\mathrm{ex}} = (c_1 Z - c_4 Z^{4/3}) A^{-1/3}$ on `r_{0,\mathrm{FCC}}` restores the Hartree–Fock $c_1 Z^2 - c_4 Z^{4/3}$ Coulomb form (`coulomb_direct_plus_exchange_eq_hf`) and cuts the `37`-mirror-doublet Coulomb median error nearly in half from **`3.726%` → `1.920%`** (`mirror_exchange_reduces_split`), while maintaining exact `0.0` strong mirror symmetry across all 8 arms.
3. **3-term closed-$T_d$ FCC leptodermous projection (`all3`, $A \ge 4$) + Canted-AFM $(1 - I^2)$ (`x2`) + exact 6-vertex bitetrahedron isospin weight:**
   Retaining the cubic $A^{1/3}$ curvature term (`all3`, `L3` of `2026-12-29-light-heavy-one-binding-model.md`) restores the exact $dB/dA$ slope (collapsing $Q_\alpha$ signed median from `+0.382 MeV` to `-0.023 MeV`). Classical Canted-AFM $(1 - I^2)$ (`x2`) removes the multi-body `+2|N-Z|` Wigner overshoot that gave `+474 keV` bias in $Q_{\beta^-}$. Additionally, two balanced $p^2 n^2$ tetrahedra sharing an FCC edge have **6 vertices**, not 8; summing over the shared edge's `pn`/`pp`/`nn` states gives exact probability $32((2pq)^3 + p^2 q^4 + q^2 p^4) = u^2(2 + 3u)$ (`bitet_balanced_raw_eq`), i.e., normalized factor $u^2(2 + 3u)/5$ instead of $u^4$.
4. **Pauli-switch odd–odd pn residual (`#21604` `PS1`) + Kramers odd–even shell deduplication:**
   Measuring the 3-point odd–even stagger inside the raw Nilsson shell correction `sh` shows an intrinsic Kramers single-particle sawtooth of `1.75 MeV / sqrt(A)` median (`2.43 MeV / sqrt(A)` mean). Deduplicating that sawtooth at odd $Z, N$ via even-neighbor midpoints (`kramers_sawtooth_midpoint_dedup_cleared2`, preserving exact `0.0` strong mirror symmetry) allows the full Wave-19 derived pairing scale `3 w_tet / sqrt(A) = 11.853 / sqrt(A) MeV` and the `#21604` Pauli switch `PS1` ($r/\Delta = 2w - (1-w)c_1$, $g = 2/(2j+1)$ on shared $j$-subshells) to act cleanly without double-counting.

---

## 3. Certified 85-dps Pre-Structured 8-Arm Ablation Table (`cm = 0` Across All Arms)

All numbers below are exact from `computations/nuclear/target5-heavy-a-n44-hinge-exchange-synthesis.witness.json` (`max_stage_t2_and_sum_rule_resid = 4.31e-95`, `max_flint_eig_rad = 1.27e-100`, `max_strutinsky_resid = 1.40e-103`, `max_mirror_strong_diff = 0.0` across all 8 arms and 37 doublets):

| Arm (`cm = 0`, `0` fit, `selected = none`) | $B_{2542}$ med | $A\text{ 2–16}$ | $A\text{ 17–56}$ | $A\text{ 57–150}$ | $A\text{ 151–270}$ | $\langle\Delta B\rangle_{151\text{–}270}$ (MeV) | $\mathrm{RMS}_{A\ge 50}$ (MeV) | $Q_{\beta^-}$ (`1,009`) | $Q_\alpha$ (`1,051`) | $S_{2p}$ | Mirror (`37`) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `arm_0_L1_no_recoil_ref` (Step 10/11 ref) | `0.5080%` | `8.29%` | `1.01%` | `0.645%` | `0.390%` | `+5.33` | `5.88` | `19.62%` | `15.25%` | `6.15%` | `3.73%` |
| `arm_1_L1_slater_coulomb_exchange` (`#21677`) | `1.9738%` | `7.45%` | `2.12%` | `2.038%` | `1.885%` | **`+28.87`** | **`24.11`** | `24.84%` | `16.05%` | `8.87%` | **`1.92%`** |
| `arm_2_n44_edge_share_hinges_heavy2` (`+ Sh_n44`) | `0.2760%` | **`7.30%`** | `1.13%` | `0.472%` | **`0.114%`** | **`-0.44`** | `3.93` | `19.53%` | `15.99%` | `6.15%` | **`1.92%`** |
| `arm_3_all3_canted_afm_x2_kramers` (`all3 + x2 + 2w_tet`) | `0.2356%` | `8.82%` | `1.35%` | `0.252%` | `0.168%` | **`+0.28`** | `3.01` | **`13.93%`** | `13.47%` | `5.18%` | **`1.92%`** |
| `arm_4_all3_canted_afm_x2_ps1` (`arm_3 + #21604 PS1`) | `0.2346%` | `9.34%` | `1.37%` | `0.249%` | `0.167%` | `+0.32` | `2.99` | `14.47%` | `13.53%` | `5.19%` | **`1.92%`** |
| `arm_5_all3_canted_afm_dedup_p3_ps1` (`dedup + 3w_tet + PS1`) | **`0.2199%`** | `12.23%` | `1.68%` | `0.226%` | `0.162%` | **`+0.47`** | **`2.90`** | **`13.64%`** | **`12.90%`** | **`5.17%`** | **`1.92%`** |
| `arm_6_all3_canted_afm_6v_hinge_p3_ps1` (`+ 6v bitet`) | **`0.1981%`** | `12.27%` | `1.72%` | **`0.172%`** | `0.141%` | `+1.94` | `3.36` | `14.34%` | `13.11%` | `5.27%` | **`1.92%`** |
| `arm_7_kenyon_reeb_crosscheck` (`C_K(q_0)` on `arm_3`) | `0.2362%` | `8.86%` | `1.35%` | `0.257%` | `0.165%` | `+0.31` | `3.00` | `14.01%` | `14.36%` | `5.15%` | **`1.92%`** |

## 4. Tier-1 Exact QOU Algebra vs Tier-2 Imported Continuum Provenance

Per the strict provenance boundary:
- **Tier-1 (Exact QOU Algebraic / Simplicial Substrate, `[CommRing R]` proved):**
  - FCC simplicial cell counts and N44 edge-gluing share $s(e) = u^{4-k(e)}/[2]_q$ (`MathlibExt.CellSplit`, bulk $s_4 = 1/[2]_{q_0} = 0.49729055$) applied uniformly to edges and edge-hinges (`n44_hinge_volume_reduction_cleared`, `n44_hinge_strictly_reduces_bulk_vol`);
  - Dilogarithm bond/cell weights $b_{pn}, b_{\mathrm{like}}, w_{\mathrm{face}}, w_{\mathrm{tet}}, w_{\mathrm{hinge}}, w_{\mathrm{oct}}$ from $(m_e, q_0)$ alone;
  - Exact 6-vertex shared-edge bitetrahedron balanced-isospin probability $32((2pq)^3 + p^2 q^4 + q^2 p^4) = u^2(2 + 3u)$ (`bitet_balanced_raw_eq`, `bitet_strictly_gt_independent_u4`);
  - Classical Canted-AFM $(1 - I^2)$ isovector weighting (`x2`), Pauli-switch odd–odd residual `PS1` ($r/\Delta = 2w - (1-w)c_1$ from `Λ²(C² ⊗ C²)` exterior square), and Kramers midpoint odd–even deduplication (`kramers_sawtooth_midpoint_dedup_cleared2`).
- **Tier-2 (Imported Continuum / Many-Body Physics Using Zero-Fit QOU Scales, Clearly Flagged):**
  - Walecka QHD-I relativistic mean-field saturation solve for `C_SO^RMF(a_vol = 15.818 MeV/A) = 0.066134` (cross-checked in `arm_7` against Tier-1 Kenyon–Reeb $C_K(q_0) = 0.067107$);
  - 4th-order Hermite–Gaussian Strutinsky + deformed PN3 Nilsson shell/deformation tables (`hbar * omega_0(A)`) and Bohr–Wheeler quadrupole Coulomb softening `1 - (1/5) alpha_2^2`;
  - Local-density Slater Coulomb exchange `E_C^ex = (c_1 Z - c_4 Z^{4/3}) A^{-1/3}` on `r_{0,\mathrm{FCC}}` (`#21677`), Fermi-gas Pauli kinetic symmetry energy `a_kin = eps_F(rho_FCC)/3` with Weyl surface correction, and Roberts–Dirac–Schwinger TFSD neutral-atomic electron binding.

## 5. Key Takeaways & Honest Scope

- **Heavy-$A$ `+28.87 MeV` over-binding closed without fitting or spurious recoil:** Applying the N44 edge-gluing share $s(e) = u^{4-k}/[2]_q$ uniformly to edge-hinges closes `98.5%` (`arm_2`: `+28.87 → -0.44 MeV`, `A 151–270 = 0.114%`, `A 2–16 = 7.30%`), `99.0%` (`arm_3`: `+0.28 MeV`), and `98.4%` (`arm_5`: `+0.47 MeV`, collapsing `RMS A >= 50` by **`8.31×`** from `24.11` to `2.90 MeV`).
- **Simultaneous zero-recoil $Q_\alpha$ and $Q_{\beta^-}$ record collapse:** `arm_5` achieves **`12.90%`** bare two-mass `1,051` $Q_\alpha$ (`-23 keV` signed median, `12.94%` on actinides $A \ge 217$ — beating Wave-2's `14.73%` and production selected `17.93%`) alongside **`13.64%`** bare two-mass `1,009` $Q_{\beta^-}$ (`ee = 14.84%`, `oo = 13.43%`, `odd-A = 13.23%`, `-59 keV` signed median), **`0.2199%`** binding (`19.38 ppm` rest mass, `2,133/2,542 ≤ 0.5%`), **`5.17%`** $S_{2p}$, and **`1.92%`** mirror Coulomb (`0.0` strong mirror). `arm_6` breaks below **`0.20%`** (`0.1981%`, `17.77 ppm`) full-atlas binding with zero CM recoil.
- **Open scope & remaining gaps (Conditional, `selected = "none"`):**
  - All arms remain **Conditional** on the existing FCC simplicial weights, N44 edge-share law (`MathlibExt.CellSplit`), Walecka QHD-I RMF / Kenyon–Reeb spin–orbit closure, and `3 w_tet / \sqrt{A}` pairing scale.
  - While `arm_2` meets Target 5's `A 2–16 <= 10%` (`7.30%`) and `A 151–270 <= 0.12%` (`0.114%`) gates simultaneously with zero CM recoil (overall `0.276%` vs `0.20%` Target 5 gate), and `arm_6` breaks the `0.20%` overall gate (`0.198%`, with `A 151–270 = 0.141%` and `A 2–16 = 12.27%`), no single arm simultaneously satisfies all three Target 5 P4 thresholds (`A 2–16 <= 10%`, `A 151–270 <= 0.12%`, `all <= 0.20%`).
  - As noted in `2026-12-29-n44-narrowed.md`, deriving the hinge edge-share from a full Turaev–Viro 6j/cell-gluing diagram (rather than extending N44's edge share from edges to edge-hinges) remains an open mathematical derivation target.
