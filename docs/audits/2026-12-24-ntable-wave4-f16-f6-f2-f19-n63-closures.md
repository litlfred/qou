# Wave-4 N-Table & F-Table Closure & Cross-Row Collapse Audit: `F16`, `F6`, `F19` ↔ `F2`, `N63`, and `N47`

**Date:** 2026-12-24  
**Scope:** Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic closures, cross-row collapses, and irreducible-root obstructions following PR #18922 (`NTableCrossRowEquivalences`), PR #18934 (owner-approved `N66`/`F14`/`F8` retirements, active count `16 → 15`), and PR #18942 (`F13`/`F21`/`F18`/`N70`).  
**Companion artifacts:**
- Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/NTableWave4F16F6F2F19N63Closures.lean` (imported in `QOU.lean`; pure Stage-T2 `[CommRing R]`, `0 sorry`, `0` custom axioms, `0 ℝ`/`ℂ`/`ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0` transcendental-boundary tokens)
- 85-dps producer: `computations/standard_model/ntable_wave4_f16_f6_f2_f19_n63_probe.py` (`probe-float64-guard --strict` CLEAN, zero `import math`)
- 85-dps witness: `computations/standard_model/ntable-wave4-f16-f6-f2-f19-n63-closures.witness.json` (`q0Anchor = "proton"`, `WORK_DPS = 95`, `OUT_DPS = 85`, `FLINT_DPS = 110`, `fitted_parameters = 0`, `selected = "none"`)

> **Register edit separation:** Per swarm coordination, this PR delivers only Lean proofs, the 85-dps witness, and this audit doc without editing `folio/quantum-observable-universe/introduction/intro-named-choices.md`, so Closure Batch #3 / #4 can enact register updates cleanly with zero merge conflicts.

---

## 1. Executive Classification of Wave-4 Rows

| Row | Pre-Wave-4 Status | Wave-4 Disposition | Proved Mathematical Basis |
|---|---|---|---|
| **`F19`** | Fit (Sweedler exponent $k_{4C} = 7$ in $M_{4C} = M_Z (q_0^2 - 1)^{-7}$) | **READY TO MERGE / RETIRE INTO `F2` (`F19 → F2`)** | `f2_f19_sweedler_geometric_mean_and_f16_lock`, `f19_e871_k6_amplification_gt_256`: With Sweedler step $s = q^2 - 1$ (identical to `F16`'s $(2,1)_+$ eigenvalue and obeying $s^2 = q^2 \lvert Q\rvert(\lvert Q\rvert + 4)$), the Pati–Salam geometric mean $M_{4C}^2 = M_Z M_R$ uniquely locks $k_{4C} = k_R / 2 = 7$ to `F2` ($k_R = 14$); moreover, for every strictly ordered ring with $1 < q$ and $1000 q \le 1112$ (containing $q_0 \approx 1.10998$), $256 s^4 < 1$, proving the $> 256\times$ $K_L \to \mu e$ rate amplification that excludes $k_{4C} = 6$ (at $q_0$, $s^{-4} \approx 344.87$). |
| **`F16`** | Reading (Covariant-derivative vertex word $J_k - 1$, $J_2 = \sigma_1 \sigma_0^2 \sigma_1$) | **ALGEBRAIC NON-VANISHING & CENTRALISER UNIQUENESS CLOSED** | `f16_centraliser_uniqueness_and_h_factor`, `f16_h3_spectrum_n5_n64_lock`, `f16_h3_all_blocks_nonzero_ordered`: Closes the non-vanishing gap noted in `YukawaCovariantVertexWords`: every classically vanishing element of the $H_2$-centraliser in $H_3$ factors uniquely through $J_2 - 1 = h(s_1 + s_1 s_0 s_1)$; all four irreducible $H_3(q)$ block eigenvalues (`q^4 - 1`, `q^2 - 1`, `q^{-2} - 1`, `q^{-4} - 1`) lock to `N5`'s Frohman–Gelca $q^c W_{\mathrm{FG}}(c)$ and are strictly nonzero (`qi^4 - 1 < qi^2 - 1 < 0 < q^2 - 1 < q^4 - 1`) for every $q > 1$; on Specht $(2,1)$, $\mathrm{tr}_{(2,1)}(J_2 - 1) = -\det_{(2,1)}(J_2 - 1) = \lvert Q\rvert(\lvert Q\rvert + 4)$ (`N64`) with universal $q^2$ thermal-step ratio $q^2(1 - q^{-2}) = q^2 - 1$. (The physical identification of $J_k - 1$ as the covariant derivative stays a Reading, matching `F15`.) |
| **`F6`** | Open (5 parameters: $L_{\mathrm{UV}}, L_{\mathrm{IR}}, N_\Phi, N_\chi, N_\Delta$) | **COLLAPSED FROM 5 PARAMETERS TO `F2` + 1 DISCRETE BIT** | `f6_btest_eliminates_uv_log_and_determinant_exact`, `f6_btest_det_strict_pos`: By the two-stage B-test, **both $u_U$ and $L_{\mathrm{UV}}$ are eliminated identically** ($L_{\mathrm{UV}}$ is an output of $u_3 - u_2$ and $L_{\mathrm{IR}}$); the exact $N_g$-independent determinant $\det(e_{\mathrm{LR}}, f_{\mathrm{SM},1}) = 13860 + 2640 N_\Phi + 630 N_\chi + 1140 N_\Delta \ge 13860 > 0$ for all nonnegative $(N_\Phi, N_\chi, N_\Delta)$; locking $N_\Phi = 1$ to `F18` and $L_{\mathrm{IR}}$ to `F2` leaves only the single discrete seesaw-breaking bit: triplet `(1,0,1)` ($\det = 17640$) vs. doublet `(1,1,0)` ($\det = 17130$). |
| **`N63`** | Active dependent (power-counting cut $D = 4$) | **NARROWED TO NON-INVERTIBLE MASS SCALE + GK-DIM 4 ALIGNMENT** | `n63_nonunit_mass_forces_cut_and_finiteness`, `n63_vac_koszul_dim_four_alignment`: Whenever nonzero dimensionless couplings are units, ANY single non-invertible positive-degree mass scale forces zero negative-degree couplings, the exact operator cut $w \le D$, and finiteness of coupled operator degrees (plus `F13` strand bound $N \le D s$). Simultaneously, the rank-2 vacuum algebra `Vac ⊗ Vac̄` (axiom 3(b)) obeys $6\binom{k+3}{3} = (k+1)(k+2)(k+3)$ ($\mathrm{GKdim} = 4$) and Koszul dual $(1 + t)^4$ vanishing identically above $D = 4$. |
| **`N47`** | Active root (nuclear length $d = \tfrac32\bar\lambda_\pi$, $a = \bar\lambda_\pi/2$) | **CONFIRMED IRREDUCIBLE ROOT + ALL 5 RATIOS LOCKED** | `n47_irreducible_root_and_five_ratio_lock`: Pairs the exact `SpacingRatioFree` no-go (mean $3a \ne 2a$ mode for regular $a$, so `N47` genuinely cannot collapse to $\mathrm{Cal}_\pi$ alone) with the exact derivation of all five downstream nuclear geometric and Yukawa screening ratios from the single mean-separation choice $d = 3a$ and $2a = \bar\lambda_\pi$. |

---

## 2. Certified Numerical Verification (85-dps `mpmath` + 110-dps `flint.arb`)

Verified across 5 patches $q \in \{101/100, 105/100, q_0, 1112/1000, 6/5\}$ (`q0Anchor = "proton"`, `WORK_DPS = 95`, `OUT_DPS = 85`, `FLINT_DPS = 110`, `fitted_parameters = 0`, `selected = "none"`):
- All 6/6 witness assertions PASS with exact zero SymPy symbolic residuals, algebraic residuals $< 10^{-85}$, and `flint.arb` 110-dps certified ball radii $< 10^{-95}$.
- At the proton-pinned ambient benchmark $q_0 = 1.10997858275138080759\dots$:
  - `F16` $(2,1)_+$ eigenvalue = `F2`/`F19` Sweedler step $s = q_0^2 - 1 = 0.23205245416676393126\dots > 0$, strictly ordered across all four $H_3(q)$ blocks;
  - `F16` Specht $(2,1)$ trace $\mathrm{tr}_{(2,1)}(J_2 - 1) = -\det_{(2,1)}(J_2 - 1) = \lvert Q\rvert(\lvert Q\rvert + 4) = 0.04370620853252198940\dots > 0$;
  - `F19` $k_{4C} = 6$ rate amplification $s^{-4} = (q_0^2 - 1)^{-4} = 344.869936155905363727\dots > 256$ (certified across all $1 < q \le 1112/1000$);
  - `F6` exact two-stage determinants: $13860$ (pure gauge), $17640$ (minimal custodial triplet seesaw `(1,0,1)`), $17130$ (minimal custodial doublet `(1,1,0)`).
  - Maximum algebraic residual: $1.86 \times 10^{-96}$; maximum `flint.arb` 110-dps certified ball radius: $3.85 \times 10^{-102}$.

---

## 3. Literature

1. **U. Amaldi, W. de Boer, and H. Fürstenau (1991).** "Comparison of grand unified theories with electroweak and strong coupling constants measured at LEP." *Physics Letters B* **260**(3–4), 447–455.
2. **D. Ambrose et al. [BNL E871 Collaboration] (1998).** "New limit on muon and electron lepton number violation from $K_L^0 \to \mu^\pm e^\mp$ decay." *Physical Review Letters* **81**, 5734–5737. (Experimental bound behind the `F19` $k_{4C} = 6$ exclusion.)
3. **C. Frohman and R. Gelca (2000).** "Skein modules and the noncommutative torus." *Transactions of the American Mathematical Society* **352**(10), 4877–4888.
4. **H. Georgi, H. R. Quinn, and S. Weinberg (1974).** "Hierarchy of interactions in unified gauge theories." *Physical Review Letters* **33**, 451–454.
5. **A. Giveon, L. J. Hall, and U. Sarid (1991); P. Langacker and N. Polonsky (1993).** *Phys. Lett. B* **271**, 138–144; *Phys. Rev. D* **47**, 4028–4045. (Scale-free and unified-coupling-free B-test relations.)
6. **A.-A. Jucys (1974); G. E. Murphy (1981); A. Okounkov and A. Vershik (1996).** *Rep. Math. Phys.* **5**, 107–112; *J. Algebra* **69**, 287–297; *Selecta Math.* **2**, 581–605. (Jucys–Murphy centraliser of $H_{n-1}$ inside $H_n$ and content spectrum $q^{2c}$.)
7. **R. N. Mohapatra and G. Senjanović (1975, 1980).** *Phys. Rev. Lett.* **34**, 962; *Phys. Rev. Lett.* **44**, 912. (Left–right symmetric triplet seesaw and intermediate scale $M_R$.)
8. **J. J. Zhang (1998); C. Walton and X. Wang (2016).** *J. Pure Appl. Algebra* **133**, 335–359; *J. Algebra* **446**, 293–320. (Noetherian Artin–Schelter regular quadratic algebras of global dimension two and finite Gelfand–Kirillov dimension.)
